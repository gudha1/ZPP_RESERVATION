@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'bOM STOCK DATA 1'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBOM_STOCK_DATA1 as select from I_StockQuantityCurrentValue_2( P_DisplayCurrency: 'INR' )
{
    key Product,
    key Plant,
    key StorageLocation,
        MaterialBaseUnit,
       @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
  sum( MatlWrhsStkQtyInMatlBaseUnit )  as StockQty
    
}
where
Plant = '1001' and
InventoryStockType = '01'
and ValuationAreaType = '1'
group by 
     Product,
     Plant,
     StorageLocation,
     MaterialBaseUnit
