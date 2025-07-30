export interface ErrorMetadata {
    [key: string]: any;
}

export class CustomError extends Error {
    public readonly metadata?: ErrorMetadata;
    
    constructor(
        public readonly statusCode: number, 
        message: string,
        metadata?: ErrorMetadata
    ) {
        super(message);
        this.name = 'CustomError';
        this.metadata = metadata;
        
        // Mantener el stack trace
        if (Error.captureStackTrace) {
            Error.captureStackTrace(this, CustomError);
        }
    }

    /**
     * Actualiza el mensaje del error
     */
    withMessage(newMessage: string): CustomError {
        return new CustomError(this.statusCode, newMessage, this.metadata);
    }

    /**
     * Agrega metadata al error
     */
    withMetadata(metadata: ErrorMetadata): CustomError {
        return new CustomError(this.statusCode, this.message, {
            ...this.metadata,
            ...metadata
        });
    }

    /**
     * Agrega una clave específica a los metadata
     */
    withDetail(key: string, value: any): CustomError {
        return new CustomError(this.statusCode, this.message, {
            ...this.metadata,
            [key]: value
        });
    }

    /**
     * Convierte el error a un objeto JSON
     */
    toJSON() {
        return {
            name: this.name,
            message: this.message,
            statusCode: this.statusCode,
            metadata: this.metadata,
            stack: this.stack
        };
    }

    // Métodos estáticos para crear errores comunes
    static badRequest(message: string, metadata?: ErrorMetadata) {
        return new CustomError(400, message, metadata);
    }

    static unauthorized(message: string, metadata?: ErrorMetadata) {
        return new CustomError(401, message, metadata);
    }

    static forbidden(message: string, metadata?: ErrorMetadata) {
        return new CustomError(403, message, metadata);
    }

    static notFound(message: string, metadata?: ErrorMetadata) {
        return new CustomError(404, message, metadata);
    }

    static conflict(message: string, metadata?: ErrorMetadata) {
        return new CustomError(409, message, metadata);
    }

    static unprocessableEntity(message: string, metadata?: ErrorMetadata) {
        return new CustomError(422, message, metadata);
    }

    static internal(message: string, metadata?: ErrorMetadata) {
        return new CustomError(500, message, metadata);
    }

    static notImplemented(message: string, metadata?: ErrorMetadata) {
        return new CustomError(501, message, metadata);
    }

    static serviceUnavailable(message: string, metadata?: ErrorMetadata) {
        return new CustomError(503, message, metadata);
    }

    // Métodos de validación específicos
    static validation(message: string, validationErrors?: any[]) {
        return new CustomError(400, message, { 
            type: 'validation',
            errors: validationErrors 
        });
    }

    static database(message: string, operation?: string, table?: string) {
        return new CustomError(500, message, {
            type: 'database',
            operation,
            table
        });
    }

    static authentication(message: string, reason?: string) {
        return new CustomError(401, message, {
            type: 'authentication',
            reason
        });
    }
}