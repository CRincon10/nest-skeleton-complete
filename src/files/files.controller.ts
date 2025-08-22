import { 
    Controller, 
    Get, 
    Post, 
    Body, 
    Param, 
    Delete, 
    Query, 
    ParseUUIDPipe, 
    UseInterceptors, 
    UploadedFile,
    BadRequestException,
    Request
} from '@nestjs/common';
import { FilesService } from './files.service';
import { PaginationQueryDto } from 'src/common';
import { FileUploadInterceptor, FileValidationInterceptor } from './interceptors/file-upload.interceptor';

@Controller('files')
export class FilesController {
    constructor(private readonly filesService: FilesService) { }

    @Post('upload')
    @UseInterceptors(FileUploadInterceptor, FileValidationInterceptor)
    async uploadFile(
        @UploadedFile() file: Express.Multer.File,
        @Body('userId') userId: string,
        @Request() req?: any
    ) {
        if (!file) {
            throw new BadRequestException('No se ha proporcionado ningún archivo');
        }

        try {
            const result = await this.filesService.uploadFile(
                file,
                {
                    folderName: req.body.folderName || 'general',
                    userCreatorId: userId,
                    userCreatorName: req?.user?.name || 'Usuario',
                    masterCompanyAccountId: req?.user?.masterCompanyAccountId || userId,
                    masterCompanyAccountName: req?.user?.masterCompanyAccountName,
                    accountCompanyId: req?.user?.accountCompanyId,
                    accountCompanyName: req?.user?.accountCompanyName
                }
            );

            return {
                success: true,
                message: 'Archivo subido exitosamente',
                data: {
                    file: result.toJSON(),
                    metadata: {
                        formattedSize: result.formattedSize,
                        icon: result.fileTypeIcon,
                        canPreview: result.isImage,
                        summary: result.getSummary()
                    }
                }
            };
        } catch (error) {
            throw new BadRequestException(`Error subiendo archivo: ${error.message}`);
        }
    }

    @Delete('cloud/:fileId')
    async deleteCloudFile(@Param('fileId') fileId: string) {
        try {
            await this.filesService.deleteCloudFiles([fileId]);
            return {
                success: true,
                message: 'Archivo eliminado exitosamente'
            };
        } catch (error) {
            throw new BadRequestException(`Error eliminando archivo: ${error.message}`);
        }
    }

    @Delete('cloud/batch')
    async deleteMultipleCloudFiles(@Body('fileIds') fileIds: string[]) {
        try {
            await this.filesService.deleteCloudFiles(fileIds);
            return {
                success: true,
                message: `${fileIds.length} archivos eliminados exitosamente`
            };
        } catch (error) {
            throw new BadRequestException(`Error eliminando archivos: ${error.message}`);
        }
    }

    @Get()
    findAll(@Query() paginationQuery: PaginationQueryDto) {
        return this.filesService.findAll(paginationQuery);
    }

    @Get('by-type/:type')
    findByType(@Param('type') type: string, @Query() paginationQuery: PaginationQueryDto) {
        return this.filesService.findByType(type, paginationQuery);
    }

    @Get(':id')
    findOne(@Param('id', ParseUUIDPipe) id: string) {
        return this.filesService.findOne(id);
    }

    @Delete(':id')
    async remove(@Param('id', ParseUUIDPipe) id: string) {
        try {
            const result = await this.filesService.deleteFileAndRecord(id);
            return {
                success: result.success,
                message: result.message,
                details: {
                    deletedFromImageKit: result.deletedFromImageKit,
                    deletedFromDatabase: result.deletedFromDatabase
                }
            };
        } catch (error) {
            throw new BadRequestException({
                message: 'Error eliminando archivo',
                error: error.message,
                fileId: id
            });
        }
    }

    @Delete('multiple/batch')
    async removeMultiple(@Body('fileIds') fileIds: string[]) {
        if (!fileIds || !Array.isArray(fileIds) || fileIds.length === 0) {
            throw new BadRequestException('Se requiere un array de IDs de archivos');
        }

        try {
            const result = await this.filesService.deleteMultipleFiles(fileIds);
            return {
                success: result.success,
                message: `Procesados ${fileIds.length} archivos`,
                results: result.results
            };
        } catch (error) {
            throw new BadRequestException({
                message: 'Error eliminando archivos múltiples',
                error: error.message,
                fileIds: fileIds
            });
        }
    }
}
