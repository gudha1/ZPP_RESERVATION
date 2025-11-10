@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Reservation Order '
define root view entity ZRES_ORDER


 as select from  I_ManufacturingOrderItem as a 
 inner join  I_ProductDescription as b on (b.Product = a.Product)
 inner join I_Product as d on (d.Product = b.Product )
 inner join  I_ManufacturingOrder as c on (c.ManufacturingOrder = a.ManufacturingOrder)
 left outer join ZPP_RESERVASTION_HED as e on (e.GoodsRecipientName = right(a.ManufacturingOrder,7 ) )
 left outer join I_MfgOrderWithStatus as f on ( f.ManufacturingOrder = a.ManufacturingOrder )
 
{
key a.ManufacturingOrder as ComponentOrder,
     a.MfgOrderPlannedStartDate,
     a.MfgOrderPlannedEndDate,
     a.ProductionUnit,
     a.MfgOrderPlannedTotalQty,
     a.MfgOrderItemGoodsReceiptQty,
     b.Product,
     b.ProductDescription,
     c.ManufacturingOrderType,
     d.ProductManufacturerNumber,
     e.Reservation,
     f.OrderIsReleased,
     f.OrderIsMarkedForDeletion,
     f.OrderIsTechnicallyCompleted
  
     
     
    
}
  where f.OrderIsMarkedForDeletion <> 'X' and f.OrderIsTechnicallyCompleted <> 'X' 
// where c.MfgOrderPlannedStartDate <= $session.system_date and 
//c.MfgOrderPlannedEndDate >= $session.system_date
  group by 

  a.ManufacturingOrder,
  a.MfgOrderPlannedStartDate,
  a.MfgOrderPlannedEndDate,
  a.ProductionUnit,
  a.MfgOrderPlannedTotalQty,
  a.MfgOrderItemGoodsReceiptQty,
   b.Product,
     b.ProductDescription,
     c.ManufacturingOrderType,
     d.ProductManufacturerNumber,
     e.Reservation,
     f.OrderIsReleased,
     f.OrderIsMarkedForDeletion,
     f.OrderIsTechnicallyCompleted

