@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Project Cost & Performance'

define view entity ZI_EmployeeProject
  ///with parameters
   /// p_employeenumber : pernr_d   
  as select from ypa0001 as _empm
  association [1..*] to ZI_UniversalJournal as _finposting on $projection.CostCentre = _finposting.rcost
  //and _finposting.Gjahr      = $parameters.p_fiscalyear
{
  key pernr                                as PersonnelNumber,
      ename                                as EmployeeName,
      kostl                                as CostCentre,
      _finposting.Gjahr                    as FiscalYear,
      dats_days_between( begda, endda )    as ValidityDate,
      concat_with_space( sname, ename, 1 ) as FullNameDisplay,

      case persg
      when '1'
      then 'Active Employee'
      when '2' then 'Retiree'
      when '9' then 'External'
      else 'Unclassified'
      end                                  as EmployeeGroupText,

      case 
      when kostl is initial then 'Unassigned'
      else 'assigned'
      end as CostCentreAssignmedStatus,
      
      
      _finposting
}
//where
 // pernr = $parameters.p_employeenumber
