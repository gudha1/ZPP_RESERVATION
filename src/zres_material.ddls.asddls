//@AbapCatalog.sqlViewName: ‘’
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ReservationMaterial' 
define root view entity ZRES_MATERIAL  as select from I_ProductPlantBasic as a
          inner join I_ProductDescription as b on ( a.Product = b.Product  and b.Language = 'E')
          inner join I_Product as C on ( C.Product = a.Product )
          left outer join I_StockQuantityCurrentValue_2( P_DisplayCurrency: 'INR' ) as e on ( e.Product = a.Product
//                                                    and e.Plant = '1001'  
                                                    and e.Plant = a.Plant
//                                                    and e.StorageLocation =  a.ProductionInvtryManagedLoc
                                                    and e.InventoryStockType = '01'
                                                    and e.ValuationAreaType = '1')
         
{
 key a.Product,
     b.ProductDescription,
     C.ProductManufacturerNumber,
     C.BaseUnit ,
     e.StorageLocation as toloacation,
     a.Plant,
     C.ProductOldID  as OldMaterial,
     @Semantics.quantity.unitOfMeasure: 'baseunit'
    sum( e.MatlWrhsStkQtyInMatlBaseUnit )  as StockQty

}
group by
a.Product,
     b.ProductDescription,
     C.ProductManufacturerNumber,
     C.BaseUnit ,
     C.ProductOldID,
     a.Plant ,
     e.StorageLocation 
