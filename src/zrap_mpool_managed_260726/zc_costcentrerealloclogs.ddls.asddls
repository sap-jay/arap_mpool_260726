@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cost Centre Realloc Logs Consumption'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_CostCentreReallocLogs as projection on ZI_CostCentreReallocLogs
{
    key RequestId,
    key LogId,
    ActionType,
    Actor,
    ActionAt,
    Comments,
    /* Associations */
    _reqest :redirected to parent ZC_CostCentreRealloc
}
