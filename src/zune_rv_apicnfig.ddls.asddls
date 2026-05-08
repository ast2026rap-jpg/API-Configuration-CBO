@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view APICONFIG'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZUNE_RV_APICNFIG
  as select from ZUNE_IV_APICNFIG 
{
  key sap_id,
      user_id,
      pass,
      @Semantics.user.createdBy: true
      created_by,
      @Semantics.systemDateTime.createdAt: true
      created_at,
      @Semantics.user.lastChangedBy: true
      last_changed_by,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at 
}
