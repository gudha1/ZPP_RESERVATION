@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZASSET_NUMBER'
define root view entity ZASSET_NUMBER as select from I_FixedAsset

{
    key MasterFixedAsset,
        FixedAssetDescription
    
}
