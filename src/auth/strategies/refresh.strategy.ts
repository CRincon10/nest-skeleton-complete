import { Injectable, UnauthorizedException, Logger } from '@nestjs/common';
import { PassportStrategy } from '@nestjs/passport';
import { ExtractJwt, Strategy } from 'passport-jwt';
import { Request } from 'express';
import { ConfigService } from '@nestjs/config';
import { UserService } from 'src/users/user.service';
import { JwtPayload } from '../interfaces';

@Injectable()
export class RefreshStrategy extends PassportStrategy(Strategy, 'jwt-refresh') {
    private readonly logger = new Logger(RefreshStrategy.name);

    constructor(
        private readonly configService: ConfigService,
        private readonly userService: UserService,
    ) {
        const jwtSecret = configService.get<string>('jwtSecret');
        if (!jwtSecret) {
            throw new Error('La variable de entorno JWT_SECRET es requerida');
        }
        super({
            jwtFromRequest: ExtractJwt.fromExtractors([
                (req: Request) => {
                    const auth = req?.headers?.authorization;
                    if (!auth) return null;
                    const parts = auth.split(' ');
                    if (parts.length !== 2 || parts[0] !== 'Bearer') return null;
                    return parts[1];
                }
            ]),
            ignoreExpiration: true, // Permite procesar tokens expirados
            secretOrKey: jwtSecret,
        });
    }

    async validate(payload: JwtPayload) {
        const user = payload.sub 
            ? await this.userService.findOne(payload.sub) 
            : await this.userService.findUserByEmail(payload.email);

        if (!user) {
            throw new UnauthorizedException('Usuario no encontrado');
        }
        if (user.status === 'disabled' || user.status === 'suspended') {
            this.logger.warn(`Usuario inactivo: ${payload.email} status: ${user.status}`);
            throw new UnauthorizedException('Usuario inactivo');
        }
        return user;
    }
}
