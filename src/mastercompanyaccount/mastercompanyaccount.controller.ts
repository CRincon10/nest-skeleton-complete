import { Controller, Get, Post, Body, Patch, Param, Delete } from '@nestjs/common';
import { MasterCompanyAccountService } from './mastercompanyaccount.service';
import { CreateMasterCompanyAccountDto } from './dto/create-mastercompanyaccount.dto';
import { UpdateMasterCompanyAccountDto } from './dto/update-mastercompanyaccount.dto';
import { ValidateUserAuth } from 'src/auth/decorators/auth.decorator';

@Controller('masterCompanyAccount')
export class MasterCompanyAccountController {
    constructor(private readonly masterCompanyAccountService: MasterCompanyAccountService) { }

    @Post()
    @ValidateUserAuth('superAdmin')
    create(@Body() createMasterCompanyAccountDto: CreateMasterCompanyAccountDto) {
        return this.masterCompanyAccountService.create(createMasterCompanyAccountDto);
    }
    
    @Get()
    @ValidateUserAuth('superAdmin')
    findAll() {
        return this.masterCompanyAccountService.findAll();
    }

    @Get(':id')
    findOne(@Param('id') id: string) {
        return this.masterCompanyAccountService.findOne(id);
    }

    @Patch(':id')
    update(@Param('id') id: string, @Body() updateMasterCompanyAccountDto: UpdateMasterCompanyAccountDto) {
        return this.masterCompanyAccountService.update(+id, updateMasterCompanyAccountDto);
    }

    @Delete(':id')
    remove(@Param('id') id: string) {
        return this.masterCompanyAccountService.remove(+id);
    }
}
