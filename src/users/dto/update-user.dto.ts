import { PartialType } from "@nestjs/mapped-types";
import { Type } from "class-transformer";
import { IsArray, IsEmail, IsOptional, IsString, IsUUID, ValidateNested } from "class-validator";
import { CreateNotificationDto } from "src/notifications/dto/create-notification.dto";

// class KeyValuePair {
//     @IsString()
//     key: string;
//     value: any;
// };

// export class UpdateUserDynamicDto {
//     @IsArray()
//     @ValidateNested({ each: true })
//     @Type(() => KeyValuePair)
//     updates: KeyValuePair[];
// }

export class UpdateUserDto extends PartialType(CreateNotificationDto) {

    @IsString()
    @IsOptional()
    readonly name?: string;

    @IsEmail()
    @IsOptional()
    readonly email?: string;

    @IsString()
    @IsOptional()
    readonly password?: string;
}