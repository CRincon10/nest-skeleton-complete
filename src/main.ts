import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe, Logger } from '@nestjs/common';
import { CustomExceptions } from './common/exceptions/custom-exceptions';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';

async function main() {
    const logger = new Logger('Bootstrap');
    const port = process.env.PORT ? process.env.PORT : 8082;

    const app = await NestFactory.create(AppModule, {
        logger: ['error', 'warn', 'log', 'debug', 'verbose']
    });

    app.setGlobalPrefix('api')

    app.useGlobalPipes(
        new ValidationPipe({
            whitelist: true,
            forbidNonWhitelisted: true
        })
    )

    app.useGlobalFilters(new CustomExceptions());

    const config = new DocumentBuilder()
        .setTitle('Tarexa App')
        .setDescription('Tarexa API description')
        .setVersion('1.0')
        .build();
    const documentFactory = () => SwaggerModule.createDocument(app, config);
    SwaggerModule.setup('api', app, documentFactory);

    await app.listen(port);
    logger.log(`Application is running on: http://localhost:${port}`);
}

main();
