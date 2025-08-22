import { Module } from '@nestjs/common';
import { CompanyAccountService } from './companyaccount.service';
import { CompanyAccountController } from './companyaccount.controller';
import { PrismaService } from 'src/prisma/prisma.service';
import { PrismaModule } from 'src/prisma/prisma.module';

@Module({
    controllers: [CompanyAccountController],
    providers: [CompanyAccountService],
    imports: [PrismaModule],
})
export class CompanyAccountModule { }
