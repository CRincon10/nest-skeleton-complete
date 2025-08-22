import { BadRequestException, Injectable, UnauthorizedException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { PassportStrategy } from '@nestjs/passport';
import { ExtractJwt, Strategy } from 'passport-jwt';
import { UserService } from 'src/users/user.service';
import { UserEntity } from 'src/users/entities';
import { JwtPayload } from '../interfaces/jwt.payload';

@Injectable()
export class JwtStrategy extends PassportStrategy(Strategy) {
    constructor(
        private userService: UserService,
        private configService: ConfigService
    ) {
        const jwtSecret = configService.get<string>('jwtSecret');
        
        if (!jwtSecret) throw new Error('La variable de entorno JWT_SECRET es requerida');

        super({
            jwtFromRequest: ExtractJwt.fromAuthHeaderAsBearerToken(),
            ignoreExpiration: false,
            secretOrKey: jwtSecret,
        });
    }

    async validate(payload: JwtPayload): Promise<UserEntity> {
        const { email, sub: userId } = payload;
        
        let user: UserEntity | null = null;
        
        // Estrategia 1: Buscar por ID (más eficiente cuando tenemos el ID)
        if (userId) {
            user = await this.userService.findOne(userId);
            
            // Verificar que el email coincida como medida de seguridad adicional
            if (user && user.email !== email) throw new UnauthorizedException({ message: 'El email del token no coincide' });
        }
        
        // Estrategia 2: Si no encontramos por ID o no tenemos ID, buscar por email
        // Esto es útil para tokens de confirmación de email, reset de password, etc.
        if (!user && email) user = await this.userService.findUserByEmail(email);
        
        if (!user) throw new UnauthorizedException({ message: 'Usuario no encontrado' });

        if(user) {
            if (!user.isActive) throw new UnauthorizedException({ message: 'Usuario inactivo, por favor contacte soporte' });
            if( user.status !== 'enabled' ) throw new UnauthorizedException({ message: 'Usuario no habilitado, por favor contacte soporte' });
        }

        return user;
    }
}
