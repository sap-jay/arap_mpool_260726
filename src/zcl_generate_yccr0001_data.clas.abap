CLASS zcl_generate_yccr0001_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_generate_yccr0001_data IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA: lt_header TYPE TABLE OF yccr0001,
          ls_header LIKE LINE OF lt_header,
          lv_tstmpl TYPE timestampl.

    " Clear existing data
    DELETE FROM yccr0001.

    " Get current system timestamp
    GET TIME STAMP FIELD lv_tstmpl.

    " ----------------------------------------------------------------------
    " 1. Status '01' - New
    " ----------------------------------------------------------------------
    TRY.
        ls_header-request_id       = cl_system_uuid=>create_uuid_x16_static( ).
      CATCH cx_uuid_error.
    ENDTRY.
    ls_header-perner               = '00100001'.
    ls_header-current_kostl        = 'CC_1000'.
    ls_header-new_kostal           = 'CC_2000'.
    ls_header-reason               = 'Draft request for internal review'.
    ls_header-status               = '01'. " New
    ls_header-budget_impact_amount = '2500.00'.
    ls_header-requested_by         = sy-uname.
    ls_header-requested_at         = lv_tstmpl.
    ls_header-approved_by          = ''.
    ls_header-approved_at          = 0.
    ls_header-rejection_reason     = ''.
    ls_header-local_last_changed   = lv_tstmpl.
    APPEND ls_header TO lt_header.

    " ----------------------------------------------------------------------
    " 2. Status '02' - Submitted
    " ----------------------------------------------------------------------
    TRY.
        ls_header-request_id       = cl_system_uuid=>create_uuid_x16_static( ).
      CATCH cx_uuid_error.
    ENDTRY.
    ls_header-perner               = '00100002'.
    ls_header-current_kostl        = 'CC_1000'.
    ls_header-new_kostal           = 'CC_3000'.
    ls_header-reason               = 'Transfer to IT Support division'.
    ls_header-status               = '02'. " Submitted
    ls_header-budget_impact_amount = '5000.00'.
    ls_header-requested_by         = sy-uname.
    ls_header-requested_at         = lv_tstmpl.
    ls_header-approved_by          = ''.
    ls_header-approved_at          = 0.
    ls_header-rejection_reason     = ''.
    ls_header-local_last_changed   = lv_tstmpl.
    APPEND ls_header TO lt_header.

    " ----------------------------------------------------------------------
    " 3. Status '03' - Approved
    " ----------------------------------------------------------------------
    TRY.
        ls_header-request_id       = cl_system_uuid=>create_uuid_x16_static( ).
      CATCH cx_uuid_error.
    ENDTRY.
    ls_header-perner               = '00100003'.
    ls_header-current_kostl        = 'CC_2000'.
    ls_header-new_kostal           = 'CC_5000'.
    ls_header-reason               = 'Departmental restructuring to Finance'.
    ls_header-status               = '03'. " Approved
    ls_header-budget_impact_amount = '12500.50'.
    ls_header-requested_by         = sy-uname.
    ls_header-requested_at         = lv_tstmpl.
    ls_header-approved_by          = 'MANAGER01'.
    ls_header-approved_at          = lv_tstmpl.
    ls_header-rejection_reason     = ''.
    ls_header-local_last_changed   = lv_tstmpl.
    APPEND ls_header TO lt_header.

    " ----------------------------------------------------------------------
    " 4. Status '04' - Rejected
    " ----------------------------------------------------------------------
    TRY.
        ls_header-request_id       = cl_system_uuid=>create_uuid_x16_static( ).
      CATCH cx_uuid_error.
    ENDTRY.
    ls_header-perner               = '00100004'.
    ls_header-current_kostl        = 'CC_2000'.
    ls_header-new_kostal           = 'CC_4000'.
    ls_header-reason               = 'Cross-company cost center movement'.
    ls_header-status               = '04'. " Rejected
    ls_header-budget_impact_amount = '8200.75'.
    ls_header-requested_by         = sy-uname.
    ls_header-requested_at         = lv_tstmpl.
    ls_header-approved_by          = 'MANAGER02'.
    ls_header-approved_at          = lv_tstmpl.
    ls_header-rejection_reason     = 'Budget threshold exceeded for Q3'.
    ls_header-local_last_changed   = lv_tstmpl.
    APPEND ls_header TO lt_header.

    " ----------------------------------------------------------------------
    " 5. Status '05' - Withdrawn
    " ----------------------------------------------------------------------
    TRY.
        ls_header-request_id       = cl_system_uuid=>create_uuid_x16_static( ).
      CATCH cx_uuid_error.
    ENDTRY.
    ls_header-perner               = '00100005'.
    ls_header-current_kostl        = 'CC_3000'.
    ls_header-new_kostal           = 'CC_1000'.
    ls_header-reason               = 'Request created in error'.
    ls_header-status               = '05'. " Withdrawn
    ls_header-budget_impact_amount = '1000.00'.
    ls_header-requested_by         = sy-uname.
    ls_header-requested_at         = lv_tstmpl.
    ls_header-approved_by          = ''.
    ls_header-approved_at          = 0.
    ls_header-rejection_reason     = ''.
    ls_header-local_last_changed   = lv_tstmpl.
    APPEND ls_header TO lt_header.

    " Insert into Table
    INSERT yccr0001 FROM TABLE @lt_header.

    IF sy-subrc = 0.
      out->write( |Successfully inserted { lines( lt_header ) } dummy records into YCCR0001.| ).
    ELSE.
      out->write( 'Failed to insert data into YCCR0001.' ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
