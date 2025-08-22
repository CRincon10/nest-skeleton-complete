import { Injectable, LoggerService, Scope } from '@nestjs/common';
import { createLogger, Logger as WinstonLogger, format, transports } from 'winston';
import * as path from 'path';

@Injectable({ scope: Scope.TRANSIENT })
export class AppLogger implements LoggerService {
    private logger: WinstonLogger;
    private context?: string;

    constructor(context?: string) {
        this.context = context;
        this.logger = createLogger({
            level: process.env.LOG_LEVEL || 'info',
            format: format.combine(
                format.timestamp({
                    format: 'YYYY-MM-DD HH:mm:ss'
                }),
                format.errors({ stack: true }),
                format.json(),
                format.printf(({ timestamp, level, message, context, trace, ...meta }) => {
                    let logMessage = `${timestamp} [${level.toUpperCase()}]`;
                    
                    if (context) {
                        logMessage += ` [${context}]`;
                    }
                    
                    logMessage += ` ${message}`;
                    
                    // Agregar metadata si existe
                    if (Object.keys(meta).length > 0) {
                        logMessage += ` | Data: ${JSON.stringify(meta)}`;
                    }
                    
                    // Agregar stack trace si existe
                    if (trace) {
                        logMessage += `\n${trace}`;
                    }
                    
                    return logMessage;
                })
            ),
            defaultMeta: { service: 'tarexa-backend' },
            transports: [
                // Console transport para desarrollo
                new transports.Console({
                    format: format.combine(
                        format.colorize(),
                        format.printf(({ timestamp, level, message, context }) => {
                            let logMessage = `${timestamp} [${level}]`;
                            if (context) {
                                logMessage += ` [${context}]`;
                            }
                            return `${logMessage} ${message}`;
                        })
                    )
                }),
                
                // File transport para todos los logs
                new transports.File({
                    filename: path.join(process.cwd(), 'logs', 'combined.log'),
                    maxsize: 5242880, // 5MB
                    maxFiles: 5,
                }),
                
                // File transport solo para errores
                new transports.File({
                    filename: path.join(process.cwd(), 'logs', 'error.log'),
                    level: 'error',
                    maxsize: 5242880, // 5MB
                    maxFiles: 5,
                }),
                
                // File transport para operaciones críticas
                new transports.File({
                    filename: path.join(process.cwd(), 'logs', 'operations.log'),
                    level: 'info',
                    maxsize: 5242880, // 5MB
                    maxFiles: 10,
                    format: format.combine(
                        format.timestamp(),
                        format.json()
                    )
                })
            ],
        });
    }

    setContext(context: string) {
        this.context = context;
    }

    log(message: string, context?: string, meta?: any) {
        const logContext = context || this.context;
        this.logger.info(message, { context: logContext, ...meta });
    }

    error(message: string, trace?: string, context?: string, meta?: any) {
        const logContext = context || this.context;
        this.logger.error(message, { context: logContext, trace, ...meta });
    }

    warn(message: string, context?: string, meta?: any) {
        const logContext = context || this.context;
        this.logger.warn(message, { context: logContext, ...meta });
    }

    debug(message: string, context?: string, meta?: any) {
        const logContext = context || this.context;
        this.logger.debug(message, { context: logContext, ...meta });
    }

    verbose(message: string, context?: string, meta?: any) {
        const logContext = context || this.context;
        this.logger.verbose(message, { context: logContext, ...meta });
    }

    // Métodos específicos para operaciones de negocio
    logOperation(operation: string, userId?: string, data?: any) {
        this.logger.info(`Operation: ${operation}`, {
            context: this.context,
            operation,
            userId,
            data,
            timestamp: new Date().toISOString()
        });
    }

    logUserAction(action: string, userId: string, details?: any) {
        this.logger.info(`User Action: ${action}`, {
            context: this.context,
            action,
            userId,
            details,
            timestamp: new Date().toISOString()
        });
    }

    logFileOperation(operation: string, fileId?: string, userId?: string, details?: any) {
        this.logger.info(`File Operation: ${operation}`, {
            context: this.context,
            operation,
            fileId,
            userId,
            details,
            timestamp: new Date().toISOString()
        });
    }

    logDatabaseOperation(operation: string, table: string, recordId?: string, details?: any) {
        this.logger.info(`Database Operation: ${operation}`, {
            context: this.context,
            operation,
            table,
            recordId,
            details,
            timestamp: new Date().toISOString()
        });
    }

    logApiRequest(method: string, url: string, userId?: string, ip?: string) {
        this.logger.info(`API Request: ${method} ${url}`, {
            context: this.context,
            method,
            url,
            userId,
            ip,
            timestamp: new Date().toISOString()
        });
    }
}
