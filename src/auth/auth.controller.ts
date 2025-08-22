import { Body, Controller, Patch, Post, Query, Request, UseGuards } from '@nestjs/common';
import { AuthGuard } from '@nestjs/passport';
import { CreateUserDto } from 'src/users/dto';
import { AuthService } from './auth.service';
import { LoginUserDto } from './dto/auth.loginUser.dto';
import { JwtAuthGuard } from './guards/jwt-auth.guard';

@Controller('auth')
export class AuthController {
    constructor(private readonly authService: AuthService) { }

    @Post('register')
    async register(
        @Body() createUserDto: CreateUserDto
    ) {
        return this.authService.create(createUserDto);
    }

    @Post('login')
    async login(
        @Body() loginUserDto: LoginUserDto
    ) {
        return this.authService.login(loginUserDto);
    }

    @Post('refresh-token-expired')
    @UseGuards(AuthGuard('jwt-refresh'))
    async refreshTokenExpired(
        @Request() req: any,
    ) {
        return this.authService.refreshToken(req.user);
    }

    @UseGuards(JwtAuthGuard)

    @Patch('reset-password')
    async resetPassword(
        @Query('email') email: string,
        @Query('password') password: string
    ) {
        return this.authService.resetUserPassword(email, password);
    }
}