@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Insurance Details'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
@Metadata.allowExtensions: true
define root view entity ZCV_Insurance 
   provider contract transactional_query
 as projection on ZIV_Insurance as Insurance
{
   @EndUserText.label: 'Insurance Number'
   key insurance_sno,
  @EndUserText.label: 'Policy Package'
   @Search.defaultSearchElement: true
  policy_package,
  @EndUserText.label: 'Policy Term'
  @Search.defaultSearchElement: true
  policy_term,
  @EndUserText.label: 'Policy Holder Name'
   @Search.defaultSearchElement: true
  policy_holder_name,
  @EndUserText.label: 'Policy Amount'
  @Semantics.amount.currencyCode: 'currency_code'
  premium_amount,
  currency_code
}
