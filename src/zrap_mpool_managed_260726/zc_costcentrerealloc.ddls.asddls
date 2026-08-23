@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CC Reallocation Request Consuption'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_CostCentreRealloc
  as projection on ZR_CostCentreReallocTP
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
      LocalLastChanged,
      
      _logs : redirected to composition child ZC_CostCentreReallocLogs
}
