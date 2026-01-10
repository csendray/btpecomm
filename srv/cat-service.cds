// =====================================================
// Import Database Namespace
// =====================================================
// Alias the database layer (schema.cds) as `db`
// This allows explicit and controlled mapping
using { csray_ecomm as db } from '../db/schema';

// =====================================================
// Catalog OData Service
// =====================================================
// Exposes business entities via OData v4
// Acts as the service layer for UI, APIs, and integrations
service CatalogService {

    // -------------------------------------------------
    // Products Service Entity
    // -------------------------------------------------
    // Projection on Products master data
    // Used for product listing, search, and inventory view
    entity Products as projection on db.Products;

    // -------------------------------------------------
    // Customers Service Entity
    // -------------------------------------------------
    // Projection on Customers master data
    // Used for customer lookup and association with sales
    entity Customers as projection on db.Customers;

    // -------------------------------------------------
    // Sales Transaction Entity (Draft Enabled)
    // -------------------------------------------------
    // Supports transactional operations with draft handling
    // Draft allows save-as-draft, edit, and activate patterns
    @odata.draft.enabled
    entity Sales as projection on db.Sales;

    // -------------------------------------------------
    // Sales Report Entity (Read-only)
    // -------------------------------------------------
    // Projection on the database view `sales_repo`
    // Used for analytical and reporting purposes
    // No create/update/delete operations allowed
    @readonly
    entity SalesReport as projection on db.sales_repo;

}
