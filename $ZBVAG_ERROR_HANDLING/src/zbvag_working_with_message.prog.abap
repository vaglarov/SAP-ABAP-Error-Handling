*&---------------------------------------------------------------------*
*& Report zbvag_working_with_message
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zbvag_working_with_message MESSAGE-ID zbvag_message.

CLASS lcl_message DEFINITION.

  PUBLIC SECTION.
    CLASS-METHODS create_message_to_string
      IMPORTING i_msgid               TYPE symsgid
                i_msgnr               TYPE symsgno
                i_msgv1               TYPE symsgv OPTIONAL
                i_msgv2               TYPE symsgv OPTIONAL
                i_msgv3               TYPE symsgv OPTIONAL
                i_msgv4               TYPE symsgv OPTIONAL
      RETURNING VALUE(r_message_text) TYPE bapi_msg.


  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_message IMPLEMENTATION.

  METHOD create_message_to_string.

    CALL FUNCTION 'MESSAGE_TEXT_BUILD'
      EXPORTING
        msgid               = i_msgid
        msgnr               = i_msgnr
        msgv1               = i_msgv1
        msgv2               = i_msgv2
        msgv3               = i_msgv3
        msgv4               = i_msgv4
      IMPORTING
        message_text_output = r_message_text.

  ENDMETHOD.

ENDCLASS.

START-OF-SELECTION.

*1.
  IF 1 = 2.
    MESSAGE 'abc' TYPE 'I'.
  ENDIF.
*2.
  IF 1 = 2.
    MESSAGE i002(zbvag_message).
  ENDIF.
*3.  Need declaration of message in TOP  REPORT zbvag_working_with_message MESSAGE-ID zbvag_message.
  IF 1 = 2.
    MESSAGE i002.
  ENDIF.
*4.
  IF 1 = 2.
    MESSAGE i002(zbvag_message) WITH TEXT-001.
  ENDIF.
* 5.
  IF 1 = 2.
    MESSAGE TEXT-001 TYPE 'I'.
  ENDIF.
* 6.
  IF 1 = 2.
    MESSAGE  ID 'ZBVAG_MESSAGE' TYPE 'I' NUMBER 002.
  ENDIF.
*7.
  IF 1 = 2.
    MESSAGE  i002(zbvag_message) WITH '<Some text/Some object>'.
  ENDIF.
*8.
  IF 1 = 2.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 DISPLAY LIKE 'E'.
  ENDIF.
* 9.
  IF 1 = 2.
    MESSAGE  i002 WITH 'Some text'(001).
  ENDIF.
*10. Create a string from message
  IF 1 = 2.
    DATA(string_message) = lcl_message=>create_message_to_string( i_msgid = sy-msgid
                                                                  i_msgnr = sy-msgno ).
  ENDIF.
