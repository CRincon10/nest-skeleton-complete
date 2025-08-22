import { BadRequestException, Injectable, Logger, NotFoundException, UnauthorizedException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { JwtService } from '@nestjs/jwt';
import { PrismaService } from 'src/prisma/prisma.service';
import { CreateUserDto } from 'src/users/dto';
import { UserEntity } from 'src/users/entities';
import { UserService } from 'src/users/user.service';
import { LoginUserDto } from './dto/auth.loginUser.dto';
import { MasterCompanyAccountService } from 'src/mastercompanyaccount/mastercompanyaccount.service';
import { JwtPayload } from './interfaces/jwt.payload';

@Injectable()
export class AuthService {

    private readonly logger = new Logger('AuthService');

    constructor(
        private readonly configService: ConfigService,
        private readonly prisma: PrismaService,
        private readonly userService: UserService,
        private readonly jwtService: JwtService,
        private readonly masterCompanyAccountService: MasterCompanyAccountService,
    ){}

    async create(createUserDto: CreateUserDto): Promise<{ user: UserEntity, token: string }> {
        const { email, password, masterCompanyAccountId } = createUserDto;

        const existingUser = await this.userService.findUserByEmail(email);
        if (existingUser !== null) {
            this.logger.error(`User with email ${email} already exists`);
            throw new BadRequestException({
                message: 'Ya existe un usuario con este email',
                email: email,
                operation: 'create'
            });
        }

        // Verificar que el masterCompanyAccount existe
        const masterCompanyAccount = await this.masterCompanyAccountService.findOne(masterCompanyAccountId);

        if (!masterCompanyAccount) {
            this.logger.error(`Master Company Account with ID ${masterCompanyAccountId} not found`);
            throw new NotFoundException({
                message: 'Cuenta empresa principal no encontrada',
                masterCompanyAccountId: masterCompanyAccountId,
                operation: 'create'
            });
        }

        try {
            const hashedPassword = await this.userService.hashPassword(password);

            const user = await this.userService.create({
                ...createUserDto,
                password: hashedPassword,
                isActive: true,
                emailValidated: false,
                masterCompanyAccountName: masterCompanyAccount.name
            });

            const tokenPayload: JwtPayload = {
                email: user.email,
                sub: user.id,
                purpose: 'login'
            }

            return { user: user.toApiResponse(), token: this.jwtService.sign(tokenPayload) };

        } catch (error) {
            this.logger.error(`Failed to create user with email ${email}`, error.stack, 'AuthService', {
                email: email,
                error: error.message
            });

            if (error instanceof BadRequestException || error instanceof NotFoundException) {
                throw error;
            }

            throw new BadRequestException({
                message: 'Error al crear usuario',
                originalError: error.message,
                operation: 'create',
                email: email
            });
        }
    }

    /**
     * Inicia sesión con email y contraseña, retorna JWT token
     */
    async login(loginUserDto: LoginUserDto): Promise<{
        access_token: string;
        user: UserEntity;
    }> {
        const { email, password } = loginUserDto;
        const user = await this.validateUser(email, password);

        if (!user) {
            this.logger.error(`Login failed for email: ${email}`, 'AuthService');
            throw new UnauthorizedException({
                message: 'Credenciales inválidas',
                email: email,
                operation: 'login'
            });
        }

        const payload: JwtPayload = {
            email: user.email.toLowerCase(),
            sub: user.id,  // 'sub' es el estándar JWT para el subject (user ID)
            purpose: 'login'
        };

        return {
            access_token: this.jwtService.sign(payload, { expiresIn: '60d' }),
            user: user.toApiResponse()  // Usamos toApiResponse() para excluir password
        };
    }

    /**
     * Valida las credenciales del usuario (usado por Passport LocalStrategy)
     */
    async validateUser(email: string, password: string): Promise<UserEntity | null> {
        try {
            const user = await this.userService.findUserByEmail(email.toLowerCase().trim());
            if (!user) return null;

            const isPasswordValid = await this.userService.comparePassword(password, user.password);
            if (!isPasswordValid) return null;

            return user;

        } catch (error) {
            this.logger.error(`Error validating user: ${email}`, error.stack, 'AuthService', {
                email: email,
                error: error.message
            });
            return null;
        }
    }

    async resetUserPassword(email: string, newPassword: string): Promise<{
        message: string;
        user: UserEntity;
    }> {
        // Buscar el usuario
        const user = await this.userService.findUserByEmail(email);

        if (!user) {
            throw new NotFoundException({
                message: 'Usuario no encontrado',
                email: email,
                operation: 'resetUserPassword'
            });
        }

        // Encriptar la nueva contraseña
        const hashedPassword = await this.userService.hashPassword(newPassword);

        // Actualizar la contraseña en la base de datos
        await this.prisma.users.update({
            where: { email },
            data: { password: hashedPassword }
        });

        return {
            message: 'Password reset successfully',
            user: user.toApiResponse()
        };
    }

    /**
     * Generar token para confirmación de email
     */
    async generateEmailConfirmationToken(email: string): Promise<string> {
        const payload: JwtPayload = {
            email: email,
            purpose: 'email-confirmation'
        };

        // Token con expiración más corta para confirmación de email (ej: 1 hora)
        return this.jwtService.sign(payload, { expiresIn: '1h' });
    }

    /**
     * Generar token para reset de contraseña
     */
    async generatePasswordResetToken(email: string): Promise<string> {
        const payload: JwtPayload = {
            email: email,
            purpose: 'password-reset'
        };

        // Token con expiración más corta para reset de password (ej: 15 minutos)
        return this.jwtService.sign(payload, { expiresIn: '15m' });
    }

    /**
     * Validar token de confirmación de email
     */
    async validateEmailConfirmationToken(token: string): Promise<UserEntity> {
        try {
            const payload = this.jwtService.verify<JwtPayload>(token);

            if (payload.purpose !== 'email-confirmation') {
                throw new BadRequestException('Propósito de token inválido');
            }

            const user = await this.userService.findUserByEmail(payload.email);
            if (!user) {
                throw new NotFoundException('Usuario no encontrado');
            }

            return user;
        } catch (error) {
            throw new BadRequestException('Token inválido o expirado');
        }
    }

    /**
     * Validar token de reset de contraseña
     */
    async validatePasswordResetToken(token: string): Promise<UserEntity> {
        try {
            const payload = this.jwtService.verify<JwtPayload>(token);

            if (payload.purpose !== 'password-reset') {
                throw new BadRequestException('Propósito de token inválido');
            }

            const user = await this.userService.findUserByEmail(payload.email);
            if (!user) {
                throw new NotFoundException('Usuario no encontrado');
            }

            return user;
        } catch (error) {
            throw new BadRequestException('Token inválido o expirado');
        }
    }

    // validar status del token y hacer un refresh
    async refreshToken(user: UserEntity) {
        try {
            const payload: JwtPayload = {
                email: user.email,
                sub: user.id,
                purpose: 'refresh-token'
            };
            return {
                access_token: this.jwtService.sign(payload, { expiresIn: '60d' }),
                user: user.toApiResponse()
            };
        } catch (error) {
            throw new BadRequestException('No se pudo refrescar el token');
        }
    }

}
