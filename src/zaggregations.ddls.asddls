@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'aggregations'
@Metadata.ignorePropagatedAnnotations: true
define view entity zaggregations as select from /dmo/booking
{
key travel_id,
@Semantics.amount.currencyCode: 'currency_code'
max(flight_price) as max_price,

currency_code,
count(*) as total_bookings ,
flight_date 
}
where flight_date >$session.system_date
group by travel_id,flight_date,currency_code
having count(*) > 2

