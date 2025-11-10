@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bom Split Cds View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBOM_DATA as select from I_BillOfMaterialHeaderDEX_2 as a
           left outer join I_BillOfMaterialItemDEX_2 as b on (  a.BillOfMaterial = b.BillOfMaterial 
                                                          and a.BillOfMaterialCategory = b.BillOfMaterialCategory
                                                          and a.BillOfMaterialVariant = b.BillOfMaterialVariant  )
           left outer join I_MaterialBOMLink as c on (        a.BillOfMaterial          = c.BillOfMaterial 
                                                          and a.BillOfMaterialCategory  = c.BillOfMaterialCategory
                                                          and a.BillOfMaterialVariant   = c.BillOfMaterialVariant  )
     
           left outer join I_Product as d on (  b.BillOfMaterialComponent = d.Product  )   
           left outer join I_ProductText    as e on (  d.Product = e.Product and e.Language = $session.system_language  )                                                                                          
{

  key c.Material  ,
   a.BOMHeaderBaseUnit ,
  @Semantics.quantity.unitOfMeasure: 'BOMHeaderBaseUnit'
  a.BOMHeaderQuantityInBaseUnit ,
  b.BillOfMaterialComponent ,
  b.BillOfMaterialItemUnit ,
  @Semantics.quantity.unitOfMeasure: 'BillOfMaterialItemUnit'
  b.BillOfMaterialItemQuantity,
  d.ManufacturerBookPartNumber ,
  e.ProductName as description
      
}
where
a.BillOfMaterialVariant = '01'
