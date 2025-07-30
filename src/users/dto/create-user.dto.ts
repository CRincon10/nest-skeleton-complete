import { IsEmail, IsString } from "class-validator"

export class CreateUserDto {
    @IsString({message: 'The CompleteName most be a cool string'})
    readonly completeName: string;
    
    @IsString()
    readonly companyAccountId: string;
    
    @IsString()
    readonly companyAccountName: string;
    
    // readonly documentIdentificationType: UserDocumentType,  //TOPO:cambiar a dIType;
    
    @IsString()
    readonly documentIdentificationNumber: string;  //TODO: Cambiar a dINumber;
    
    @IsEmail()
    readonly email: string;
    
    @IsString()
    readonly phoneNumber: string;

    // readonly type: UserType;
    // readonly status: UserStatus;
    
    @IsString()
    readonly userCreatorId: string;


}