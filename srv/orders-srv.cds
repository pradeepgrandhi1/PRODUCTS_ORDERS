using { products.db as db } from '../db/schema';

service orderMgmtService {

   entity orders as projection on db.orders;
   entity orderItems as projection on db.orderItems;

}
