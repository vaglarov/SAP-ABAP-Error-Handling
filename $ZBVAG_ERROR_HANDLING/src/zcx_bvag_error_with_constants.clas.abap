CLASS zcx_bvag_error_with_constants DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_t100_message .


    CONSTANTS:
      BEGIN OF error_text_no_place_holder,
        msgid TYPE symsgid VALUE 'ZBVAG_ERROR',
        msgno TYPE symsgno VALUE '001',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF error_text_no_place_holder,

      BEGIN OF with_place_holder,
        msgid TYPE symsgid VALUE 'ZBVAG_ERROR',
        msgno TYPE symsgno VALUE '002',
        attr1 TYPE scx_attrname VALUE 'MV_MSGV1',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF with_place_holder .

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



CLASS zcx_bvag_error_with_constants IMPLEMENTATION.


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
