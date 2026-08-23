@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CC Reallocation Request Root'
//@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_CostCentreReallocTP
  as select from ZI_CostCentreRealloc
  composition [0..*] of ZI_CostCentreReallocLogs as _logs
{
  key RequestId,
      Perner,
      CurrentKostl,
      NewKostal,
      Reason,
      Status,
      StatusText,
      BudgetImpactAmount,
      RequestedBy,
      RequestedAt,
      ApprovedBy,
      ApprovedAt,
      RejectionReason,
      @Semantics.systemDateTime.lastChangedAt: true
      LocalLastChanged,

      _logs
}
