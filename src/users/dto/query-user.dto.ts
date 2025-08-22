import { IsOptional, IsString, IsBoolean, IsEnum } from 'class-validator';
import { Transform } from 'class-transformer';
import { UserType, UserStatus } from '@prisma/client';

export class UserQueryDto {
    @IsOptional()
    @IsString()
    searchValue?: string;

    @IsOptional()
    @IsEnum(UserType)
    type?: UserType;

    @IsOptional()
    @IsEnum(UserStatus)
    status?: UserStatus;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => {
        if (value === 'true') return true;
        if (value === 'false') return false;
        return value;
    })
    isActive?: boolean;

    @IsOptional()
    @IsString()
    masterCompanyAccountId?: string;

    @IsOptional()
    @IsString()
    accountCompanyId?: string;

    @IsOptional()
    @IsString()
    companyId?: string;

    @IsOptional()
    @IsString()
    userCreatorId?: string;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => {
        if (value === 'true') return true;
        if (value === 'false') return false;
        return value;
    })
    emailValidated?: boolean;

    @IsOptional()
    @IsString()
    documentIdentificationType?: string;
}
