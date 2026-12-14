*&---------------------------------------------------------------------
*
*& Report  ZGH_OBJ_DN
*
*&
*
*&---------------------------------------------------------------------
*
*&
*
*&
*
*&---------------------------------------------------------------------
*

REPORT  ZGH_OBJ_DN                    .

*---------------------------------------------------------------------*
*       CLASS DN DEFINITION
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
class DN definition.
  public section.
    methods: constructor
                importing pernr type persno,
             show_persnr
                exporting pernr type persno.
  protected section.
  private section.
    data: p_persnr type persno.
endclass.

*---------------------------------------------------------------------*
*       CLASS DN IMPLEMENTATION
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
class DN implementation.

  method constructor.
    p_persnr = pernr.
  endmethod.

  method show_persnr.
    pernr = p_persnr.
  endmethod.

endclass.

data:  dienstnehmer type ref to DN.

tables: pernr.

data:  g_persnr type persno.

get pernr.
  create object dienstnehmer exporting pernr = pernr-pernr.

  call method dienstnehmer->show_persnr importing pernr = g_persnr.
