@AbapCatalog.sqlViewName: 'YLOC'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cds For Storage Location'
define view ZI_StorageLocation as select from I_StorageLocation
{
    key StorageLocation,
        StorageLocationName,
        Plant
}  
// where StorageLocation <> 'ST02' and StorageLocation <> 'ST03' and StorageLocation <> 'ST04' and StorageLocation <> 'ST05' and
// StorageLocation <> 'ST06' and StorageLocation <> 'ST07' and StorageLocation <> 'ST08' and StorageLocation <> 'ST09' and
// StorageLocation <> 'ST10' and StorageLocation <> 'ST11' and StorageLocation <> 'ST12' and StorageLocation <> 'ST13' and
// StorageLocation <> 'ST14' and StorageLocation <> 'ST15' and StorageLocation <> 'ST16' and StorageLocation <> 'ST17' and
// StorageLocation <> 'ST18' and StorageLocation <> 'ST27' and StorageLocation <> 'AC01' and StorageLocation <> 'TS01'


 group by 
        StorageLocation,
        StorageLocationName,
        Plant
