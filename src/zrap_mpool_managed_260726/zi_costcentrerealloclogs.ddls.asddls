@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cost Centre Realloc Logs'
//@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CostCentreReallocLogs
  as select from yccr0002
  association to parent ZR_CostCentreReallocTP as _reqest on $projection.RequestId = _reqest.RequestId
{
  key request_id  as RequestId,
  key log_id      as LogId,
      action_type as ActionType,
      actor       as Actor,
      action_at   as ActionAt,
      comments    as Comments,

      _reqest
}
