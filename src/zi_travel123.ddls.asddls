@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'travelling agency'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_travel123 as select from /dmo/travel
{
key travel_id,
agency_id,
customer_id,
begin_date,
end_date
    
}
