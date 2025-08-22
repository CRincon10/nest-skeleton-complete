import { FileTypes } from '@prisma/client';

export class CloudFile {
    id: string;
    // Campo obligatorio según schema
    masterCompanyAccountId: string;
    masterCompanyAccountName?: string;
    // Campos opcionales según schema
    accountCompanyId?: string;
    accountCompanyName?: string;
    name: string;
    type: FileTypes;
    url: string;
    fileExtension: string;
    size: number;
    createdAt: Date;
    updatedAt?: Date;
    index: number;

    // Relaciones opcionales
    userImageId?: string;
    idDocumentFrontImage?: string;
    idDocumentBackImage?: string;
    userIdBankCertificationImage?: string;
    cargoServiceId?: string;
    userCreatorId?: string;
    userCreatorName?: string;
    paymentId?: string;
    paymentServiceAssistantId?: string;
    orderServiceId?: string;

    // Relaciones expandidas (cuando se incluyen en las consultas)
    userImage?: any;
    userDocumentFrontImage?: any;
    userDocumentBackImage?: any;
    userBankCertificationImage?: any;
    cargoService?: any;
    payment?: any;

    constructor(partial: Partial<CloudFile>) {
        Object.assign(this, partial);
    }

    // Métodos utilitarios
    get sizeInMB(): number {
        return Math.round((this.size / (1024 * 1024)) * 100) / 100;
    }

    get sizeInKB(): number {
        return Math.round((this.size / 1024) * 100) / 100;
    }

    get isImage(): boolean {
        return this.type === FileTypes.image;
    }

    get isVideo(): boolean {
        return this.type === FileTypes.video;
    }

    get isDocument(): boolean {
        const docExtensions = ['.pdf', '.doc', '.docx', '.txt', '.rtf'];
        return docExtensions.some(ext => 
            this.fileExtension.toLowerCase().includes(ext)
        );
    }

    get formattedSize(): string {
        if (this.size < 1024) {
            return `${this.size} B`;
        } else if (this.size < 1024 * 1024) {
            return `${this.sizeInKB} KB`;
        } else {
            return `${this.sizeInMB} MB`;
        }
    }

    get fileTypeIcon(): string {
        switch (this.type) {
            case FileTypes.image:
                return '🖼️';
            case FileTypes.video:
                return '🎥';
            case FileTypes.audio:
                return '🎵';
            case FileTypes.text:
                return '📄';
            default:
                return '📁';
        }
    }

    // Método para verificar si el archivo es de un usuario específico
    isOwnedBy(userId: string): boolean {
        return this.userCreatorId === userId;
    }

    // Método para verificar si el archivo pertenece a una empresa específica
    belongsToCompany(companyId: string): boolean {
        return this.accountCompanyId === companyId || this.masterCompanyAccountId === companyId;
    }

    // Método para generar un resumen del archivo
    getSummary(): string {
        return `${this.name} (${this.formattedSize}) - ${this.type}`;
    }

    // Método para obtener la URL de vista previa (si es imagen)
    getPreviewUrl(): string | null {
        if (this.isImage) {
            return this.url;
        }
        return null;
    }

    // Método estático para crear desde datos de Prisma
    static fromPrisma(prismaData: any): CloudFile {
        return new CloudFile({
            id: prismaData.id,
            masterCompanyAccountId: prismaData.masterCompanyAccountId,
            masterCompanyAccountName: prismaData.masterCompanyAccountName,
            accountCompanyId: prismaData.accountCompanyId,
            accountCompanyName: prismaData.accountCompanyName,
            name: prismaData.name,
            type: prismaData.type,
            url: prismaData.url,
            fileExtension: prismaData.fileExtension,
            size: prismaData.size,
            createdAt: prismaData.createdAt,
            updatedAt: prismaData.updatedAt,
            index: prismaData.index,
            userImageId: prismaData.userImageId,
            idDocumentFrontImage: prismaData.idDocumentFrontImage,
            idDocumentBackImage: prismaData.idDocumentBackImage,
            userIdBankCertificationImage: prismaData.userIdBankCertificationImage,
            cargoServiceId: prismaData.cargoServiceId,
            userCreatorId: prismaData.userCreatorId,
            userCreatorName: prismaData.userCreatorName,
            paymentId: prismaData.paymentId,
            paymentServiceAssistantId: prismaData.paymentServiceAssistantId,
            orderServiceId: prismaData.orderServiceId,
            // Relaciones
            userImage: prismaData.userImage,
            userDocumentFrontImage: prismaData.userDocumentFrontImage,
            userDocumentBackImage: prismaData.userDocumentBackImage,
            userBankCertificationImage: prismaData.userBankCertificationImage,
            cargoService: prismaData.cargoService,
            payment: prismaData.payment
        });
    }

    // Método para convertir a JSON limpio (sin propiedades undefined)
    toJSON(): Record<string, any> {
        const result: Record<string, any> = {};
        
        Object.keys(this).forEach(key => {
            const value = (this as any)[key];
            if (value !== undefined && value !== null) {
                result[key] = value;
            }
        });

        return result;
    }
}
