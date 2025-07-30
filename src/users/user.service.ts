import { Injectable } from '@nestjs/common';
import { UpdateUserDto } from './dto/update-user.dto';
import { CreateUserDto } from './dto/create-user.dto';
import { PrismaService } from 'src/prisma/prisma.service';
import { CustomError } from 'src/common/errors/custom-errors';


@Injectable()
export class UserService {
    constructor(
        private readonly prisma: PrismaService
    ){}

    async create(createUserDto: CreateUserDto){
        
    }

    findAll() {
        return {"nuevo": "234", "Segundo": "23423"}
    }

    findOne(id: number) {

    }

    async update(id: string, updateUserDto: UpdateUserDto) {
        const user = await this.prisma.users.findUnique({ where: { id } });
        if (!user) {
            throw CustomError.notFound("User not found").withMessage(`User with ID ${id} not found`);
        }
        
        return this.prisma.users.update({
            where: { id },
            data: updateUserDto,
        });
    }

    
    async remove(id: string){
        
    }
    
}


