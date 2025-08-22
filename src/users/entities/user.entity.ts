import { UserType, UserStatus } from '@prisma/client';
import { Exclude } from 'class-transformer';

export class UserEntity {
    id: string;
    fullName: string;
    documentIdentificationType: string;
    documentIdentificationNumber: string;
    type: UserType;
    email: string;
    phoneNumber: string;
    
    @Exclude()
    password: string;
    
    address?: string;
    city?: string;
    state?: string;
    permissions: string[];
    createdAt: Date;
    updatedAt?: Date;
    status: UserStatus;
    firebaseTokenId?: string;
    firebaseProviderName?: string;
    emailValidated: boolean;
    isActive: boolean;
    
    // Campos actualizados según el nuevo schema
    masterCompanyAccountId: string;
    masterCompanyAccountName?: string;
    accountCompanyId?: string;
    accountCompanyName?: string;
    userCreatorId?: string;

    // Relaciones
    image?: any;
    imageId?: string;

    constructor(partial: Partial<UserEntity>) {
        Object.assign(this, partial);
    }

    /**
     * Método que retorna una respuesta simplificada para listas de usuarios
     * Incluye solo la información esencial para mostrar en listas
     */
    getSimpleUsersListResponse() {
        return {
            userId: this.id,
            userName: this.fullName,
            userEmail: this.email,
            userType: this.type,
            userStatus: this.status,
            userImage: this.getUserImage(),
            companyName: this.accountCompanyName || this.masterCompanyAccountName,
            emailValidated: this.emailValidated,
            createdAt: this.createdAt
        };
    }

    /**
     * Método que retorna la respuesta completa del usuario para API
     * Incluye toda la información excepto datos sensibles como password
     */
    toApiResponse(): any {
        return {
            id: this.id,
            fullName: this.fullName,
            documentIdentificationType: this.documentIdentificationType,
            documentIdentificationNumber: this.documentIdentificationNumber,
            type: this.type,
            email: this.email,
            phoneNumber: this.phoneNumber,
            address: this.address,
            city: this.city,
            state: this.state,
            permissions: this.permissions,
            createdAt: this.createdAt,
            updatedAt: this.updatedAt,
            status: this.status,
            firebaseTokenId: this.firebaseTokenId,
            firebaseProviderName: this.firebaseProviderName,
            emailValidated: this.emailValidated,
            isActive: this.isActive,
            masterCompanyAccountId: this.masterCompanyAccountId,
            masterCompanyAccountName: this.masterCompanyAccountName,
            accountCompanyId: this.accountCompanyId,
            accountCompanyName: this.accountCompanyName,
            userCreatorId: this.userCreatorId,
            imageId: this.imageId,
            userImage: this.getUserImage()
        };
    }

    /**
     * Método estático para convertir datos de Prisma a respuesta API
     * Útil para UserService cuando no necesitas la instancia completa
     */
    static toApiResponse(prismaUser: any): any {
        const userEntity = UserEntity.fromPrisma(prismaUser);
        return userEntity.toApiResponse();
    }

    /**
     * Método privado para obtener la imagen del usuario
     * Obtiene la URL de la imagen desde la relación con CloudFiles
     */
    private getUserImage(): string | null {
        if (!this.image) {
            return null;
        }

        // Retorna la URL de la imagen si existe
        return this.image.url || null;
    }

    /**
     * Método estático para crear una instancia desde el modelo de Prisma
     */
    static fromPrisma(prismaUser: any): UserEntity {
        return new UserEntity({
            id: prismaUser.id,
            fullName: prismaUser.fullName,
            documentIdentificationType: prismaUser.documentIdentificationType,
            documentIdentificationNumber: prismaUser.documentIdentificationNumber,
            type: prismaUser.type,
            email: prismaUser.email,
            phoneNumber: prismaUser.phoneNumber,
            address: prismaUser.address,
            city: prismaUser.city,
            state: prismaUser.state,
            permissions: prismaUser.permissions || [],
            password: prismaUser.password,
            createdAt: prismaUser.createdAt,
            updatedAt: prismaUser.updatedAt,
            status: prismaUser.status,
            firebaseTokenId: prismaUser.firebaseTokenId,
            firebaseProviderName: prismaUser.firebaseProviderName,
            emailValidated: prismaUser.emailValidated,
            isActive: prismaUser.isActive,
            masterCompanyAccountId: prismaUser.masterCompanyAccountId,
            masterCompanyAccountName: prismaUser.masterCompanyAccountName,
            accountCompanyId: prismaUser.accountCompanyId,
            accountCompanyName: prismaUser.accountCompanyName,
            userCreatorId: prismaUser.userCreatorId,
            imageId: prismaUser.imageId,
            image: prismaUser.image
        });
    }

    /**
     * Método estático para crear múltiples instancias desde un array de Prisma
     */
    static fromPrismaArray(prismaUsers: any[]): UserEntity[] {
        return prismaUsers.map(user => UserEntity.fromPrisma(user));
    }
}
function BeforeInsert(): (target: UserEntity, propertyKey: "checkEmailCapitalization", descriptor: TypedPropertyDescriptor<() => void>) => void | TypedPropertyDescriptor<() => void> {
    throw new Error('Function not implemented.');
}

