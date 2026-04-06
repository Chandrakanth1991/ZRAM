@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PRACTICE OF ASSOCIATIONS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZASSOCIATIONS with parameters f : abap.char(8)

 as select from /dmo/travel as a association[0..*] 
to /dmo/booking as _b on $projection.travel_id = _b.travel_id
{
key a.travel_id,
_b.booking_id,

 
@Semantics.amount.currencyCode: 'd' 
a.booking_fee,
a.currency_code as d,
_b.flight_date,
@Semantics.amount.currencyCode: 'c'
_b.flight_price,
_b.currency_code as c,
_b

    
}
where a.travel_id =$parameters.f 
