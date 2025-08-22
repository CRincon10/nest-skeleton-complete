import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { FilesService } from './files.service';
import { FilesController } from './files.controller';
import { CloudStorageService } from './services/cloud-storage.service';
import { PrismaModule } from 'src/prisma/prisma.module';

@Module({
    imports: [PrismaModule, ConfigModule],
    controllers: [FilesController],
    providers: [FilesService, CloudStorageService],
    exports: [FilesService, CloudStorageService]
})
export class FilesModule { }
