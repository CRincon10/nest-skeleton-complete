import {
    ExceptionFilter,
    Catch,
    ArgumentsHost,
    HttpException,
    HttpStatus,
    Logger,
} from '@nestjs/common';
import { Request, Response } from 'express';

@Catch()
export class CustomExceptions implements ExceptionFilter {
    private readonly logger = new Logger(CustomExceptions.name);

    catch(exception: unknown, host: ArgumentsHost) {
        const ctx = host.switchToHttp();
        const response = ctx.getResponse<Response>();
        const request = ctx.getRequest<Request>();

        let status = HttpStatus.INTERNAL_SERVER_ERROR;
        let message: string | string[] = 'Internal server error';
        let error = 'InternalServerError';

        if (exception instanceof HttpException) {
            status = exception.getStatus();
            error = exception.constructor.name;
            const exceptionResponse = exception.getResponse();
            
            if (typeof exceptionResponse === 'string') {
                message = exceptionResponse;
            } else if (typeof exceptionResponse === 'object' && exceptionResponse !== null) {
                const responseObj = exceptionResponse as any;
                // Si hay un objeto complejo, lo preservamos para más contexto
                message = responseObj.message || responseObj;
            }
        } else if (exception instanceof Error) {
            message = exception.message;
            error = exception.constructor.name;
        }

        // Log para errores 500+ o en desarrollo
        if (status >= 500 || process.env.NODE_ENV === 'development') {
            this.logger.error(
                `${request.method} ${request.url} - ${error}: ${message}`,
                exception instanceof Error ? exception.stack : exception,
            );
        }

        response.status(status).json({
            success: false,
            statusCode: status,
            error,
            message,
            timestamp: new Date().toISOString(),
            path: request.url,
        });
    }
}
