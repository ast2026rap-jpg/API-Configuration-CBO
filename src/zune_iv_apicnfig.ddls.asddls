@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'API Config Interface view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZUNE_IV_APICNFIG as select from zune_dt_apicnfig
{
key sap_id ,
user_id ,
pass ,
@Semantics.user.createdBy: true
created_by ,
@Semantics.systemDateTime.createdAt: true
created_at ,
 @Semantics.user.lastChangedBy: true
last_changed_by ,
@Semantics.systemDateTime.localInstanceLastChangedAt: true
last_changed_at 
    
}
