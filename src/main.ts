import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';
import { AllExceptionsFilter } from './common/exceptions/http-exceptions.filter';

async function main() {
    const app = await NestFactory.create(AppModule);

    app.setGlobalPrefix('api')

    app.useGlobalPipes(
        new ValidationPipe({
            whitelist: true,
            forbidNonWhitelisted: true
        })
    )

    app.useGlobalFilters(new AllExceptionsFilter());

    await app.listen(process.env.PORT ? process.env.PORT : 8082);
}

main();
