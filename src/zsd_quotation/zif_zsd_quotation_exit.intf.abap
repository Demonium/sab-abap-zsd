*"* ZSD — Quotation (BUS2030) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zsd_quotation constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zsd_quotation_exit PUBLIC.

  METHODS before_quotation_getdetailbos
    CHANGING
      !internaluse TYPE BAPIFLAG-BAPIFLAG
      !salesdocument TYPE BAPIVBELN-VBELN
      !quotationheader TYPE BAPISDHD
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
      !return TYPE zif_zsd_types=>tt_bapiret2.
  METHODS after_quotation_getdetailbos
    CHANGING
      !internaluse TYPE BAPIFLAG-BAPIFLAG
      !salesdocument TYPE BAPIVBELN-VBELN
      !quotationheader TYPE BAPISDHD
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
      !return TYPE zif_zsd_types=>tt_bapiret2.

  METHODS before_quotation_getlist.
  METHODS after_quotation_getlist.

  METHODS before_quotation_createfromdata2
    CHANGING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG
      !binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE
      !convert TYPE BAPIFLAG-BAPIFLAG
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG
      !logic_switch TYPE BAPISDLS
      !quotation_header_in TYPE BAPISDHD1
      !quotation_header_inx TYPE BAPISDHD1X
      !salesdocumentin TYPE BAPIVBELN-VBELN
      !sender TYPE BAPI_SENDER
      !testrun TYPE BAPIFLAG-BAPIFLAG
      !salesdocument TYPE BAPIVBELN-VBELN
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
      !return TYPE zif_zsd_types=>tt_bapiret2.
  METHODS after_quotation_createfromdata2
    CHANGING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG
      !binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE
      !convert TYPE BAPIFLAG-BAPIFLAG
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG
      !logic_switch TYPE BAPISDLS
      !quotation_header_in TYPE BAPISDHD1
      !quotation_header_inx TYPE BAPISDHD1X
      !salesdocumentin TYPE BAPIVBELN-VBELN
      !sender TYPE BAPI_SENDER
      !testrun TYPE BAPIFLAG-BAPIFLAG
      !salesdocument TYPE BAPIVBELN-VBELN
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
      !return TYPE zif_zsd_types=>tt_bapiret2.

  METHODS before_quotation_change.
  METHODS after_quotation_change.

ENDINTERFACE.
