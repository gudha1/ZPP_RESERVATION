@AbapCatalog.sqlViewName: 'YREFMATF4'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cds For F4 Material Data'
define view ZRES_MATERIAL_F4 as select from ZRES_MATERIAL
{
    key Product,
    ProductDescription,
    ProductManufacturerNumber,
    BaseUnit,
    Plant, 
    toloacation ,
    OldMaterial,
    sum( StockQty ) as StockQty
}
  group by 
    Product,
    ProductDescription,
    ProductManufacturerNumber,
    Plant,  
    toloacation ,
    OldMaterial,
    BaseUnit
  
