import { PartialType } from '@nestjs/mapped-types';
import { CreateCompanyAccountDto } from './create-companyaccount.dto';

export class UpdateCompanyAccountDto extends PartialType(CreateCompanyAccountDto) {}
