*&---------------------------------------------------------------------*
*& Report  ZDS400_CONTROL_TREE                                         *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZDS400_CONTROL_TREE MESSAGE-ID tree_control_msg.

INCLUDE zctrlref_tree_def.

INCLUDE zctrlref_tree_application.

INCLUDE zctrlref_pbo_pai.

INCLUDE zctrlref_tree_inst.

START-OF-SELECTION.
* create the application object
* this object is needed to handle the ABAP Objects Events of
* Controls
  CREATE OBJECT tree_application.

  SET SCREEN 100.
