import { Controller, Get, Post, Body, Patch, Param, Delete } from '@nestjs/common';
import { CompanyAccountService } from './companyaccount.service';
import { CreateCompanyAccountDto } from './dto/create-companyaccount.dto';
import { UpdateCompanyAccountDto } from './dto/update-companyaccount.dto';

@Controller('companyAccount')
export class CompanyAccountController {
    constructor(private readonly companyAccountService: CompanyAccountService) { }

    @Post()
    create(@Body() createCompanyAccountDto: CreateCompanyAccountDto) {
        return this.companyAccountService.create(createCompanyAccountDto);
    }

    @Get()
    findAll() {
        return this.companyAccountService.findAll();
    }

    @Get(':id')
    findOne(@Param('id') id: string) {
        return this.companyAccountService.findOne(+id);
    }

    @Patch(':id')
    update(@Param('id') id: string, @Body() updateCompanyAccountDto: UpdateCompanyAccountDto) {
        return this.companyAccountService.update(+id, updateCompanyAccountDto);
    }

    @Delete(':id')
    remove(@Param('id') id: string) {
        return this.companyAccountService.remove(+id);
    }
}
