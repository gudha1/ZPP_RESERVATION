@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Reservation Sumary  Order Cds View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZRES_Order_CDS as 
            select from I_ReservationDocumentItem
{
key  Product ,
 key  GoodsRecipientName ,
 BaseUnit ,
@Semantics.quantity.unitOfMeasure: 'BaseUnit'
sum ( ResvnItmRequiredQtyInBaseUnit ) as Qty   
}
where GoodsRecipientName is not initial
group by
Product ,
BaseUnit ,
GoodsRecipientName 

