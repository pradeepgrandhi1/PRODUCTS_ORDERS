using { products.db as db } from '../db/schema';


service MyService {

    @odata.draft.enabled
   entity products as projection on db.products; 
   

}

