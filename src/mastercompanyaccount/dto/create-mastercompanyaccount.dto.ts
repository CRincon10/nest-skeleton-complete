import { IsEmail, IsNotEmpty, IsObject, IsOptional, IsString, Matches, MaxLength, MinLength } from 'class-validator';

export class CreateMasterCompanyAccountDto {
    
    @IsString()
    @IsNotEmpty()
    @MaxLength(255)
    readonly name: string;

    @IsString()
    @IsNotEmpty()
    @MaxLength(50)
    readonly documentNumber: string;

    @IsString()
    @IsNotEmpty()
    @MaxLength(20)
    readonly nit: string;
    
    @IsEmail()
    @IsNotEmpty()
    @MaxLength(320)
    readonly email: string;

    @IsString()
    @IsNotEmpty()
    @MinLength(6, { message: 'The password must be at least 6 characters long' })
    @MaxLength(20, { message: 'The password must be at most 20 characters long' })
    @Matches(
        /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d]{6,20}$/,
        { message: 'The password must contain at least one uppercase letter, one lowercase letter, and one number' }
    )
    readonly userPassword?: string;

    @IsString()
    @IsNotEmpty()
    readonly userDocumentIdentificationType: string;
    
    @IsString()
    @IsNotEmpty()
    readonly userDocumentIdentificationNumber: string;

    @IsOptional()
    @IsString()
    @IsNotEmpty()
    @MaxLength(20)
    readonly phoneNumber: string;

    @IsOptional()
    @IsString()
    readonly address?: string;

    @IsOptional()
    @IsObject()
    readonly city?: any;

    @IsOptional()
    @IsObject()
    readonly state?: any;

    @IsOptional()
    @IsString()
    @MaxLength(255)
    readonly userOwnerId?: string;

    @IsOptional()
    @IsString()
    @MaxLength(255)
    readonly userOwnerName?: string;
}
