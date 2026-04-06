@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'for practice purpose'
@Metadata.ignorePropagatedAnnotations: true
define view entity zc_practice123 as select from /dmo/travel as  a join /dmo/booking as b on a.customer_id = b.customer_id
{
 key a.travel_id as TravelId,
    a.agency_id ,
    a.customer_id,
   
    @Semantics.amount.currencyCode: 'currency'
      a.booking_fee,
    a.currency_code as currency,
    b.flight_date
     
}
