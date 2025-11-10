@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Dcument Number'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZDOC_NUM as select from I_MaterialDocumentItem_2 as a left outer join 
            I_Product as b on ( b.Product = a.Material ) left outer join 
            I_ProductDescription as m on (m.Product = a.Material)
{
   key a.Material,
       a.MaterialDocument ,
       a.MaterialBaseUnit,
       @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
       a.QuantityInBaseUnit,
       b.ProductManufacturerNumber,
       m.ProductDescription
     
}
where
 a.DebitCreditCode = 'H'
