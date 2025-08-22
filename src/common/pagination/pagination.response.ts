export interface IPaginationRequest {
    searchValue?: string;
    dateRangeActive?: boolean;
    dateStart?: Date | string;
    dateEnd?: Date | string;
    page: number;
    pageSize: number;
}

export interface IPaginationResponse<T> {
    items: T[];
    totalPages: number;
    totalItems: number;
    currentPage: number;
    pageSize: number;
    hasNextPage: boolean;
    hasPreviousPage: boolean;
}

export class PaginationResponse<T> implements IPaginationResponse<T> {
    items: T[] = [];
    currentPage: number = 1;
    pageSize: number = 20;
    totalPages: number = 0;
    totalItems: number = 0;

    constructor(pageSize?: number) {
        if (pageSize) {
            this.pageSize = pageSize;
        }
    }

    get hasNextPage(): boolean {
        return this.currentPage < this.totalPages;
    }

    get hasPreviousPage(): boolean {
        return this.currentPage > 1;
    }

    // Método utilitario para crear una respuesta paginada
    static create<T>(
        items: T[],
        totalItems: number,
        currentPage: number,
        pageSize: number
    ): PaginationResponse<T> {
        const response = new PaginationResponse<T>(pageSize);
        response.items = items;
        response.currentPage = currentPage;
        response.totalItems = totalItems;
        response.totalPages = Math.ceil(totalItems / pageSize);
        return response;
    }
}