CLASS zcl_bvag_error_example_bl DEFINITION
  PUBLIC
  FINAL
  CREATE PRIVATE .

  PUBLIC SECTION.

    CLASS-DATA  singelton TYPE REF TO zcl_bvag_error_example_bl.

    CLASS-METHODS
      get_instance RETURNING VALUE(r_instance) TYPE REF TO zcl_bvag_error_example_bl.

    "! <p> Exception without constant  </p>
    "! <p> ZCX_BVAG_ERROR_SIMPLE is regular  </p>
    METHODS simple_case_no_constant
      RAISING zcx_bvag_error_simple.

    "! <p> Exception with constant  </p>
    "! <p> The constant is in public section of exception class ZCX_BVAG_ERROR_WITH_CONSTANTS.
    "! To use it we should map all palce holed. In demo ex_class is mapped only 1 one place holder</p>
    METHODS with_constant_no_place_holder
      RAISING zcx_bvag_error_with_constants.

    "! <p> Exception with constant  </p>
    "! <p> The constant is in public section of exception class ZCX_BVAG_ERROR_WITH_CONSTANTS is regular  </p>
    METHODS with_const_with_place_holeder
      RAISING zcx_bvag_error_with_constants.


    "! <p>RESUME statements ... </p>
    "! <p>RESUME exit the exception handling in the CATCH block of a resumable exception and continue processing from where the exception was raised.
    "!   - The exception context is preserved, and CLEANUP blocks are not executed.  </p>
    "! <p>RESUME Can only be specified within CATCH BEFORE UNWIND blocks of TRY control structures.  </p>
    "! <p> As a prerequisite, exceptions ...  </p>
    "! <p> RESUME must be raised using RAISE EXCEPTION statements or THROW additions of the COND and SWITCH operators with the RESUMABLE addition.  </p>
    "! <p> RESUME must be declared with the RESUMABLE addition in the RAISING clause of procedure signatures.  </p>
    "! <p> You can use the is_resumable attribute of exception objects to check if resuming is possible.  </p>
    METHODS resumable_exception
      RETURNING VALUE(r_result) TYPE char255
      RAISING   RESUMABLE(zcx_bvag_static_check).

    "! <p> RETRY statements ....   </p>
    "! <p> RETRY statement exit the exception handling in the CATCH block and continue with the TRY block of the current control structure.  </p>
    "! <p> RETRY statement cause the entire TRY control structure to process again. Remove the exception cause before or after RETRY in the TRY block executed again.  </p>
    "! <p> RETRY statement can only be specified within CATCH blocks of TRY control structures. </p>
    METHODS retry_exception
      IMPORTING i_skip_raise    TYPE abap_bool
      RETURNING VALUE(r_result) TYPE char255
      RAISING   zcx_bvag_static_check.

    "! <p> Method Catch regular(old style) exception
    "! and raise new one wish using system field(sy-...)  </p>
    METHODS fm_raise_cx
      RAISING zcx_bvag_static_check.

    "!<p> CLEANUP Statements     </p>
    "!<p>CLEANUP statements introduce statement blocks within a TRY control structure. </p>
    "!<p>They include implementations to create consistent states before further processing. </p>
    "!<p>The blocks' implementations are executed when an exception is raised, but the exception is handled externally, not within the same TRY structure.
    "!See notes in the ABAP Keyword Documentation for details on executing the CLEANUP blocks. </p>
    "!<p>CLEANUP blocks must be executed completely. Statements leaving the block (e.g., using RETURN) are not allowed, and any raised exceptions must be handled within the block. </p>
    "!<p>The INTO addition can optionally store a reference to the exception object. </p>
    "!
    "!
    "! <p>CLEANUP Block </p>
    "! <p>If the system does not find a handler for an exception in a TRY-ENDTRY structure, it searches for a handler in the enclosing TRY-ENDTRY structures from the inside out (as mentioned above).
    "! If the system does not find a handler here, it tries to propagate the exception to a procedure caller.
    "! Precisely one CLEANUP block can be defined in each TRY-ENDTRY structure. If the system has not found a handler for an exception,
    "! but the exception is handled in an enclosing TRY-ENDTRY structure or is propagated to a caller, the block is executed before the TRY-ENDTRY structure is exited.
    "! In the CLEANUP block, cleanup work can be executed for the context of the TRY block. For example, objects often have to be brought into a consistent state or external
    "! resources, to which an external handler no longer has access, have to be released. The nesting of TRY-ENDTRY blocks and the possible propagation of exceptions may mean that
    "! several CLEANUP blocks are executed before an exception is actually handled.
    "! Since the only purpose of the CLEANUP block is to restore the consistency of a context, it can only be exited in the normal way, in other words,
    "! once its last statement is reached. For this reason, all the statements that change the control flow, which cause the CLEANUP block to be exited and would initiate a processing
    "! block of the same program, are forbidden. This applies to statements such as RETURN, STOP, for example. For the same reason, all the exceptions that occur within
    "! a CLEANUP block must also be handled here. It is, however, permissible to leave the overall program (LEAVE PROGRAM) or call up procedures, programs, and screen sequences
    "! if the system returns to the CLEANUP block. The runtime environment always recognizes that a CLEANUP block is being exited illegally and then reacts with a runtime error. </p>
    METHODS cleanup
      RAISING zcx_bvag_static_check.

  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_bvag_error_example_bl IMPLEMENTATION.

  METHOD simple_case_no_constant.

    IF 1 = 2.
      MESSAGE ID 'ZBVAG_ERROR' TYPE 'E' NUMBER '003' INTO DATA(lv_dummy) WITH 'A' 'B' 'C' 'D'.
    ENDIF.

    RAISE EXCEPTION TYPE zcx_bvag_error_simple
      EXPORTING
        textid   = VALUE #( msgid = 'ZBVAG_ERROR'
                            msgno = '003'
                            attr1 = 'MV_MSGV1'
                            attr2 = 'MV_MSGV2'
                            attr3 = 'MV_MSGV3'
                            attr4 = 'MV_MSGV4' )
        mv_msgv1 = sy-msgv1
        mv_msgv2 = sy-msgv2
        mv_msgv3 = sy-msgv3
        mv_msgv4 = sy-msgv4.

  ENDMETHOD.

  METHOD with_constant_no_place_holder.

    IF 1 = 2.

      MESSAGE ID 'ZBVAG_ERROR' TYPE 'E' NUMBER '001' INTO DATA(lv_dummy).

    ENDIF.

    RAISE EXCEPTION TYPE zcx_bvag_error_with_constants
      EXPORTING
        textid = zcx_bvag_error_with_constants=>error_text_no_place_holder.


  ENDMETHOD.

  METHOD with_const_with_place_holeder.

    IF 1 = 2.

      MESSAGE ID 'ZBVAG_ERROR' TYPE 'E' NUMBER '002' INTO DATA(lv_dummy).

    ENDIF.

    RAISE EXCEPTION TYPE zcx_bvag_error_with_constants
      EXPORTING
        textid   = zcx_bvag_error_with_constants=>with_place_holder
        mv_msgv1 = 'A'.

  ENDMETHOD.

  METHOD get_instance.

    IF singelton IS NOT BOUND.

      singelton = NEW #(  ).

    ENDIF.

    r_instance = singelton.


  ENDMETHOD.

  METHOD resumable_exception.

    DATA ls_t100  TYPE scx_t100key.

      ls_t100-msgid =  'ZBVAG_ERROR'.
      ls_t100-msgno =  '004'.

    RAISE RESUMABLE EXCEPTION TYPE zcx_bvag_static_check
      EXPORTING
        textid = VALUE #( msgid = 'ZBVAG_ERROR'
                          msgno = '004' ).

    "Resume  after CATCH BEFORE UNWIND and RESUME

    MESSAGE i005(zbvag_error) INTO r_result.

  ENDMETHOD.

  METHOD fm_raise_cx.

    DATA  lt_day_attributes TYPE STANDARD TABLE OF casdayattr.


    CALL FUNCTION 'DAY_ATTRIBUTES_GET'
      EXPORTING
        date_from                  = '22222222'
        date_to                    = '22222222'
      TABLES
        day_attributes             = lt_day_attributes
      EXCEPTIONS
        factory_calendar_not_found = 1
        holiday_calendar_not_found = 2
        date_has_invalid_format    = 3
        date_inconsistency         = 4
        OTHERS                     = 5.

    IF sy-subrc <> 0.

      RAISE EXCEPTION TYPE zcx_bvag_static_check
        EXPORTING
          textid   = VALUE #( msgid = sy-msgid
                              msgno = sy-msgno
                              attr1 = 'MV_MSGV1'
                              attr2 = 'MV_MSGV2'
                              attr3 = 'MV_MSGV3'
                              attr4 = 'MV_MSGV4' )
          mv_msgv1 = sy-msgv1
          mv_msgv2 = sy-msgv2
          mv_msgv3 = sy-msgv3
          mv_msgv4 = sy-msgv4.

    ENDIF.

  ENDMETHOD.

  METHOD cleanup.

    TRY.

        RAISE EXCEPTION TYPE zcx_bvag_static_check
          EXPORTING
            textid = VALUE #( msgid = 'ZBVAG_ERROR'
                              msgno = '008' ).

      CLEANUP INTO DATA(cx).
        "Put ROLLBACK WORK
        "Put Exception into logger
        "Made some other change
        "Delete message

        cl_demo_output=>display( 'Call CLEANUP functionality!!!' ).

    ENDTRY.

  ENDMETHOD.

  METHOD retry_exception.


    IF  i_skip_raise = abap_false.

      RAISE EXCEPTION TYPE zcx_bvag_static_check
        EXPORTING
          textid   = VALUE #( msgid = 'ZBVAG_ERROR'
                              msgno = '007'
                              attr1 = 'MV_MSGV1'
                              attr2 = 'MV_MSGV2'
                              attr3 = 'MV_MSGV3'
                              attr4 = 'MV_MSGV4' )
          mv_msgv1 = sy-msgv1
          mv_msgv2 = sy-msgv2
          mv_msgv3 = sy-msgv3
          mv_msgv4 = sy-msgv4.
    ELSE.

      r_result = 'ReTry Work'.

    ENDIF.



  ENDMETHOD.

ENDCLASS.
