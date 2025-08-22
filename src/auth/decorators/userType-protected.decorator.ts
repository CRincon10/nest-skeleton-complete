import { SetMetadata } from "@nestjs/common";

export const META_TYPE_KEY = 'userType';

export const ValidateUserTypes = (...userTypes: string[]) => {
    return SetMetadata(META_TYPE_KEY, userTypes);
}