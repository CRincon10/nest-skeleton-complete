import { CloudFile } from "../entities/file.entity";

export interface CreateUpdateCloudFileOptions {
    userCreatorId: string;
    userCreatorName?: string;
    masterCompanyAccountId: string;
    folderName: string;
    fileName?: string;
    masterCompanyAccountName?: string;
    accountCompanyId?: string;
    accountCompanyName?: string;
    paymentId?: string;
    paymentServiceAssistantId?: string;
    cargoServiceId?: string;
    orderServiceId?: string;
    userImageId?: string;
    idDocumentFrontImage?: string;
    idDocumentBackImage?: string;
    userIdBankCertificationImage?: string;
}

export interface UploadMultipleFilesResult {
    success: boolean;
    totalFiles: number;
    successfulUploads: number;
    failedUploads: number;
    results: CreateUpdateCloudFilesResult[];
}

export interface CreateUpdateCloudFilesResult {
    index: number;
    fileName: string;
    success: boolean;
    data?: CloudFile;
    error?: string;
}