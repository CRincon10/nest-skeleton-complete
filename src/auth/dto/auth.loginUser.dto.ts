import { IsEmail, IsString, IsOptional, IsEnum, IsBoolean, IsArray, MinLength, Max, MaxLength, Matches } from "class-validator"
import { UserType, UserStatus } from '@prisma/client';

export class LoginUserDto {
    @IsEmail()
    readonly email: string;
    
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
    readonly firebaseTokenId?: string;
    
    @IsString()
    @IsOptional()
    readonly firebaseProviderName?: string;
}