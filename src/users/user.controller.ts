import {
    BadRequestException,
    Body,
    Controller,
    Delete,
    Get,
    Param,
    ParseUUIDPipe,
    Patch,
    Post,
    Query,
    Request,
    UploadedFile,
    UseInterceptors
} from '@nestjs/common';
import { ValidateUserAuth } from 'src/auth/decorators/auth.decorator';
import { PaginationQueryDto } from 'src/common';
import { FileUploadInterceptor, FileValidationInterceptor } from 'src/files/interceptors/file-upload.interceptor';
import { CreateUserDto, UpdateUserDto, UserQueryDto } from './dto';
import { UserEntity } from './entities';
import { FindAllUsersQuery, UploadUserImageRequest } from './interfaces/users-interfaces.models';
import { UserService } from './user.service';

@Controller('users')
export class UserController {

    constructor(private readonly userService: UserService) { }

    @Post()
    async create(@Body() createUserDto: CreateUserDto): Promise<UserEntity> {
        return this.userService.create(createUserDto);
    }

    @Post('find-all')
    @ValidateUserAuth('admin')
    async findAll(
        @Body() body: FindAllUsersQuery,
        @Request() req: any,
    ) {
        return this.userService.findAll({ ...body, userId: req.user.id });
    }

    @Get('simple-list')
    async findAllSimpleList(
        @Query() paginationQuery: PaginationQueryDto,
        @Query() filters: UserQueryDto
    ) {
        return this.userService.findAllSimpleList({ ...paginationQuery, ...filters });
    }

    @Post('register')
    async register(@Body() createUserDto: CreateUserDto): Promise<UserEntity> {
        return this.userService.create({
            ...createUserDto,
            isActive: true,
            emailValidated: false
        });
    }

    @Get(':id')
    async findOne(@Param('id', ParseUUIDPipe) id: string): Promise<UserEntity> {
        return this.userService.findOne(id);
    }

    @Patch(':id')
    async update(
        @Param('id', ParseUUIDPipe) id: string,
        @Body() updateUserDto: UpdateUserDto
    ): Promise<UserEntity> {
        return this.userService.update(id, updateUserDto);
    }

    @Delete(':id')
    async remove(@Param('id', ParseUUIDPipe) id: string): Promise<UserEntity> {
        return this.userService.remove(id);
    }

    @Post(':id/upload-image')
    @UseInterceptors(FileUploadInterceptor, FileValidationInterceptor)
    async uploadUserImage(
        @Param('id', ParseUUIDPipe) userId: string,
        @UploadedFile() file: Express.Multer.File,
        @Body() body: UploadUserImageRequest
    ): Promise<UserEntity> {
        if (!file) {
            throw new BadRequestException('No se ha proporcionado ningún archivo de imagen');
        }

        try {
            const updatedUser = await this.userService.uploadUserImage({ file, options: body.options });
            if (!updatedUser) throw new BadRequestException('No se pudo actualizar la imagen del usuario');
            return updatedUser;

        } catch (error) {
            throw new BadRequestException({
                message: 'Error al subir la imagen del usuario',
                error: error.message,
                userId: userId,
                operation: 'uploadUserImage'
            });
        }
    }

    @Delete(':id/image')
    async removeUserImage(@Param('id', ParseUUIDPipe) userId: string): Promise<UserEntity> {
        try {
            const updatedUser = await this.userService.removeUserImage(userId);
            if (!updatedUser) throw new BadRequestException('No se pudo eliminar la imagen del usuario');
            return updatedUser;

        } catch (error) {
            throw new BadRequestException({
                message: 'Error al eliminar la imagen del usuario',
                error: error.message,
                userId: userId,
                operation: 'removeUserImage'
            });
        }
    }
}
