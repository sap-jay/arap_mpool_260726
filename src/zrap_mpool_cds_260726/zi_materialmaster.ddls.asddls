@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Master Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MaterialMaster
  as select from ymara
{
  key matnr as Matnr,
      ersda as Ersda,
      ernam as Ernam,
      laeda as Laeda,
      aenam as Aenam,
      vpsta as Vpsta,
      pstat as Pstat,
      lvorm as Lvorm,
      mtart as Mtart,
      mbrsh as Mbrsh,
      matkl as Matkl,
      bismt as Bismt,
      meins as Meins,
      bstme as Bstme,
      zeinr as Zeinr,
      zeiar as Zeiar,
      zeivr as Zeivr,
      zeifo as Zeifo,
      aeszn as Aeszn,
      blatt as Blatt,
      blanz as Blanz,
      ferth as Ferth,
      formt as Formt,
      groes as Groes,
      wrkst as Wrkst,
      normt as Normt,
      labor as Labor

}
