@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Project - Consumption'
define view entity ZC_EMPLOYEEPROJECT
  as select from ZI_EmployeeProject
{
  key PersonnelNumber,
      EmployeeName,
      CostCentre,
      FiscalYear,
      ValidityDate,
      FullNameDisplay,
      EmployeeGroupText,
      CostCentreAssignmedStatus,
      /* Associations */
      _finposting
}
