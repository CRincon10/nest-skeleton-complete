import { Injectable, NotFoundException, BadRequestException } from '@nestjs/common';
import { Prisma } from '@prisma/client';
import { IPaginationRequest, PaginationResponse, AppLogger } from 'src/common';
import { PrismaService } from 'src/prisma/prisma.service';
import { CloudFile } from './entities/file.entity';
import { CloudStorageService } from './services/cloud-storage.service';
import { CreateUpdateCloudFileOptions, CreateUpdateCloudFilesResult, UploadMultipleFilesResult } from './interfaces';

@Injectable()
export class FilesService {
    private readonly logger = new AppLogger(FilesService.name);

    constructor(
        private readonly prisma: PrismaService,
        private readonly cloudStorageService: CloudStorageService
    ) {}

    async findAll(paginationRequest: IPaginationRequest & { userId?: string; fileType?: string }): Promise<PaginationResponse<CloudFile>> {
        const { page, pageSize, searchValue, userId, fileType } = paginationRequest;
        const skip = (page - 1) * pageSize;

        const where: Prisma.CloudFilesWhereInput = {
            ...(userId && { userCreatorId: userId }),
            ...(fileType && { type: fileType as any }),
            ...(searchValue && {
                OR: [
                    { name: { contains: searchValue, mode: Prisma.QueryMode.insensitive } },
                    { fileExtension: { contains: searchValue, mode: Prisma.QueryMode.insensitive } }
                ]
            })
        };

        const [filesData, totalItems] = await Promise.all([
            this.prisma.cloudFiles.findMany({
                where,
                skip,
                take: pageSize,
                orderBy: { createdAt: 'desc' }
            }),
            this.prisma.cloudFiles.count({ where })
        ]);

        const files = filesData.map(fileData => CloudFile.fromPrisma(fileData));
        return PaginationResponse.create(files, totalItems, page, pageSize);
    }

    async findOne(id: string): Promise<CloudFile | null> {
        const fileData = await this.prisma.cloudFiles.findUnique({
            where: { id }
        });

        if (!fileData) {
            throw new NotFoundException({
                message: `Archivo con ID ${id} no encontrado`,
                fileId: id,
                operation: 'findOne'
            });
        }

        return CloudFile.fromPrisma(fileData);
    }

    async remove(id: string): Promise<CloudFile> {
        const deletedFile = await this.prisma.cloudFiles.delete({
            where: { id }
        });
        return CloudFile.fromPrisma(deletedFile);
    }

    /**
     * Maneja la subida de archivos usando ImageKit
     * Puede ser llamado desde API o desde otros servicios
     */
    async uploadFile(file: Express.Multer.File, options: CreateUpdateCloudFileOptions): Promise<CloudFile> {
        try {
            // 1. Determinar el tipo de archivo basado en el MIME type
            const fileType = this.determineFileType(file.mimetype);

            // 2. Generar nombre único para el archivo
            const fileName = options.fileName ?? this.generateFileName(file.originalname);

            // 3. Subir archivo directamente a ImageKit usando el buffer
            const uploadResult = await this.cloudStorageService.uploadFile(
                file,
                fileName,
                options.folderName
            );

            // 4. Crear registro en la base de datos
            const createData: Prisma.CloudFilesCreateInput = {
                id: uploadResult.id, // Usar el ID de ImageKit como ID del registro
                name: fileName,
                type: fileType,
                url: uploadResult.url,
                fileExtension: uploadResult.fileExtension,
                size: uploadResult.size,
                index: 0,
                userCreatorId: options.userCreatorId,
                userCreatorName: options.userCreatorName || 'Usuario',
                // Campo obligatorio - conexión con MasterCompanyAccount
                masterCompanyAccount: {
                    connect: { id: options.masterCompanyAccountId }
                },
                masterCompanyAccountName: options.masterCompanyAccountName,
                // Campos opcionales - conexión con AccountCompanies
                ...(options.accountCompanyId && {
                    accountCompany: {
                        connect: { id: options.accountCompanyId }
                    },
                    accountCompanyName: options.accountCompanyName
                }),
                // Relaciones con otros modelos
                ...(options.paymentId && { paymentId: options.paymentId }),
                ...(options.paymentServiceAssistantId && { paymentServiceAssistantId: options.paymentServiceAssistantId }),
                ...(options.cargoServiceId && { cargoServiceId: options.cargoServiceId }),
                ...(options.orderServiceId && { orderServiceId: options.orderServiceId }),
                ...(options.userImageId && { userImageId: options.userImageId }),
                ...(options.idDocumentFrontImage && { idDocumentFrontImage: options.idDocumentFrontImage }),
                ...(options.idDocumentBackImage && { idDocumentBackImage: options.idDocumentBackImage }),
                ...(options.userIdBankCertificationImage && { userIdBankCertificationImage: options.userIdBankCertificationImage })
            };

            const createdFile = await this.prisma.cloudFiles.create({
                data: createData
            });

            return CloudFile.fromPrisma(createdFile);

        } catch (error) {
            this.logger.error('Error en createFileAndUpdateModel', error.stack, 'FilesService', {
                fileName: options.fileName || file.originalname,
                error: error.message
            });
            throw new BadRequestException({
                message: 'Error procesando archivo',
                originalError: error.message,
                operation: 'createFileAndUpdateModel',
                timestamp: new Date().toISOString()
            });
        }
    }

    async uploadMultipleFiles(
        files: Express.Multer.File[],
        baseOptions: CreateUpdateCloudFileOptions,
        individualOptions?: Partial<CreateUpdateCloudFileOptions>[]
    ): Promise<UploadMultipleFilesResult> {
        
        const results: Array<CreateUpdateCloudFilesResult> = [];
        let successfulUploads = 0;
        let failedUploads = 0;

        // Crear array de promesas para procesamiento paralelo
        const uploadPromises = files.map(async (file, index) => {
            try {
                const fileName = individualOptions?.[index]?.fileName || this.generateFileName(file.originalname)
                // Combinar opciones base con opciones individuales si existen
                const fileOptions: CreateUpdateCloudFileOptions = {
                    ...baseOptions,
                    ...(individualOptions?.[index] || {}),
                    // Generar nombre único si no se especifica
                    fileName,
                    // Personalizar folderName por archivo si es necesario
                    folderName: baseOptions.folderName
                };

                const uploadedFile = await this.uploadFile(file, fileOptions);

                results[index] = {
                    index,
                    fileName,
                    success: true,
                    data: uploadedFile
                };

                successfulUploads++;

            } catch (error) {
                this.logger.error(`Error uploading file at index ${index}`, error.stack, 'FilesService', {
                    fileName: file.originalname,
                    index,
                    error: error.message
                });

                results[index] = {
                    index,
                    fileName: file.originalname,
                    success: false,
                    error: error.message || 'Error desconocido durante la subida'
                };

                failedUploads++;
            }
        });

        // Ejecutar todas las subidas en paralelo
        await Promise.allSettled(uploadPromises);

        // Ordenar resultados por índice
        results.sort((a, b) => a.index - b.index);

        return {
            success: failedUploads === 0,
            totalFiles: files.length,
            successfulUploads,
            failedUploads,
            results
        };
    }

    /**
     * Sube múltiples archivos con configuración específica para cada uno
     * Útil cuando cada archivo necesita diferentes opciones de configuración
     */
    async uploadFilesWithCustomOptions(
        filesWithOptions: Array<{
            file: Express.Multer.File;
            options: CreateUpdateCloudFileOptions;
        }>
    ): Promise<{
        success: boolean;
        totalFiles: number;
        successfulUploads: number;
        failedUploads: number;
        results: Array<{
            index: number;
            fileName: string;
            success: boolean;
            data?: CloudFile;
            error?: string;
        }>;
    }> {
        const results: Array<{
            index: number;
            fileName: string;
            success: boolean;
            data?: CloudFile;
            error?: string;
        }> = [];

        let successfulUploads = 0;
        let failedUploads = 0;

        // Crear array de promesas para procesamiento paralelo
        const uploadPromises = filesWithOptions.map(async ({ file, options }, index) => {
            try {
                const uploadedFile = await this.uploadFile(file, options);

                results[index] = {
                    index,
                    fileName: file.originalname,
                    success: true,
                    data: uploadedFile
                };

                successfulUploads++;

            } catch (error) {
                this.logger.error(`Error uploading file with custom options at index ${index}`, error.stack, 'FilesService', {
                    fileName: file.originalname,
                    index,
                    error: error.message
                });

                results[index] = {
                    index,
                    fileName: file.originalname,
                    success: false,
                    error: error.message || 'Error desconocido durante la subida'
                };

                failedUploads++;
            }
        });

        // Ejecutar todas las subidas en paralelo
        await Promise.allSettled(uploadPromises);

        // Ordenar resultados por índice
        results.sort((a, b) => a.index - b.index);

        return {
            success: failedUploads === 0,
            totalFiles: filesWithOptions.length,
            successfulUploads,
            failedUploads,
            results
        };
    }

    /**
     * Método específico para subir múltiples archivos de un servicio de carga
     */
    async uploadMultipleCargoServiceFiles(
        files: Express.Multer.File[],
        userId: string,
        cargoServiceId: string,
        companyInfo: { 
            masterCompanyAccountId: string; 
            masterCompanyAccountName?: string; 
            accountCompanyId?: string; 
            accountCompanyName?: string 
        }
    ): Promise<{
        success: boolean;
        totalFiles: number;
        successfulUploads: number;
        failedUploads: number;
        results: Array<{
            index: number;
            fileName: string;
            success: boolean;
            data?: CloudFile;
            error?: string;
        }>;
    }> {
        const baseOptions: CreateUpdateCloudFileOptions = {
            folderName: `cargo-services/${cargoServiceId}`,
            userCreatorName: 'Sistema de Carga',
            userCreatorId: userId,
            masterCompanyAccountId: companyInfo.masterCompanyAccountId,
            masterCompanyAccountName: companyInfo.masterCompanyAccountName,
            accountCompanyId: companyInfo.accountCompanyId,
            accountCompanyName: companyInfo.accountCompanyName,
            cargoServiceId: cargoServiceId
        };

        return this.uploadMultipleFiles(files, baseOptions);
    }

    /**
     * Elimina archivos tanto de ImageKit como de la BD
     */
    async deleteCloudFiles(fileIds: string[]): Promise<void> {
        try {
            for (const fileId of fileIds) {
                // Eliminar de ImageKit
                const deleted = await this.cloudStorageService.deleteFile(fileId);
                
                if (deleted) {
                    // Eliminar de la base de datos
                    await this.prisma.cloudFiles.delete({ where: { id: fileId } });
                } else {
                    throw new BadRequestException({
                        message: 'Error eliminando archivo de ImageKit',
                        fileId,
                        operation: 'deleteCloudFiles',
                        service: 'ImageKit'
                    });
                }
            }
        } catch (error) {
            throw new BadRequestException({
                message: 'Error eliminando archivos',
                originalError: error.message,
                operation: 'deleteCloudFiles',
                failedFiles: fileIds
            });
        }
    }

    // Método para obtener archivos por tipo
    async findByType(type: string, paginationRequest: IPaginationRequest): Promise<PaginationResponse<CloudFile>> {
        const { page, pageSize } = paginationRequest;
        const skip = (page - 1) * pageSize;

        const [filesData, totalItems] = await Promise.all([
            this.prisma.cloudFiles.findMany({
                where: { type: type as any },
                skip,
                take: pageSize,
                orderBy: { createdAt: 'desc' }
            }),
            this.prisma.cloudFiles.count({ where: { type: type as any } })
        ]);

        const files = filesData.map(fileData => CloudFile.fromPrisma(fileData));
        return PaginationResponse.create(files, totalItems, page, pageSize);
    }

    /**
     * Determina el tipo de archivo basado en el MIME type
     */
    private determineFileType(mimeType: string): any {
        if (mimeType.startsWith('image/')) return 'image';
        if (mimeType.startsWith('video/')) return 'video';
        if (mimeType.startsWith('audio/')) return 'audio';
        if (mimeType.includes('pdf') || mimeType.includes('document') || mimeType.includes('text')) return 'text';
        return 'other';
    }

    /**
     * Genera un nombre único para el archivo
     */
    private generateFileName(originalName: string): string {
        const timestamp = Date.now();
        const random = Math.random().toString(36).substring(2, 15);
        const extension = this.getFileExtension(originalName);
        return `${timestamp}_${random}${extension}`;
    }

    /**
     * Obtiene la extensión del archivo
     */
    private getFileExtension(fileName: string): string {
        return fileName.substring(fileName.lastIndexOf('.'));
    }

    /**
     * Elimina un archivo tanto de ImageKit como de la base de datos
     */
    async deleteFileAndRecord(fileId: string): Promise<{
        success: boolean;
        message: string;
        deletedFromImageKit: boolean;
        deletedFromDatabase: boolean;
    }> {
        let deletedFromImageKit = false;
        let deletedFromDatabase = false;
        let error = null;

        try {
            // 1. Verificar que el archivo existe en la base de datos
            const fileRecord = await this.prisma.cloudFiles.findUnique({
                where: { id: fileId }
            });

            if (!fileRecord) {
                throw new NotFoundException({
                    message: `File with ID ${fileId} not found in database`,
                    fileId: fileId,
                    operation: 'deleteFileAndRecord'
                });
            }

            // 2. Intentar eliminar de ImageKit primero
            try {
                deletedFromImageKit = await this.cloudStorageService.deleteFile(fileId);
            } catch (imagekitError) {
                this.logger.error('Error deleting from ImageKit', imagekitError.stack, 'FilesService', {
                    fileId,
                    error: imagekitError.message
                });
                // Continuamos con la eliminación de la base de datos aunque ImageKit falle
            }

            // 3. Eliminar de la base de datos
            try {
                await this.prisma.cloudFiles.delete({
                    where: { id: fileId }
                });
                deletedFromDatabase = true;
            } catch (dbError) {
                this.logger.error('Error deleting from database', dbError.stack, 'FilesService', {
                    fileId,
                    error: dbError.message
                });
                error = dbError;
            }

            // 4. Determinar el resultado general
            const success = deletedFromDatabase; // El éxito se basa en la eliminación de la BD
            
            return {
                success,
                message: success 
                    ? 'Archivo eliminado exitosamente' 
                    : 'Error al eliminar el archivo',
                deletedFromImageKit,
                deletedFromDatabase
            };

        } catch (error) {
            this.logger.error('Error in deleteFileAndRecord', error.stack, 'FilesService', {
                fileId,
                error: error.message,
                deletedFromImageKit,
                deletedFromDatabase
            });
            throw new BadRequestException({
                message: 'Error eliminando archivo',
                error: error.message,
                fileId: fileId,
                operation: 'deleteFileAndRecord',
                deletedFromImageKit,
                deletedFromDatabase
            });
        }
    }

    /**
     * Elimina múltiples archivos tanto de ImageKit como de la base de datos
     */
    async deleteMultipleFiles(fileIds: string[]): Promise<{
        success: boolean;
        results: Array<{
            fileId: string;
            success: boolean;
            deletedFromImageKit: boolean;
            deletedFromDatabase: boolean;
            error?: string;
        }>;
    }> {
        const results: Array<{
            fileId: string;
            success: boolean;
            deletedFromImageKit: boolean;
            deletedFromDatabase: boolean;
            error?: string;
        }> = [];
        let overallSuccess = true;

        for (const fileId of fileIds) {
            try {
                const result = await this.deleteFileAndRecord(fileId);
                results.push({
                    fileId,
                    success: result.success,
                    deletedFromImageKit: result.deletedFromImageKit,
                    deletedFromDatabase: result.deletedFromDatabase
                });
            } catch (error) {
                overallSuccess = false;
                results.push({
                    fileId,
                    success: false,
                    deletedFromImageKit: false,
                    deletedFromDatabase: false,
                    error: error.message
                });
            }
        }

        return {
            success: overallSuccess,
            results
        };
    }
}
