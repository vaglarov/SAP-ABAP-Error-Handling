"! <p> Inherit from CX_DYNAMIC_CHECK </p>
"!
"! <p> 1. For exceptions that can be checked and avoided by preconditions</p>
"!
"! <p> 2. Unlike exception classes derived from CX_STATIC_CHECK, exception classes
"!derived from CX_DYNAMIC_CHECK do not enforce local handling or declaration in procedure interfaces.
"!
"! <p> 3. However, proper exception handling is necessary when you cannot prevent
"!the exceptions from being raised in your program logic.</p>
"!
"! <p> 4. Runtime checks verify whether local handling or explicit declaration
"!in procedure interfaces are available only if the exception is raised.</p>
"!
"! <p> 5. If, at runtime, such an exception is neither locally handled nor properly
"!declared in an interface and the exception is raised, a new exception of type
"!CX_SY_NO_HANDLER is raised, with the PREVIOUS attribute referencing the original exception.</p>

CLASS zcx_bvag_dynamic_check DEFINITION
  PUBLIC
  INHERITING FROM cx_dynamic_check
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



CLASS zcx_bvag_dynamic_check IMPLEMENTATION.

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
