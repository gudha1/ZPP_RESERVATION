@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cds For Unit Converstion'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZPP_UNIT_CONVERSTION as select from I_ProductUnitsOfMeasure as a 
{
    key a.Product ,
        a.AlternativeUnit,
        a.QuantityDenominator
}
 group by
        a.Product ,
        a.AlternativeUnit,
        a.QuantityDenominator
