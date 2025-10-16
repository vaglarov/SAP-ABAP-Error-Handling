"! <p>Inherit from CX_NO_CHECK</p>
"! <p>1. For errors that may occur anytime, cannot be handled locally in a meaningful way, or cannot be avoided even after a check.</p>
"!
"! <p>2. An example of such an error is a lack of memory. If such exceptions were checked statically or dynamically,
"! it would require specification in each procedure interface, which is not ideal for clear program structure.</p>
"!
"! <p>3.Note that exceptions derived from CX_NO_CHECK are always implicitly declared in all procedure interfaces.</p>
"!
CLASS zcx_bvag_no_check DEFINITION
  PUBLIC
    INHERITING FROM cx_no_check
  FINAL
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



CLASS zcx_bvag_no_check IMPLEMENTATION.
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
