import { forwardRef, Module } from '@nestjs/common';
import { AuthModule } from 'src/auth/auth.module';
import { PrismaModule } from 'src/prisma/prisma.module';
import { MasterCompanyAccountController } from './mastercompanyaccount.controller';
import { MasterCompanyAccountService } from './mastercompanyaccount.service';

@Module({
    controllers: [MasterCompanyAccountController],
    providers: [MasterCompanyAccountService],
    exports: [MasterCompanyAccountService],
    imports: [
        PrismaModule, 
        forwardRef(() => AuthModule),
    ],
})
export class MasterCompanyAccountModule { }
