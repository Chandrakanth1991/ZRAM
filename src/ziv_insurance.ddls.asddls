@AbapCatalog.sqlViewName: 'ZIVINSURANCE'
@AbapCatalog.compiler.compareFilter: true
//@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Insurance Details'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view ZIV_Insurance 
as select from zdb_insurance
{
    
  key insurance_sno,
  policy_package,
  policy_term,
  policy_holder_name,
  @Semantics.amount.currencyCode: 'currency_code'
  premium_amount,
  currency_code
  
     

}
