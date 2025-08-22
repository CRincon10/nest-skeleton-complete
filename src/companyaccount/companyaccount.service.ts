import { Injectable } from '@nestjs/common';
import { CreateCompanyAccountDto } from './dto/create-companyaccount.dto';
import { UpdateCompanyAccountDto } from './dto/update-companyaccount.dto';

@Injectable()
export class CompanyAccountService {
    create(createCompanyAccountDto: CreateCompanyAccountDto) {
        return 'This action adds a new companyaccount';
    }

    findAll() {
        return `This action returns all companyaccount`;
    }

    findOne(id: number) {
        return `This action returns a #${id} companyaccount`;
    }

    update(id: number, updateCompanyAccountDto: UpdateCompanyAccountDto) {
        return `This action updates a #${id} companyaccount`;
    }

    remove(id: number) {
        return `This action removes a #${id} companyaccount`;
    }
}
