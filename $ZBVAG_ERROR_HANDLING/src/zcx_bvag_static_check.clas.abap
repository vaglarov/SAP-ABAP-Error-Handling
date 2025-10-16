"!<p>Inherit from CX_STATIC_CHECK</p>
"!
"!<p> 1. Users must handle exceptions.</p>
"!
"!<p> 2. Exceptions that may occur in procedures should be handled locally within the
"! implementation or explicitly declared in the procedure interface so callers know what errors to expect.</p>
"!
"!<p> 3. Exception classes of type CX_STATIC_CHECK enforce this by performing a static check at compile time.
"! Procedure users must handle the exception locally in a TRY control structure or declare it in their
"! procedure interface to propagate the exception. If not, a warning is produced.</p>

CLASS zcx_bvag_static_check DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_t100_message .

    DATA mv_msgv1 TYPE symsgv READ-ONLY.
    DATA mv_msgv2 TYPE symsgv READ-ONLY.
    DATA mv_msgv3 TYPE symsgv READ-ONLY.
    DATA mv_msgv4 TYPE symsgv READ-ONLY.
    DATA mt_message TYPE bapiret2_tab READ-ONLY.
    DATA mv_message TYPE bapi_msg READ-ONLY.

    METHODS constructor
      IMPORTING
        !textid     LIKE if_t100_message=>t100key OPTIONAL
        !previous   LIKE previous OPTIONAL
        !mv_msgv1   TYPE symsgv OPTIONAL
        !mv_msgv2   TYPE symsgv OPTIONAL
        !mv_msgv3   TYPE symsgv OPTIONAL
        !mv_msgv4   TYPE symsgv OPTIONAL
        !mt_message TYPE bapiret2_tab OPTIONAL
        !mv_message TYPE bapi_msg OPTIONAL .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcx_bvag_static_check IMPLEMENTATION.
  METHOD constructor ##ADT_SUPPRESS_GENERATION.
    CALL METHOD super->constructor
      EXPORTING
        previous = previous.
    me->mv_msgv1 = mv_msgv1 .
    me->mv_msgv2 = mv_msgv2 .
    me->mv_msgv3 = mv_msgv3 .
    me->mv_msgv4 = mv_msgv4 .
    me->mt_message = mt_message .
    me->mv_message = mv_message .
    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
