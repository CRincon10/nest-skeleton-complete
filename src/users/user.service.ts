import { Injectable, NotFoundException, InternalServerErrorException, BadRequestException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { Prisma } from '@prisma/client';
import * as bcrypt from 'bcrypt';
import { AppLogger, IPaginationRequest, PaginationResponse } from 'src/common';
import { FilesService } from 'src/files/files.service';
import { PrismaService } from 'src/prisma/prisma.service';
import { CreateUserDto, UpdateUserDto, UserQueryDto } from './dto';
import { UserEntity } from './entities';
import { CreateUpdateCloudFileOptions } from 'src/files/interfaces';
import { FindAllUsersQuery, UploadUserImage } from './interfaces/users-interfaces.models';

@Injectable()
export class UserService {
    private readonly logger = new AppLogger(UserService.name);

    constructor(
        private readonly prisma: PrismaService,
        private readonly filesService: FilesService,
        private readonly configService: ConfigService
    ) {}

    async create(createUserDto: CreateUserDto): Promise<UserEntity> {
        // Solo encriptar la contraseña si se proporciona Y no está ya hasheada
        let hashedPassword = createUserDto.password;
        if (createUserDto.password && !this.isAlreadyHashed(createUserDto.password)) {
            hashedPassword = await this.hashPassword(createUserDto.password);
        }

        const newUser = await this.prisma.users.create({
            data: {
                fullName: createUserDto.fullName,
                isActive: createUserDto.isActive || false,
                documentIdentificationType: createUserDto.documentIdentificationType,
                documentIdentificationNumber: createUserDto.documentIdentificationNumber,
                type: createUserDto.type,
                email: createUserDto.email.toLowerCase().trim(),
                phoneNumber: createUserDto.phoneNumber,
                password: hashedPassword, // Usar la contraseña encriptada
                address: createUserDto.address,
                city: createUserDto.city,
                state: createUserDto.state,
                permissions: createUserDto.permissions || [],
                status: createUserDto.status,
                firebaseTokenId: createUserDto.firebaseTokenId,
                firebaseProviderName: createUserDto.firebaseProviderName,
                emailValidated: createUserDto.emailValidated || false,
                // Campos de relación actualizados según el nuevo schema
                masterCompanyAccountId: createUserDto.masterCompanyAccountId,
                masterCompanyAccountName: createUserDto.masterCompanyAccountName,
                accountCompanyId: createUserDto.accountCompanyId,
                accountCompanyName: createUserDto.accountCompanyName,
                userCreatorId: createUserDto.userCreatorId,
                imageId: createUserDto.imageId,
            },
            include: {
                image: true
            }
        });

        return UserEntity.fromPrisma(newUser);
    }

    async findAll(findAllUsersQuery: FindAllUsersQuery)
    : Promise<PaginationResponse<UserEntity>> {
        const {filters, pagination} = findAllUsersQuery;
        const { 
            searchValue,
            type,
            status,
            isActive,
            masterCompanyAccountId,
            accountCompanyId,
            userCreatorId,
            emailValidated,
            documentIdentificationType
        } = filters;
        const { page: currentPage = 1, pageSize = 20 } = pagination;
        
        // Validar que los valores de paginación sean válidos
        const validCurrentPage = Math.max(1, currentPage);
        const validPageSize = Math.max(1, Math.min(100, pageSize)); // Max 100 items per page
        
        const skip = (validCurrentPage - 1) * validPageSize;

        // Construir filtros dinámicos
        const where: Prisma.UsersWhereInput = {
            ...(searchValue && {
                OR: [
                    { fullName: { contains: searchValue, mode: Prisma.QueryMode.insensitive } },
                    { email: { contains: searchValue, mode: Prisma.QueryMode.insensitive } },
                    { documentIdentificationNumber: { contains: searchValue, mode: Prisma.QueryMode.insensitive } },
                    { phoneNumber: { contains: searchValue, mode: Prisma.QueryMode.insensitive } }
                ]
            }),
            ...(type && { type }),
            ...(status && { status }),
            ...(isActive !== undefined && { isActive }),
            ...(masterCompanyAccountId && { masterCompanyAccountId }),
            ...(accountCompanyId && { accountCompanyId }),
            ...(userCreatorId && { userCreatorId }),
            ...(emailValidated !== undefined && { emailValidated }),
            ...(documentIdentificationType && { documentIdentificationType })
        };

        const [users, totalItems] = await Promise.all([
            this.prisma.users.findMany({
                where,
                skip,
                take: validPageSize,
                orderBy: { createdAt: 'desc' },
                include: {
                    image: true
                }
            }),
            this.prisma.users.count()
        ]);

        // Convertir a UserEntity la lista de usuarios
        const userEntities = users.map(user => UserEntity.toApiResponse(user));
        return PaginationResponse.create(userEntities, totalItems, validCurrentPage, validPageSize);
    }

    /**
     * Obtiene una lista simplificada de usuarios para mostrar en listas
     */
    async findAllSimpleList(
        paginationRequest: IPaginationRequest & UserQueryDto
    ): Promise<PaginationResponse<any>> {
        const { 
            page: currentPage, 
            pageSize, 
            searchValue,
            type,
            status,
            isActive,
            masterCompanyAccountId,
            accountCompanyId,
            userCreatorId,
            emailValidated,
            documentIdentificationType
        } = paginationRequest;
        
        const skip = (currentPage - 1) * pageSize;

        // Construir filtros dinámicos
        const where: Prisma.UsersWhereInput = {
            ...(searchValue && {
                OR: [
                    { fullName: { contains: searchValue, mode: Prisma.QueryMode.insensitive } },
                    { email: { contains: searchValue, mode: Prisma.QueryMode.insensitive } },
                    { documentIdentificationNumber: { contains: searchValue, mode: Prisma.QueryMode.insensitive } },
                    { phoneNumber: { contains: searchValue, mode: Prisma.QueryMode.insensitive } }
                ]
            }),
            ...(type && { type }),
            ...(status && { status }),
            ...(isActive !== undefined && { isActive }),
            ...(masterCompanyAccountId && { masterCompanyAccountId }),
            ...(accountCompanyId && { accountCompanyId }),
            ...(userCreatorId && { userCreatorId }),
            ...(emailValidated !== undefined && { emailValidated }),
            ...(documentIdentificationType && { documentIdentificationType })
        };

        const [users, totalItems] = await Promise.all([
            this.prisma.users.findMany({
                where,
                skip,
                take: pageSize,
                orderBy: { createdAt: 'desc' },
                include: {
                    image: true
                }
            }),
            this.prisma.users.count({ where })
        ]);

        // Convertir a entidades y usar el método getSimpleUsersListResponse
        const userEntities = UserEntity.fromPrismaArray(users);
        const simpleUserResponses = userEntities.map(user => user.getSimpleUsersListResponse());
        
        return PaginationResponse.create(simpleUserResponses, totalItems, currentPage, pageSize);
    }

    async findOne(id: string): Promise<UserEntity> {
        const user = await this.prisma.users.findUnique({ 
            where: { id },
            include: {
                image: true
            }
        });

        if (!user) {
            this.logger.warn(`User not found`, 'UserService', { userId: id });
            throw new NotFoundException({
                message: `Usuario con ID ${id} no encontrado`,
                userId: id,
                operation: 'findOne'
            });
        }

        return UserEntity.fromPrisma(user);
    }

    async findUserByEmail(email: string): Promise<UserEntity | null> {
        const user = await this.prisma.users.findUnique({
            where: { email },
            include: {
                image: true
            }
        });
        
        if (!user) {
            this.logger.warn(`User not found by email: ${email}`, 'UserService');
            return null;
        }
        
        this.logger.debug(`User found: ${email}, hasPassword: ${!!user.password}, passwordLength: ${user.password?.length || 0}`, 'UserService');
        return UserEntity.fromPrisma(user);
    }

    async update(id: string, updateUserDto: UpdateUserDto): Promise<UserEntity> {
        const user = await this.prisma.users.findUnique({ where: { id } });
        if (!user) {
            this.logger.warn(`User not found for update`, 'UserService', { userId: id });
            throw new NotFoundException({
                message: `User with ID ${id} not found`,
                userId: id,
                operation: 'update'
            });
        }
        
        // Encriptar la contraseña si se está actualizando
        let dataToUpdate = { ...updateUserDto };
        if (updateUserDto.password) {
            dataToUpdate.password = await this.hashPassword(updateUserDto.password);
        }
        
        const updatedUser = await this.prisma.users.update({
            where: { id },
            data: dataToUpdate,
            include: {
                image: true
            }
        });

        return UserEntity.toApiResponse(updatedUser);
    }

    async remove(id: string): Promise<UserEntity> {
        const user = await this.prisma.users.findUnique({ where: { id } });
        if (!user) {
            this.logger.warn(`User not found for deletion`, 'UserService', { userId: id });
            throw new NotFoundException({
                message: `User with ID ${id} not found`,
                userId: id,
                operation: 'remove'
            });
        }

        const deletedUser = await this.prisma.users.delete({ 
            where: { id },
            include: {
                image: true
            }
        });

        return UserEntity.toApiResponse(deletedUser);
    }

    /**
     * Método para subir y asignar imagen de perfil al usuario
     */
    async uploadUserImage(uploadUserImage: UploadUserImage): Promise<UserEntity> {
        const { file, options } = uploadUserImage;

        // 1. Verificar que el usuario existe
        const user = await this.prisma.users.findUnique({ 
            where: { id: options.userCreatorId },
            include: { image: true }
        });

        if (!user) {
            this.logger.warn(`User not found for image upload`, 'UserService', { userId: options.userCreatorId });
            throw new NotFoundException({
                message: `User with ID ${options.userCreatorId} not found`,
                userId: options.userCreatorId,
                operation: 'uploadUserImage'
            });
        }

        try {
            // 2. Si el usuario ya tiene una imagen, eliminarla completamente
            if (user.image) {
                await this.filesService.deleteFileAndRecord(user.image.id);
            }

            // 3. Subir la nueva imagen usando el FilesService
            await this.filesService.uploadFile(file, {...options, folderName: `users`, fileName: user.fullName.toLowerCase().replace(/\s+/g, '-')});

            // 4. Obtener el usuario actualizado con la nueva imagen
            const updatedUser = await this.prisma.users.findUnique({
                where: { id: options.userCreatorId },
                include: { image: true }
            });

            return UserEntity.fromPrisma(updatedUser);

        } catch (error) {
            this.logger.error(`Error uploading user image for user ${options.userCreatorId}`, error.stack, 'UserService', {
                userId: options.userCreatorId,
                fileName: file.originalname,
                error: error.message
            });
            throw new InternalServerErrorException({
                message: 'Error al subir imagen de usuario',
                originalError: error.message,
                operation: 'uploadUserImage',
                userId: options.userCreatorId
            });
        }
    }

    /**
     * Método para eliminar la imagen de perfil del usuario
     */
    async removeUserImage(userId: string): Promise<UserEntity> {
        // 1. Verificar que el usuario existe
        const user = await this.prisma.users.findUnique({ 
            where: { id: userId },
            include: { image: true }
        });

        if (!user) {
            this.logger.warn(`User not found for image removal`, 'UserService', { userId });
            throw new NotFoundException({
                message: `User with ID ${userId} not found`,
                userId: userId,
                operation: 'removeUserImage'
            });
        }

        if (!user.image) {
            this.logger.warn(`User does not have a profile image`, 'UserService', { userId });
            throw new NotFoundException({
                message: `User with ID ${userId} does not have a profile image`,
                userId: userId,
                operation: 'removeUserImage'
            });
        }

        try {
            await this.filesService.deleteFileAndRecord(user.image.id);

            const updatedUser = await this.prisma.users.findUnique({
                where: { id: userId },
                include: { image: true }
            });

            return UserEntity.fromPrisma(updatedUser);

        } catch (error) {
            this.logger.error(`Error removing user image for user ${userId}`, error.stack, 'UserService', {
                userId,
                imageId: user.image.id,
                error: error.message
            });
            throw new InternalServerErrorException({
                message: 'Error al eliminar imagen de usuario',
                originalError: error.message,
                operation: 'removeUserImage',
                userId: userId
            });
        }
    }

    /**
     * Verifica si una contraseña ya está hasheada con bcrypt
     */
    private isAlreadyHashed(password: string): boolean {
        return password.startsWith('$2b$') || password.startsWith('$2a$');
    }

    async hashPassword(password: string): Promise<string> {
        try {
            if (!password || password.trim().length === 0) {
                throw new BadRequestException({
                    message: 'La contraseña no puede estar vacía o ser nula',
                    operation: 'hashPassword'
                });
            }

            // Usar la variable de entorno jwtSecret para generar salt rounds consistentes
            const jwtSecret = this.configService.get<string>('jwtSecret');
            if (!jwtSecret) {
                this.logger.error('JWT secret no encontrado en variables de entorno', 'UserService');
                throw new InternalServerErrorException({
                    message: 'Configuración de JWT secret faltante',
                    operation: 'hashPassword'
                });
            }
            
            // Limpiar la contraseña de espacios en blanco
            const cleanPassword = password.trim();
            
            // Usar salt rounds más altos cuando tenemos el secret configurado
            const saltRounds = 12;

            this.logger.debug(`Hashing password with ${saltRounds} salt rounds`, 'UserService');
            
            const hashedPassword = await bcrypt.hash(cleanPassword, saltRounds);
            
            this.logger.debug(`Password hashed successfully, length: ${hashedPassword.length}`, 'UserService');
            
            return hashedPassword;
        } catch (error) {
            this.logger.error('Error hashing password', error.stack, 'UserService', {
                error: error.message
            });
            
            throw new InternalServerErrorException({
                message: 'Error al encriptar contraseña',
                originalError: error.message,
                operation: 'hashPassword'
            });
        }
    }

    async comparePassword(plainPassword: string, hashedPassword: string): Promise<boolean> {
        try {
            this.logger.debug(`Comparing passwords - plainLength: ${plainPassword?.length}, hashedLength: ${hashedPassword?.length}`, 'UserService');
            
            if (!plainPassword || !hashedPassword) {
                this.logger.error(`Missing password data - hasPlain: ${!!plainPassword}, hasHashed: ${!!hashedPassword}`, 'UserService');
                throw new BadRequestException({
                    message: 'Se requieren tanto la contraseña plana como la encriptada',
                    operation: 'comparePassword'
                });
            }

            // Limpiar espacios en blanco que podrían causar problemas
            const cleanPlainPassword = plainPassword.trim();
            const cleanHashedPassword = hashedPassword.trim();

            // Verificar que la contraseña hasheada tiene el formato correcto de bcrypt
            if (!cleanHashedPassword.startsWith('$2b$') && !cleanHashedPassword.startsWith('$2a$')) {
                this.logger.error(`Invalid bcrypt hash format: ${cleanHashedPassword.substring(0, 10)}...`, 'UserService');
                throw new BadRequestException({
                    message: 'Formato de hash de contraseña inválido',
                    operation: 'comparePassword'
                });
            }

            this.logger.debug(`About to compare plain: "${cleanPlainPassword}" with hash starting: ${cleanHashedPassword.substring(0, 10)}...`, 'UserService');
            
            const isMatch = await bcrypt.compare(cleanPlainPassword, cleanHashedPassword);
            
            this.logger.debug(`Password comparison result: ${isMatch}`, 'UserService');
            
            return isMatch;
        } catch (error) {
            this.logger.error(`Error comparing password: ${error.message}`, 'UserService');
            
            if (error instanceof BadRequestException) {
                throw error;
            }
            
            throw new InternalServerErrorException({
                message: 'Error al comparar contraseña',
                originalError: error.message,
                operation: 'comparePassword'
            });
        }
    }    
}