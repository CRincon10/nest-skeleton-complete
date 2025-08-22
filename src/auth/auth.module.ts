import { Module, forwardRef } from '@nestjs/common';
import { ConfigModule, ConfigService } from '@nestjs/config';
import { JwtModule } from '@nestjs/jwt';
import { PassportModule } from '@nestjs/passport';
import { MasterCompanyAccountModule } from 'src/mastercompanyaccount/mastercompanyaccount.module';
import { PrismaModule } from 'src/prisma/prisma.module';
import { UserModule } from 'src/users/user.module';
import { AuthController } from './auth.controller';
import { AuthService } from './auth.service';
import { JwtStrategy } from './strategies/jwt.strategy';
import { LocalStrategy } from './strategies/local.strategy';
import { RefreshStrategy } from './strategies/refresh.strategy';

@Module({
    controllers: [AuthController],
    providers: [AuthService, LocalStrategy, JwtStrategy, RefreshStrategy],
    exports: [AuthService, JwtStrategy, PassportModule, JwtModule, AuthModule],
    imports: [
        ConfigModule,
        PrismaModule,
        UserModule,
        forwardRef(() => MasterCompanyAccountModule),
        PassportModule,
        JwtModule.registerAsync({
            imports: [ConfigModule],
            inject: [ConfigService],
            useFactory: async (configService: ConfigService) => {
                const jwtSecret = configService.get<string>('jwtSecret');
                const jwtExpiration = configService.get<string>('jwtExpiration');

                if (!jwtSecret) throw new Error('La variable de entorno JWT_SECRET es requerida');
                if (!jwtExpiration) throw new Error('La variable de entorno JWT_EXPIRATION es requerida');

                return {
                    secret: jwtSecret,
                    signOptions: { 
                        expiresIn: jwtExpiration 
                    },
                };
            },
        }),
    ]
})
export class AuthModule { }
