@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Reservation copy'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZRES_RESERVATION as select from I_ReservationDocumentItem as a left outer join
                                                   I_Product as b on (a.Product = b.Product ) left outer join 
                                                   I_ProductDescription as c on (c.Product = a.Product)
{
    key a.Reservation,
    key a.Product,
        b.ProductManufacturerNumber,
        c.ProductDescription,
        a.BaseUnit,
        @Semantics.quantity.unitOfMeasure: 'BaseUnit'
        a.ResvnItmRequiredQtyInBaseUnit
}
