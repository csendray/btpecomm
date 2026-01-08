using {csray_ecomm as db} from '../db/schema';

service CatalogService {

    entity Products    as projection on db.Products;

    entity Customers   as projection on db.Customers;

    @odata.draft.enabled
    entity Sales       as projection on db.Sales;

    @readonly
    entity SalesReport as projection on db.sales_repo;

}
