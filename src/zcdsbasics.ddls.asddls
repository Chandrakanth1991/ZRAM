@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'basics of cds views'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcdsbasics with parameters p_status : abap.char(10) as select from /dmo/travel as a join /dmo/booking as b on a.travel_id = b.travel_id
{
key a.travel_id,
a.agency_id,
@Semantics.amount.currencyCode: 'currency_code'
a.total_price,
a.currency_code,
b.booking_date,
b.booking_id

    
}
where a.currency_code =$parameters.p_status
