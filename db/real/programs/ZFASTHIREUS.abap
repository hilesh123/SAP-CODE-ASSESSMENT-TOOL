REPORT ZFASTHIREUS .
  TABLES: RP50G.
  TABLES: PSPAR.
  TABLES: T001P.
  TABLES: T503.
  TABLES: P0001.
  TABLES: P0002.
  TABLES: P0006.
  TABLES: P0007.
  TABLES: P0008.
  TABLES: P0207.
  TABLES: P0208.
  TABLES: P0209.
  TABLES: P0210.
  DATA: 0210X        LIKE RP50G-ADINF.
  DATA: BEGIN OF COMMON PART INITIAL_VALUES.
  DATA: INITIAL_VALUES LIKE PINIT
        OCCURS 10 WITH HEADER LINE.
  DATA: END OF COMMON PART.
  DATA BEGIN OF PROPOSED_VALUES OCCURS 0.
       INCLUDE STRUCTURE PPROP.
  DATA END OF PROPOSED_VALUES.
  DATA: OK_CODE LIKE SY-UCOMM,
        FCODE LIKE SY-UCOMM,
      exit_obj TYPE REF TO if_ex_hr_fast_action_check,
      is_implemented TYPE c,
      progname TYPE char30,
      fields_screen TYPE fast_action_fields_tab,
      wa_fields_screen TYPE fast_action_fields,
      fields_involved TYPE fast_action_fields_tab,
      wa_fields_involved TYPE fast_action_fields,
      fields_to_set TYPE fast_action_fields_tab,
      wa_fields_to_set TYPE fast_action_fields,
      message_id TYPE symsgid,
      message_number TYPE symsgno,
      message_type TYPE symsgty,
      message_variable1 TYPE symsgv,
      message_variable2 TYPE symsgv,
      message_variable3 TYPE symsgv,
      message_variable4 TYPE symsgv,
      is_initial TYPE C VALUE 'X',
      first_time TYPE C VALUE 'X'.
  FIELD-SYMBOLS <field> TYPE ANY.

  INCLUDE ZFASTHIREUSO000 .
  INCLUDE ZFASTHIREUSI000 .
  INCLUDE ZFASTHIREUSF000 .
