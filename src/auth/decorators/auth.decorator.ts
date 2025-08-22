import { applyDecorators, UseGuards } from "@nestjs/common";
import { ValidateUserTypes } from "./userType-protected.decorator";
import { JwtAuthGuard } from "../guards/jwt-auth.guard";
import { UserTypeGuard } from "../guards/user-type.guard";


export type ValidateRequestType = 'superAdmin' | 'admin';

const adminUserTypes = ['superAdmin', 'userAdmin'] as const;

export function ValidateUserAuth(userType?: ValidateRequestType) {
    const userTypes = userType && userType === 'superAdmin' ? userType  : adminUserTypes

    if (userType) {
        return applyDecorators(
            ValidateUserTypes(...userTypes),
            UseGuards(JwtAuthGuard, UserTypeGuard)
        )
    }

    return applyDecorators(
        UseGuards(JwtAuthGuard)
    )
}