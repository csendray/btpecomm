namespace csray_ecomm;

using {cuid, managed} from '@sap/cds/common';


entity Products {
    key ID        : Integer;
        name      : String;
        model     : String;
        unitprice : Decimal(10,2);
        stock     : Integer;
};


entity Customers {
    key ID      : Integer;
        name    : String(100);
        address : String(100);
        phone   : String(100);
}

entity Sales : cuid, managed {
        customerID : Integer;
        productID  : Integer;
        price      : Decimal(10,2);
}



entity sales_repo as
    select
        key sel.ID         as saleID,
            sel.customerID as customerID,
            sel.productID  as productID,
            sel.price      as salePrice,
            cus.name       as customerName,
            cus.address    as customerAddress,
            cus.phone      as customerPhone,
            prod.name      as productName,
            prod.model     as productModel,
            prod.unitprice as productPrice,
            prod.stock     as productStock
    from Sales as sel
    left join Customers as cus
        on sel.customerID = cus.ID
    left join Products as prod
        on sel.productID = prod.ID;