import { Injectable, OnModuleInit, OnModuleDestroy, Logger } from '@nestjs/common';
import { PrismaClient, Prisma } from '@prisma/client';

/**
 * Callbacks para manejo de resultados de operaciones CRUD
 */
interface CrudCallbacks<T> {
    onSuccess?: (result: T) => void | Promise<void>;
    onError?: (error: any) => void | Promise<void>;
}

@Injectable()
export class PrismaService extends PrismaClient implements OnModuleInit, OnModuleDestroy {
    private readonly logger = new Logger(PrismaService.name);

    constructor() {
        super({
            log: ['query', 'info', 'warn', 'error'],
            errorFormat: 'colorless',
            datasources: {
                db: {
                    url: process.env.DATABASE_URL || process.env.POSTGRES_URL,
                },
            },
        });
    }

    async onModuleInit() {
        try {
            await this.$connect();
            this.logger.log('Successfully connected to database');
        } catch (error) {
            this.logger.error('Failed to connect to database', error);
            throw error;
        }
    }

    async onModuleDestroy() {
        try {
            await this.$disconnect();
            this.logger.log('Disconnected from database');
        } catch (error) {
            this.logger.error('Error disconnecting from database', error);
        }
    }

    /**
     * Ejecuta una transacción con reintentos automáticos
     */
    async executeTransaction<T>(
        fn: (prisma: Omit<this, '$connect' | '$disconnect' | '$on' | '$transaction' | '$use'>) => Promise<T>,
        maxRetries: number = 3,
    ): Promise<T> {
        let lastError: any;
        
        for (let attempt = 1; attempt <= maxRetries; attempt++) {
            try {
                return await this.$transaction(fn, {
                    timeout: 10000, // 10 segundos
                });
            } catch (error) {
                lastError = error;
                
                if (attempt >= maxRetries) {
                    this.logger.error(`Transaction failed after ${maxRetries} attempts`, error);
                    throw error;
                }
                
                this.logger.warn(`Transaction attempt ${attempt} failed, retrying...`, error);
                // Backoff exponencial: espera 1s, 2s, 3s, etc.
                await new Promise(resolve => setTimeout(resolve, 1000 * attempt));
            }
        }
        
        // Esta línea nunca debería ejecutarse, pero TypeScript la requiere
        throw lastError || new Error('Transaction failed for unknown reason');
    }

    /**
     * Verifica si la conexión a la base de datos está activa
     */
    async healthCheck(): Promise<boolean> {
        try {
            await this.$queryRaw`SELECT 1`;
            return true;
        } catch (error) {
            this.logger.error('Database health check failed', error);
            return false;
        }
    }

    /**
     * Limpia los datos de la base de datos (solo para testing/development)
     */
    async cleanDatabase(): Promise<void> {
        if (process.env.NODE_ENV === 'production') {
            throw new Error('Cannot clean database in production environment');
        }

        const tablenames = await this.$queryRaw<Array<{ tablename: string }>>`
            SELECT tablename FROM pg_tables WHERE schemaname='public'
        `;

        const tables = tablenames
            .map(({ tablename }) => tablename)
            .filter((name) => name !== '_prisma_migrations')
            .map((name) => `"public"."${name}"`)
            .join(', ');

        try {
            await this.$executeRawUnsafe(`TRUNCATE TABLE ${tables} CASCADE;`);
            this.logger.log('Database cleaned successfully');
        } catch (error) {
            this.logger.error('Failed to clean database', error);
            throw error;
        }
    }

    /**
     * Ejecuta una operación genérica con callbacks de éxito y error
     */
    private async executeWithCallbacks<T>(
        operation: () => Promise<T>,
        callbacks?: CrudCallbacks<T>,
        operationName?: string
    ): Promise<T> {
        try {
            const result = await operation();
            
            // Log de éxito
            if (operationName) {
                this.logger.log(`${operationName} executed successfully`);
            }
            
            // Callback de éxito
            if (callbacks?.onSuccess) {
                await callbacks.onSuccess(result);
            }
            
            return result;
        } catch (error) {
            // Log de error
            if (operationName) {
                this.logger.error(`${operationName} failed`, error);
            }
            
            // Callback de error
            if (callbacks?.onError) {
                await callbacks.onError(error);
            }
            
            throw error;
        }
    }

    /**
     * Crear un registro genérico
     */
    async createRecord<T>(
        model: string,
        data: any,
        callbacks?: CrudCallbacks<T>
    ): Promise<T> {
        return this.executeWithCallbacks(
            () => (this as any)[model].create({ data }),
            callbacks,
            `CREATE ${model}`
        );
    }

    /**
     * Buscar un registro por ID
     */
    async findById<T>(
        model: string,
        id: any,
        include?: any,
        callbacks?: CrudCallbacks<T>
    ): Promise<T | null> {
        return this.executeWithCallbacks(
            () => (this as any)[model].findUnique({
                where: { id },
                ...(include && { include })
            }),
            callbacks,
            `FIND_BY_ID ${model}`
        );
    }

    /**
     * Buscar múltiples registros
     */
    async findMany<T>(
        model: string,
        options?: {
            where?: any;
            include?: any;
            orderBy?: any;
            take?: number;
            skip?: number;
        },
        callbacks?: CrudCallbacks<T[]>
    ): Promise<T[]> {
        return this.executeWithCallbacks(
            () => (this as any)[model].findMany(options || {}),
            callbacks,
            `FIND_MANY ${model}`
        );
    }

    /**
     * Actualizar un registro
     */
    async updateRecord<T>(
        model: string,
        id: any,
        data: any,
        callbacks?: CrudCallbacks<T>
    ): Promise<T> {
        return this.executeWithCallbacks(
            () => (this as any)[model].update({
                where: { id },
                data
            }),
            callbacks,
            `UPDATE ${model}`
        );
    }

    /**
     * Eliminar un registro
     */
    async deleteRecord<T>(
        model: string,
        id: any,
        callbacks?: CrudCallbacks<T>
    ): Promise<T> {
        return this.executeWithCallbacks(
            () => (this as any)[model].delete({
                where: { id }
            }),
            callbacks,
            `DELETE ${model}`
        );
    }

    /**
     * Buscar o crear un registro
     */
    async upsertRecord<T>(
        model: string,
        where: any,
        data: any,
        callbacks?: CrudCallbacks<T>
    ): Promise<T> {
        return this.executeWithCallbacks(
            () => (this as any)[model].upsert({
                where,
                update: data,
                create: data
            }),
            callbacks,
            `UPSERT ${model}`
        );
    }

    /**
     * Contar registros
     */
    async countRecords(
        model: string,
        where?: any,
        callbacks?: CrudCallbacks<number>
    ): Promise<number> {
        return this.executeWithCallbacks(
            () => (this as any)[model].count({ where }),
            callbacks,
            `COUNT ${model}`
        );
    }

    /**
     * Ejecutar query raw con callbacks
     */
    async executeRawQuery<T>(
        query: string,
        params?: any[],
        callbacks?: CrudCallbacks<T>
    ): Promise<T> {
        return this.executeWithCallbacks(
            () => params ? 
                this.$queryRawUnsafe(query, ...params) : 
                this.$queryRawUnsafe(query),
            callbacks,
            'RAW_QUERY'
        );
    }
}