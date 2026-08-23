@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cost Centre Realloc - Interface'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CostCentreRealloc
  as select from yccr0001
{
  key request_id           as RequestId,
      perner               as Perner,
      current_kostl        as CurrentKostl,
      new_kostal           as NewKostal,
      reason               as Reason,
      status               as Status,
      case status
      when '01' then 'New'
      when '02' then 'Submitted'
      when '03' then 'Approved'
      when '04' then 'Rejected'
      when '05' then 'Withdrawn'
      else 'Unknown'
      end                  as StatusText,
      budget_impact_amount as BudgetImpactAmount,
      requested_by         as RequestedBy,
      requested_at         as RequestedAt,
      approved_by          as ApprovedBy,
      approved_at          as ApprovedAt,
      rejection_reason     as RejectionReason,
      local_last_changed   as LocalLastChanged
}
