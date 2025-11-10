@ObjectModel.query.implementedBy: 'ABAP:ZRES_MATERIAL_STOCK_CLASS'
define custom entity ZRES_MATERIAL_STOCK

{
     key Product                        : abap.char(40);
         ProductDescription             : abap.char(40);
         ProductManufacturerNumber      : abap.char(40);
         BaseUnit                       : abap.unit( 3 );
         toloacation                    : abap.dec(7,2);
         @Semantics.quantity.unitOfMeasure: 'BaseUnit'
         StockQty                       : abap.quan(17,3);
  
}
