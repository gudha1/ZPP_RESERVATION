@AbapCatalog.sqlViewName: 'YF4BOM'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cds For F4 Material Data'
define view ZBOM_DATA_F4_MAT as select from ZBOM_DATA1
{
    key Material as Product, 
    ProductManufacturerNumber,
    description
} 

group by
    Material, 
    ProductManufacturerNumber,
    description
