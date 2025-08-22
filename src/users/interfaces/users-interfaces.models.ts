import { PaginationQueryDto } from "src/common";
import { UserQueryDto } from "../dto";

export interface UploadUserImageRequest {
    options: UploadUserImageOptions;
}

export interface UploadUserImage extends UploadUserImageRequest {
    file: Express.Multer.File;
}

interface UploadUserImageOptions {
    userCreatorId: string;
    masterCompanyAccountId: string;
    userCreatorName?: string;
    masterCompanyAccountName?: string;
    accountCompanyId?: string;
    accountCompanyName?: string;
}

export interface FindAllUsersQuery {
    pagination: PaginationQueryDto;
    filters: UserQueryDto;
    userId: string; // ID del usuario que realiza la consulta
}