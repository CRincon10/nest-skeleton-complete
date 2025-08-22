import { BadRequestException, CanActivate, ExecutionContext, Injectable, UnauthorizedException } from "@nestjs/common";
import { Reflector } from "@nestjs/core";
import { META_TYPE_KEY } from "../decorators/userType-protected.decorator";


@Injectable()
export class UserTypeGuard implements CanActivate {
    constructor(private readonly reflector: Reflector) { }

    canActivate(context: ExecutionContext): boolean {

        const userAllowedTypes = this.reflector.get<string[]>(META_TYPE_KEY, context.getHandler());

        if (!userAllowedTypes || userAllowedTypes.length === 0) return true;

        const req = context.switchToHttp().getRequest();
        const user = req.user;

        if (!user) throw new BadRequestException('User not found in request');
        
        if(userAllowedTypes.includes(user.type)) return true;

        throw new UnauthorizedException('User type not allowed for this operation');
    }

}