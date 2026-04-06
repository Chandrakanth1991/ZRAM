@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'booking agency'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_booking123 as select from /dmo/booking
{
    key booking_id,
    travel_id,
    flight_date,
    @Semantics.amount.currencyCode: 'currency_code'
    flight_price,
    currency_code
    
}
