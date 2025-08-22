import { UserStatus, UserType } from '@prisma/client';
import { IsArray, IsBoolean, IsEmail, IsEnum, IsOptional, IsString, Matches, MaxLength, MinLength } from "class-validator";

export class CreateUserDto {
    @IsString({ message: 'The fullName must be a string' })
    readonly fullName: string;
    
    @IsBoolean()
    @IsOptional()
    readonly isActive?: boolean;
    
    @IsString()
    readonly documentIdentificationType: string;
    
    @IsString()
    readonly documentIdentificationNumber: string;
    
    @IsEnum(UserType)
    @IsOptional()
    readonly type?: UserType;
    
    @IsEmail()
    readonly email: string;

    @IsString()
    readonly phoneNumber: string;
    
    @IsString()
    @MinLength(6, { message: 'The password must be at least 6 characters long' })
    @MaxLength(20, { message: 'The password must be at most 20 characters long' })
    @Matches(
        /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{6,20}$/,
        { message: 'The password must contain at least one uppercase letter, one lowercase letter, and one number' }
    )
    readonly password: string;
    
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
    readonly masterCompanyAccountId: string;
    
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
    readonly userCreatorId?: string;
    
    @IsString()
    @IsOptional()
    readonly imageId?: string;
}

// Re-exportar los enums de Prisma para facilitar el uso
export { UserStatus, UserType } from '@prisma/client';
