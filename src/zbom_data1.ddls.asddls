@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZBOM_DATA_11'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBOM_DATA1 as select from  I_BillOfMaterialHeaderDEX_2 as a
           left outer join I_BillOfMaterialItemDEX_2 as b on (  a.BillOfMaterial = b.BillOfMaterial 
                                                          and a.BillOfMaterialCategory = b.BillOfMaterialCategory
                                                          and a.BillOfMaterialVariant = b.BillOfMaterialVariant  )
           left outer join I_MaterialBOMLink as c on (        a.BillOfMaterial          = c.BillOfMaterial 
                                                          and a.BillOfMaterialCategory  = c.BillOfMaterialCategory
                                                          and a.BillOfMaterialVariant   = c.BillOfMaterialVariant  )      
           left outer join I_Product as d on (  b.BillOfMaterialComponent = d.Product  )   
           left outer join I_ProductText    as e on (  d.Product = e.Product and e.Language = $session.system_language  ) 
           left outer join ZPP_UNIT_CONVERSTION as gss on ( gss.Product = b.BillOfMaterialComponent and gss.AlternativeUnit = b.BillOfMaterialItemUnit )   
//           left outer join ZBOM_STOCK_DATA1 as f on 
//                                                      ( f.Product = b.BillOfMaterialComponent
//                                                    and f.Plant = '1001' 
//                                                    )
           
{
  key c.Material  ,
  a.BOMHeaderBaseUnit ,
  @Semantics.quantity.unitOfMeasure: 'BOMHeaderBaseUnit'
  a.BOMHeaderQuantityInBaseUnit ,
  b.BillOfMaterialComponent ,
  b.BillOfMaterialItemUnit ,
  @Semantics.quantity.unitOfMeasure: 'BillOfMaterialItemUnit'
  b.BillOfMaterialItemQuantity,
  gss.QuantityDenominator,
  cast( b.BillOfMaterialItemQuantity / gss.QuantityDenominator as abap.dec( 13, 3 ) ) as BillOfMaterialItemQuantityTO,
  d.ProductManufacturerNumber ,
  d.BaseUnit,
  e.ProductName as description
//  ,
//  f.StorageLocation as toloacation,
//  @Semantics.quantity.unitOfMeasure: 'baseunit'
//  f.StockQty
}
where
a.BillOfMaterialVariant = '01'
//group by 







