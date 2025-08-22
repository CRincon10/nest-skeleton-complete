import { Module } from '@nestjs/common';
import { UserModule } from './users/user.module';
// import { PrismaModule } from './prisma/prisma.module';
import { ConfigModule } from '@nestjs/config';
import { AuthModule } from './auth/auth.module';
import { CompanyAccountModule } from './companyaccount/companyaccount.module';
import { EnvConfiguration } from './config/env.config';
import { FilesModule } from './files/files.module';
import { MasterCompanyAccountModule } from './mastercompanyaccount/mastercompanyaccount.module';
import { MessagesWsModule } from './messages-ws/messages-ws.module';
import { NotificationsModule } from './notifications/notifications.module';
import { PaymentsModule } from './payments/payments.module';
import { SeedModule } from './seed/seed.module';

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
        MessagesWsModule,
    ],
    controllers: [],
    providers: [],
    exports:[]
})
export class AppModule { }
