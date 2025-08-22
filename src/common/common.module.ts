import { Module } from "@nestjs/common";
import { AxiosAdapter } from "./adapters/axios.adapter";
import { CustomExceptions } from "./exceptions/custom-exceptions";
import { LoggerModule } from "./logger/logger.module";

@Module({
    imports: [LoggerModule],
    providers: [AxiosAdapter, CustomExceptions],
    exports: [AxiosAdapter, CustomExceptions, LoggerModule]
})

export class CommonModule { }