*"* ZSD — Quotation (BUS2030) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zsd_quotation PUBLIC.

  "! Wraps BAPI_QUOTATION_GETDETAILBOS.
  METHODS quotation_getdetailbos
    IMPORTING
      !internaluse TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !salesdocument TYPE BAPIVBELN-VBELN
    EXPORTING
      !quotationheader TYPE BAPISDHD
    CHANGING
      !extensionout TYPE zif_zsd_types=>tt_bapiparex
      !quotationaddress TYPE zif_zsd_types=>tt_bapisdcoad
      !quotationbillingdates TYPE zif_zsd_types=>tt_bapisdbpld
      !quotationbillingplans TYPE zif_zsd_types=>tt_bapisdbpl
      !quotationbusiness TYPE zif_zsd_types=>tt_bapisdbusi
      !quotationcfgscublbs TYPE zif_zsd_types=>tt_bapicublbm
      !quotationcfgscucfgs TYPE zif_zsd_types=>tt_bapicucfgm
      !quotationcfgscuins TYPE zif_zsd_types=>tt_bapicuinsm
      !quotationcfgscuprts TYPE zif_zsd_types=>tt_bapicuprtm
      !quotationcfgscurefs TYPE zif_zsd_types=>tt_bapicurefm
      !quotationcfgscuvals TYPE zif_zsd_types=>tt_bapicuvalm
      !quotationcfgscuvks TYPE zif_zsd_types=>tt_bapicuvkm
      !quotationcondhead TYPE zif_zsd_types=>tt_bapicondhd
      !quotationconditem TYPE zif_zsd_types=>tt_bapicondit
      !quotationconditions TYPE zif_zsd_types=>tt_bapisdcond
      !quotationcondqtyscale TYPE zif_zsd_types=>tt_bapicondqs
      !quotationcondvalscale TYPE zif_zsd_types=>tt_bapicondvs
      !quotationcontracts TYPE zif_zsd_types=>tt_bapisdcntr
      !quotationcreditcards TYPE zif_zsd_types=>tt_bapiccardm
      !quotationflows TYPE zif_zsd_types=>tt_bapisdflow
      !quotationitems TYPE zif_zsd_types=>tt_bapisditbos
      !quotationpartners TYPE zif_zsd_types=>tt_bapisdpart
      !quotationschedulelines TYPE zif_zsd_types=>tt_bapisdhedu
      !quotationservices TYPE zif_zsd_types=>tt_bapisdesllbos
      !quotationservicescond TYPE zif_zsd_types=>tt_bapiboscd
      !quotationservicescost TYPE zif_zsd_types=>tt_bapiboscost
      !quotationservicestext TYPE zif_zsd_types=>tt_bapieslltx
      !quotationstatusheaders TYPE zif_zsd_types=>tt_bapisdhdst
      !quotationstatusitems TYPE zif_zsd_types=>tt_bapisditst
      !quotationtextheaders TYPE zif_zsd_types=>tt_bapisdtehd
      !quotationtextlines TYPE zif_zsd_types=>tt_bapitextli
      !return TYPE zif_zsd_types=>tt_bapiret2
    RAISING zcx_zsd_error.

  "! Wraps BAPI_QUOTATION_GETLIST.
  "! No introspection JSON yet — stub signature.
  METHODS quotation_getlist RAISING zcx_zsd_error.

  "! Wraps BAPI_QUOTATION_CREATEFROMDATA2.
  METHODS quotation_createfromdata2
    IMPORTING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE OPTIONAL
      !convert TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !logic_switch TYPE BAPISDLS OPTIONAL
      !quotation_header_in TYPE BAPISDHD1
      !quotation_header_inx TYPE BAPISDHD1X OPTIONAL
      !salesdocumentin TYPE BAPIVBELN-VBELN OPTIONAL
      !sender TYPE BAPI_SENDER OPTIONAL
      !testrun TYPE BAPIFLAG-BAPIFLAG OPTIONAL
    EXPORTING
      !salesdocument TYPE BAPIVBELN-VBELN
    CHANGING
      !extensionex TYPE zif_zsd_types=>tt_bapiparex
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1
      !quotation_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb
      !quotation_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins
      !quotation_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt
      !quotation_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg
      !quotation_cfgs_refinst TYPE zif_zsd_types=>tt_bapicuref
      !quotation_cfgs_value TYPE zif_zsd_types=>tt_bapicuval
      !quotation_cfgs_vk TYPE zif_zsd_types=>tt_bapicuvk
      !quotation_conditions_in TYPE zif_zsd_types=>tt_bapicond
      !quotation_conditions_inx TYPE zif_zsd_types=>tt_bapicondx
      !quotation_items_in TYPE zif_zsd_types=>tt_bapisditm
      !quotation_items_inx TYPE zif_zsd_types=>tt_bapisditmx
      !quotation_keys TYPE zif_zsd_types=>tt_bapisdkey
      !quotation_partners TYPE zif_zsd_types=>tt_bapiparnr
      !quotation_schedules_in TYPE zif_zsd_types=>tt_bapischdl
      !quotation_schedules_inx TYPE zif_zsd_types=>tt_bapischdlx
      !quotation_text TYPE zif_zsd_types=>tt_bapisdtext
      !return TYPE zif_zsd_types=>tt_bapiret2
    RAISING zcx_zsd_error.

  "! Wraps BAPI_QUOTATION_CHANGE.
  "! No introspection JSON yet — stub signature.
  METHODS quotation_change RAISING zcx_zsd_error.

ENDINTERFACE.
