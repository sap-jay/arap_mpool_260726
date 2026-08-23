CLASS zcl_generate_yccr0002_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_generate_yccr0002_data IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA: lt_logs TYPE TABLE OF yccr0002,
          ls_log  LIKE LINE OF lt_logs.

    " Clear existing log data
    DELETE FROM yccr0002.

    " Select existing requests from header table
    SELECT request_id, status, requested_by, requested_at, approved_by, approved_at, rejection_reason
      FROM yccr0001
      INTO TABLE @DATA(lt_headers).

    IF lt_headers IS INITIAL.
      out->write( 'No header data found in YCCR0001. Please run ZCL_GENERATE_YCCR0001_DATA first.' ).
      RETURN.
    ENDIF.

    LOOP AT lt_headers INTO DATA(ls_header).

      " Every request starts with a 'CREATE' log (Log ID 0001)
      CLEAR ls_log.
      ls_log-request_id  = ls_header-request_id.
      ls_log-log_id      = '0001'.
      ls_log-action_type = 'CREATE'.
      ls_log-actor       = ls_header-requested_by.
      ls_log-action_at   = ls_header-requested_at.
      ls_log-comments    = 'Reallocation request created'.
      APPEND ls_log TO lt_logs.

      " Subsequent logs based on the header status
      CASE ls_header-status.

        WHEN '02'. " Submitted
          ls_log-log_id      = '0002'.
          ls_log-action_type = 'SUBMIT'.
          ls_log-actor       = ls_header-requested_by.
          ls_log-action_at   = ls_header-requested_at + 300. " 5 minutes after creation
          ls_log-comments    = 'Submitted for manager approval'.
          APPEND ls_log TO lt_logs.

        WHEN '03'. " Approved
          " Log 0002: Submit
          ls_log-log_id      = '0002'.
          ls_log-action_type = 'SUBMIT'.
          ls_log-actor       = ls_header-requested_by.
          ls_log-action_at   = ls_header-requested_at + 300.
          ls_log-comments    = 'Submitted for manager approval'.
          APPEND ls_log TO lt_logs.

          " Log 0003: Approve
          ls_log-log_id      = '0003'.
          ls_log-action_type = 'APPROVE'.
          ls_log-actor       = ls_header-approved_by.
          ls_log-action_at   = ls_header-approved_at.
          ls_log-comments    = 'Request approved successfully'.
          APPEND ls_log TO lt_logs.

        WHEN '04'. " Rejected
          " Log 0002: Submit
          ls_log-log_id      = '0002'.
          ls_log-action_type = 'SUBMIT'.
          ls_log-actor       = ls_header-requested_by.
          ls_log-action_at   = ls_header-requested_at + 300.
          ls_log-comments    = 'Submitted for manager approval'.
          APPEND ls_log TO lt_logs.

          " Log 0003: Reject
          ls_log-log_id      = '0003'.
          ls_log-action_type = 'REJECT'.
          ls_log-actor       = ls_header-approved_by.
          ls_log-action_at   = ls_header-approved_at.
          ls_log-comments    = ls_header-rejection_reason.
          APPEND ls_log TO lt_logs.

        WHEN '05'. " Withdrawn
          " Log 0002: Withdraw
          ls_log-log_id      = '0002'.
          ls_log-action_type = 'WITHDRAW'.
          ls_log-actor       = ls_header-requested_by.
          ls_log-action_at   = ls_header-requested_at + 600. " 10 minutes after creation
          ls_log-comments    = 'Request withdrawn by requester'.
          APPEND ls_log TO lt_logs.

        WHEN OTHERS. " Status '01' - New (Draft state, no extra logs needed)

      ENDCASE.

    ENDLOOP.

    " Insert logs into Table
    INSERT yccr0002 FROM TABLE @lt_logs.

    IF sy-subrc = 0.
      out->write( |Successfully inserted { lines( lt_logs ) } log records into YCCR0002.| ).
    ELSE.
      out->write( 'Failed to insert data into YCCR0002.' ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
