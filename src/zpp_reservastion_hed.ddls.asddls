@AbapCatalog.sqlViewName: 'YREVSE'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cds For Resevation Cds'
define view ZPP_RESERVASTION_HED as select from I_ReservationDocumentItem
{
    key max(Reservation) as Reservation,
        GoodsRecipientName
}  
  group by 
   // Reservation,
    GoodsRecipientName
