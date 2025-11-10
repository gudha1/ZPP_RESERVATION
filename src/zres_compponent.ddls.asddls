@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS For Compponent '
define root view entity ZRES_COMPPONENT as select from  I_ReservationDocumentItem as a
inner join I_ReservationDocumentHeader as b on (b.Reservation = a.Reservation)
inner join I_ManufacturingOrderItem as c on (c.ManufacturingOrder = b.OrderID)
inner join I_ProductDescription as d on ( d.Product = a.Product and d.Language = 'E' )
inner join I_Product as g on(g.Product = d.Product)
//left outer join I_MaterialStock as e on ( e.Material = a.Product and e.Plant = a.Plant  )
left outer join I_StockQuantityCurrentValue_2( P_DisplayCurrency: 'INR' ) as e on ( e.Product = a.Product
                                                    and e.Plant = a.Plant  
                                                    and e.StorageLocation = a.StorageLocation
                                                    and e.InventoryStockType = '01'
                                                    and e.ValuationAreaType = '1')
inner join I_MfgOrderOperationComponent as f on (f.Reservation = a.Reservation and f.ReservationItem = a.ReservationItem)
left outer join ZPP_UNIT_CONVERSTION as gss on ( gss.Product = a.Product and gss.AlternativeUnit = a.EntryUnit )
 

{
  key a.Reservation,
  key a.ReservationItem, 
  a.Plant,
  a.Product,
  a.Batch,
  a.StorageLocation, 
  b.OrderID,
  a.ResvnItmRequiredQtyInBaseUnit,
  a.ResvnItmRequiredQtyInEntryUnit,
  cast( a.ResvnItmRequiredQtyInEntryUnit / gss.QuantityDenominator as abap.dec( 13, 3 ) ) as ResvnItmRequiredQtseUnitTO,
  a.ResvnItmWithdrawnQtyInBaseUnit,
  a.BaseUnit,
  a.EntryUnit,
  c.Batch as SetNumber,
  d.ProductDescription,
  @Semantics.quantity.unitOfMeasure: 'baseunit'
  sum( e.MatlWrhsStkQtyInMatlBaseUnit ) as StockQty,
  f.SalesOrder,
  f.SalesOrderItem,
  g.ProductManufacturerNumber
//  a.RequiredQuantity,
// a.WithdrawnQuantity,
//  a.BaseUnit

    
}  where a.ReservationItmIsMarkedForDeltn = ' '// and a.Product like 'S%'
  group by  
          a.Reservation,
          a.ReservationItem,
          a.Plant,
          a.Product,
          a.Batch,
          a.StorageLocation,
          b.OrderID,
          a.ResvnItmRequiredQtyInBaseUnit,
          a.ResvnItmRequiredQtyInEntryUnit,
          gss.QuantityDenominator,
          a.ResvnItmWithdrawnQtyInBaseUnit,
          a.BaseUnit,
          a.EntryUnit,
          c.Batch ,
          d.ProductDescription,
          f.SalesOrder,
          f.SalesOrderItem,
          g.ProductManufacturerNumber
          
