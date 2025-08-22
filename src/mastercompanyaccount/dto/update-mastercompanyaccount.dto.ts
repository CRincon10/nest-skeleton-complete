import { PartialType } from '@nestjs/mapped-types';
import { CreateMasterCompanyAccountDto } from './create-mastercompanyaccount.dto';

export class UpdateMasterCompanyAccountDto extends PartialType(CreateMasterCompanyAccountDto) {}
