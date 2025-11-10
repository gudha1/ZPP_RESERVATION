@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZBATCH_F4'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBATCH_F4 as select from I_StockQuantityCurrentValue_2( P_DisplayCurrency : 'INR' )
{
    key Product,
    key Plant,
    key Batch,
    StorageLocation
    
    
} where ValuationAreaType = '1' and MatlWrhsStkQtyInMatlBaseUnit > 0
