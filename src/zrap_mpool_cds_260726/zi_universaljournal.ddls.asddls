@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Universal Journal Entry'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_UniversalJournal
  as select from yacdoca
{

  key rldnr      as Rldnr,
  key rbukrs     as Rbukrs,
  key gjahr      as Gjahr,
  key belnr      as Belnr,
  key docln      as Docln,
      ryear      as Ryear,
      docnr_ld   as DocnrLd,
      rrcty      as Rrcty,
      rmvct      as Rmvct,
      vorgn      as Vorgn,
      vrgng      as Vrgng,
      bttype     as Bttype,
      cbttype    as Cbttype,
      awtyp      as Awtyp,
      awsys      as Awsys,
      aworg      as Aworg,
      awref      as Awref,
      awitem     as Awitem,
      awitgrp    as Awitgrp,
      subta      as Subta,
      xreversing as Xreversing,
      xreversed  as Xreversed,
      xtruerev   as Xtruerev,
      awtyp_rev  as AwtypRev,
      aworg_rev  as AworgRev,
      awref_rev  as AwrefRev,
      awitem_rev as AwitemRev,
      subta_rev  as SubtaRev,
      rcntr as rcost,
      
      @Semantics.amount.currencyCode: 'TransCurrency'
      cast(100000 as abap.curr( 15, 3 )) as AmountLocalCurrency,
      cast('USD' as abap.cuky( 5 )) as TransCurrency
}
