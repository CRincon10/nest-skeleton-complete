import { Module } from '@nestjs/common';
import { UserModule } from './users/user.module';
// import { PrismaModule } from './prisma/prisma.module';
import { NotificationsModule } from './notifications/notifications.module';
import { AuthModule } from './auth/auth.module';
import { PaymentsModule } from './payments/payments.module';
import { FilesModule } from './files/files.module';
import { SeedModule } from './seed/seed.module';
import { ConfigModule } from '@nestjs/config';
import { EnvConfiguration } from './config/env.config';
import { Prisma } from '@prisma/client';
import { PrismaModule } from './prisma/prisma.module';
import { CompanyAccountModule } from './companyaccount/companyaccount.module';
import { MasterCompanyAccountModule } from './mastercompanyaccount/mastercompanyaccount.module';

@Module({
    // imports: [UsersModule, PrismaModule],
    imports: [
        ConfigModule.forRoot({
            load: [EnvConfiguration]
        }),
        
        UserModule, 
        NotificationsModule, 
        AuthModule, 
        PaymentsModule, 
        FilesModule, 
        SeedModule, 
        MasterCompanyAccountModule, 
        CompanyAccountModule,
    ],
    controllers: [],
    providers: [],
    exports:[]
})
export class AppModule { }
