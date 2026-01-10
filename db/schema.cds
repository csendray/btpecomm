// =====================================================
// Database Namespace
// =====================================================
// All database artifacts (tables, views) will be created
// under this namespace in the HDI container
namespace csray_ecomm;

// =====================================================
// Common Reusable Aspects
// =====================================================
// cuid     → adds UUID-based primary key (ID)
// managed  → adds createdAt, createdBy, modifiedAt, modifiedBy
using { cuid, managed } from '@sap/cds/common';

// =====================================================
// Products Master Table
// =====================================================
// Stores product catalog information
entity Products {
    // Business key for the product
    key ID        : Integer;

    // Product name
    name          : String;

    // Product model or variant
    model         : String;

    // Unit selling price (decimal for monetary precision)
    unitprice     : Decimal(10,2);

    // Available inventory count
    stock         : Integer;
};

// =====================================================
// Customers Master Table
// =====================================================
// Stores customer master data
entity Customers {
    // Business key for the customer
    key ID      : Integer;

    // Customer full name
    name        : String(100);

    // Customer address
    address     : String(100);

    // Contact phone number
    phone       : String(100);
};

// =====================================================
// Sales Transaction Table
// =====================================================
// Stores individual sales transactions
entity Sales : cuid, managed {
    // Foreign key reference to Customers.ID
    customerID : Integer;

    // Foreign key reference to Products.ID
    productID  : Integer;

    // Final sale price (supports discounts, taxes, etc.)
    price      : Decimal(10,2);
};

// =====================================================
// Sales Reporting View (Read-only)
// =====================================================
// Denormalized view combining Sales, Customers, and Products
// Used for reporting, analytics, and read-only OData exposure
entity sales_repo as
    select
        // Sale identifier (UUID from Sales entity)
        key sel.ID         as saleID,

        // Customer reference
        sel.customerID    as customerID,

        // Product reference
        sel.productID     as productID,

        // Sale price at transaction time
        sel.price         as salePrice,

        // Customer attributes
        cus.name          as customerName,
        cus.address       as customerAddress,
        cus.phone         as customerPhone,

        // Product attributes
        prod.name         as productName,
        prod.model        as productModel,
        prod.unitprice    as productPrice,
        prod.stock        as productStock

    from Sales as sel

    // Join with Customers master data
    left join Customers as cus
        on sel.customerID = cus.ID

    // Join with Products master data
    left join Products as prod
        on sel.productID = prod.ID;
