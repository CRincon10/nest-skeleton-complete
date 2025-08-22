import { Type } from 'class-transformer';
import { IsOptional, IsInt, Min, IsString, IsBoolean, IsDateString } from 'class-validator';
import { IPaginationRequest } from './pagination.response';

export class PaginationQueryDto implements IPaginationRequest {
    @IsOptional()
    @IsString()
    searchValue?: string;

    @IsOptional()
    @IsBoolean()
    @Type(() => Boolean)
    dateRangeActive?: boolean;

    @IsOptional()
    @IsDateString()
    dateStart?: string;

    @IsOptional()
    @IsDateString()
    dateEnd?: string;

    @IsInt()
    @Min(1)
    @Type(() => Number)
    page: number = 1;

    @IsInt()
    @Min(1)
    @Type(() => Number)
    pageSize: number = 20;
}
