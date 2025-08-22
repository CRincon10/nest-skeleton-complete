import { PartialType } from "@nestjs/mapped-types";
import { IsArray, IsBoolean, IsEmail, IsEnum, IsOptional, IsString } from "class-validator";
import { CreateUserDto, UserType, UserStatus } from "./create-user.dto";

export class UpdateUserDto extends PartialType(CreateUserDto) {
    @IsString()
    @IsOptional()
    readonly fullName?: string;
    
    @IsBoolean()
    @IsOptional()
    readonly isActive?: boolean;
    
    @IsString()
    @IsOptional()
    readonly documentIdentificationType?: string;
    
    @IsString()
    @IsOptional()
    readonly documentIdentificationNumber?: string;
    
    @IsEnum(UserType)
    @IsOptional()
    readonly type?: UserType;
    
    @IsEmail()
    @IsOptional()
    readonly email?: string;
    
    @IsString()
    @IsOptional()
    readonly phoneNumber?: string;
    
    @IsString()
    @IsOptional()
    readonly password?: string;
    
    @IsString()
    @IsOptional()
    readonly address?: string;
    
    @IsOptional()
    readonly city?: any; // JSON field
    
    @IsOptional()
    readonly state?: any; // JSON field
    
    @IsArray()
    @IsString({ each: true })
    @IsOptional()
    readonly permissions?: string[];
    
    @IsEnum(UserStatus)
    @IsOptional()
    readonly status?: UserStatus;
    
    @IsString()
    @IsOptional()
    readonly firebaseTokenId?: string;
    
    @IsString()
    @IsOptional()
    readonly firebaseProviderName?: string;
    
    @IsBoolean()
    @IsOptional()
    readonly emailValidated?: boolean;
    
    @IsString()
    @IsOptional()
    readonly masterCompanyAccountId?: string;
    
    @IsString()
    @IsOptional()
    readonly masterCompanyAccountName?: string;
    
    @IsString()
    @IsOptional()
    readonly accountCompanyId?: string;
    
    @IsString()
    @IsOptional()
    readonly accountCompanyName?: string;
    
    @IsString()
    @IsOptional()
    readonly imageId?: string;
}