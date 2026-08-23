@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cost Centre Posting Count by Year'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CostCentreAgg
  as select from yacdoca
{

  key gjahr    as Fiscalyear,
  key rcntr    as CostCentre,
      count(*) as PostingCount
}

group by
  gjahr,
  rcntr
