//@AbapCatalog.sqlViewName: ''
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Cost Center CDS'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Reservation Order '
define root view entity ZCOST_CENTER as select from I_CostCenterText  as a
{
 key   a.CostCenter,
       a.CostCenterDescription
}
