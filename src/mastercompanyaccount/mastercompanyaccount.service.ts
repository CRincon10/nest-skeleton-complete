import { BadRequestException, Injectable } from '@nestjs/common';
import { CreateMasterCompanyAccountDto } from './dto/create-mastercompanyaccount.dto';
import { UpdateMasterCompanyAccountDto } from './dto/update-mastercompanyaccount.dto';
import { PrismaService } from 'src/prisma/prisma.service';

@Injectable()
export class MasterCompanyAccountService {

    constructor(
        private readonly prismaService: PrismaService,
    ) { }

    async create(createMasterCompanyAccountDto: CreateMasterCompanyAccountDto) {
        // verificar si el numero de documento o email ya existe
        const existingAccount = await this.prismaService.masterCompanyAccount.findFirst({
            where: {
                OR: [
                    { documentNumber: createMasterCompanyAccountDto.documentNumber },
                    { email: createMasterCompanyAccountDto.email }
                ]
            }
        });

        if (existingAccount) {
            throw new BadRequestException('El número de documento o email ya existe');
        }

        return this.prismaService.masterCompanyAccount.create({
            data: createMasterCompanyAccountDto,
        });
    }

    findAll() {
        return `This action returns all mastercompanyaccount`;
    }

    findOne(id: string) {
        return this.prismaService.masterCompanyAccount.findUnique({
            where: { id }
        });
    }

    update(id: number, updateMasterCompanyAccountDto: UpdateMasterCompanyAccountDto) {
        return `This action updates a #${id} mastercompanyaccount`;
    }

    remove(id: number) {
        return `This action removes a #${id} mastercompanyaccount`;
    }
}
