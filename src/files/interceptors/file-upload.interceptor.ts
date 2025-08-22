import { Injectable, NestInterceptor, ExecutionContext, CallHandler, BadRequestException } from '@nestjs/common';
import { Observable } from 'rxjs';
import { FileInterceptor } from '@nestjs/platform-express';
import { memoryStorage } from 'multer';

export const FileUploadInterceptor = FileInterceptor('file', {
    storage: memoryStorage(), // Usar memoria en lugar del disco
    fileFilter: (req, file, callback) => {
        // Filtros de archivo permitidos
        const allowedMimeTypes = [
            'image/jpeg',
            'image/png', 
            'image/gif',
            'image/webp',
            'application/pdf',
            'application/msword',
            'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
            'text/plain',
            'video/mp4',
            'video/mpeg',
            'audio/mpeg',
            'audio/wav'
        ];

        if (allowedMimeTypes.includes(file.mimetype)) {
            callback(null, true);
        } else {
            callback(new BadRequestException(`Tipo de archivo no permitido: ${file.mimetype}`), false);
        }
    },
    limits: {
        fileSize: 50 * 1024 * 1024, // 50MB máximo
    },
});

@Injectable()
export class FileValidationInterceptor implements NestInterceptor {
    intercept(context: ExecutionContext, next: CallHandler): Observable<any> {
        const request = context.switchToHttp().getRequest();
        const file = request.file;

        if (!file) {
            throw new BadRequestException('No se ha proporcionado ningún archivo');
        }

        // Validaciones adicionales
        if (!file.buffer || file.buffer.length === 0) {
            throw new BadRequestException('El archivo está vacío');
        }

        // Agregar información adicional al request
        request.fileInfo = {
            originalName: file.originalname,
            size: file.size,
            mimeType: file.mimetype,
            extension: this.getFileExtension(file.originalname),
            buffer: file.buffer
        };

        return next.handle();
    }

    private getFileExtension(fileName: string): string {
        return fileName.substring(fileName.lastIndexOf('.'));
    }
}
