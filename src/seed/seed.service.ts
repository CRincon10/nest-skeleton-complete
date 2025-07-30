import { Injectable } from '@nestjs/common';

@Injectable()
export class SeedService {


    populateDB(object: any){
        return 'SEED Executed'
    }
}
