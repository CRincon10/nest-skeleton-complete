import { Injectable, BadRequestException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
const ImageKit = require('imagekit');

export interface UploadResult {
    id: string; // ID del archivo en ImageKit
    url: string;
    fileExtension: string;
    size: number;
}

@Injectable()
export class CloudStorageService {
    private imagekit: any;

    constructor(private readonly configService: ConfigService) {
        this.imagekit = new ImageKit({
            publicKey: this.configService.get('imageKitPublicKey') || '',
            privateKey: this.configService.get('imageKitPrivateKey') || '',
            urlEndpoint: this.configService.get('imageKitUrlEndpoint') || '',
        });
    }

    /**
     * Sube un archivo a ImageKit usando el buffer del archivo
     */
    async uploadFile(file: Express.Multer.File, fileName: string, folderName?: string): Promise<UploadResult> {
        try {
            // Convertir el archivo a base64
            const base64File = await this.toBase64(file);

            // Subir el archivo a ImageKit
            const uploadResponse = await this.imagekit.upload({
                file: base64File, // Archivo en base64
                fileName: fileName, // Nombre del archivo
                folder: folderName || 'general', // Carpeta en ImageKit
            });

            return {
                id: uploadResponse.fileId, // ID del archivo en ImageKit
                url: uploadResponse.url,
                fileExtension: uploadResponse.fileType, // Extensión
                size: uploadResponse.size, // Tamaño en bytes
            };
        } catch (error) {
            throw new BadRequestException(`Error subiendo archivo: ${error.message}`);
        }
    }

    /**
     * Elimina un archivo de ImageKit
     */
    async deleteFile(fileId: string): Promise<boolean> {
        try {
            const result = await this.imagekit.deleteFile(fileId);
            return !!result;
        } catch (error) {
            return false;
        }
    }

    /**
     * Obtiene la URL de un archivo con transformaciones (para imágenes)
     */
    getTransformedUrl(fileUrl: string, transformations?: Record<string, any>): string {
        if (!transformations) return fileUrl;
        
        try {
            return this.imagekit.url({
                path: fileUrl,
                transformation: Object.entries(transformations).map(([key, value]) => ({
                    [key]: value
                }))
            });
        } catch (error) {
            return fileUrl;
        }
    }

    /**
     * Genera una URL de thumbnail para imágenes
     */
    getThumbnailUrl(fileUrl: string, width: number = 150, height: number = 150): string {
        return this.getTransformedUrl(fileUrl, {
            width,
            height,
            crop: 'maintain_ratio'
        });
    }

    /**
     * Convierte un archivo Multer a base64
     */
    private async toBase64(file: Express.Multer.File): Promise<string> {
        return new Promise<string>((resolve, reject) => {
            try {
                // Convierte el archivo a base64 usando Buffer
                const base64File = file.buffer.toString('base64');
                resolve(base64File);
            } catch (error) {
                reject(error);
            }
        });
    }

    /**
     * Lista archivos de una carpeta específica
     */
    async listFiles(folderPath?: string): Promise<any> {
        try {
            const result = await this.imagekit.listFiles({
                path: folderPath || '/',
                limit: 100
            });
            return result;
        } catch (error) {
            throw new BadRequestException(`Error listando archivos: ${error.message}`);
        }
    }
}
