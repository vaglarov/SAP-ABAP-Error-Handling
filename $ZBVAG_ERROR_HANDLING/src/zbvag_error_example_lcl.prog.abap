*&---------------------------------------------------------------------*
*& Include zbvag_error_example_lcl
*&---------------------------------------------------------------------*

CLASS lcl_zbvag_error_example DEFINITION
  FINAL CREATE PRIVATE.

  PUBLIC SECTION.

    CLASS-DATA singelton TYPE REF TO lcl_zbvag_error_example.

    CLASS-METHODS: class_constructor.

    METHODS execute.

  PRIVATE SECTION.


ENDCLASS.

CLASS lcl_zbvag_error_example IMPLEMENTATION.

  METHOD class_constructor.

    singelton = NEW #(  ).

  ENDMETHOD.

  METHOD execute.

    TRY.

        CASE   abap_true.

          WHEN simple.
            zcl_bvag_error_example_bl=>get_instance( )->simple_case_no_constant( ).

          WHEN cons_pl.

            zcl_bvag_error_example_bl=>get_instance( )->with_const_with_place_holeder( ).

          WHEN cons_npl.

            zcl_bvag_error_example_bl=>get_instance( )->with_constant_no_place_holder( ).

          WHEN resume.

            TRY.

                DATA(result_text) = zcl_bvag_error_example_bl=>get_instance( )->resumable_exception( ).

                cl_demo_output=>display( result_text ).

              CATCH BEFORE UNWIND zcx_bvag_static_check INTO DATA(cx_resumable).

                cl_demo_output=>display( cx_resumable->get_longtext(  ) ).

                "ATANTION Do not use display message function, because message is actually the EXCEPTION.
                "ATANTION
                " MESSAGE cx_resumable TYPE if_xo_const_message=>info.

                RESUME.

            ENDTRY.

          WHEN fm_call.

            zcl_bvag_error_example_bl=>get_instance( )->fm_raise_cx( ).

          WHEN cleanup.

            zcl_bvag_error_example_bl=>get_instance( )->cleanup( ).

          WHEN re_try.

            TRY.

                DATA raise_exception TYPE abap_bool.

                DATA(re_try_result) = zcl_bvag_error_example_bl=>get_instance( )->retry_exception( raise_exception ).

                cl_demo_output=>display( re_try_result ).

              CATCH zcx_bvag_static_check INTO DATA(cx_re_try).

                raise_exception = abap_true.

                cl_demo_output=>display( cx_re_try->get_longtext(  ) ).

                RETRY.

            ENDTRY.

        ENDCASE.


      CATCH  cx_root INTO DATA(cx).

        MESSAGE cx TYPE if_xo_const_message=>info.

    ENDTRY.


    "Check CleanUP functionality without TRY-CATCH statement

    IF cleanup1 = abap_true.

      zcl_bvag_error_example_bl=>get_instance( )->cleanup( ).

    ENDIF.

  ENDMETHOD.

ENDCLASS.
