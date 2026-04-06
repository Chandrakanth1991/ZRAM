@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'association'
@Metadata.ignorePropagatedAnnotations: true
define view entity z_travel_book as select from zi_travel123 as t 
left outer join zi_booking123 as s on t.travel_id = s.travel_id
{
t.travel_id,
t.agency_id,
count(distinct s.booking_id) as total_bookings,
sum(case when s.flight_date >$session.system_date then 1 else 0 end) as future_bookings,
@Semantics.amount.currencyCode: 'currency_code'
max(s.flight_price) as max_price ,
@Semantics.amount.currencyCode: 'currency_code'
min(s.flight_price) as min_price,

s.currency_code
    
}
group by t.travel_id,t.agency_id,s.flight_price,s.currency_code,s.flight_date
having count(distinct s.booking_id)>2
