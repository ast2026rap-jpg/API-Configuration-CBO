@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view APICONFIG'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZUNE_PV_APICNFIG
  provider contract transactional_query
  as projection on ZUNE_RV_APICNFIG
{
      @EndUserText:{label: 'SAP ID',quickInfo: 'SAP ID'}
  key sap_id,
      @EndUserText:{label: 'User ID',quickInfo: 'User ID'}
      user_id,
      @EndUserText:{label: 'Pass',quickInfo: 'Pass'}
      pass,
      @EndUserText:{ label: 'Created By', quickInfo: 'User Who Created Record' }
      @Semantics.user.createdBy: true
      created_by,
      @EndUserText:{ label: 'Created At', quickInfo: 'Creation Timestamp' }
      @Semantics.systemDateTime.createdAt: true
      created_at,
      @EndUserText:{ label: 'Last Changed By', quickInfo: 'User Who Last Changed Record' }
      @Semantics.user.lastChangedBy: true
      last_changed_by,
      @EndUserText:{ label: 'Last Changed At', quickInfo: 'Last Change Timestamp' }
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at
      //_association_name // Make association public
}
