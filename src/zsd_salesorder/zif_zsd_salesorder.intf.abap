*"* ZSD — Sales Order (BUS2032) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zsd_salesorder PUBLIC.

  "! Wraps BAPI_SALESORDER_GETSTATUS.
  METHODS salesorder_getstatus
    IMPORTING
      !salesdocument TYPE BAPIVBELN-VBELN
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !statusinfo TYPE zif_zsd_types=>tt_bapisdstat
    RAISING zcx_zsd_error.

  "! Wraps BAPI_SALESORDER_GETLIST.
  METHODS salesorder_getlist
    IMPORTING
      !customer_number TYPE BAPI1007-CUSTOMER
      !document_date TYPE BAPIORDERS-DOC_DATE OPTIONAL
      !document_date_to TYPE BAPIORDERS-DOC_DATE OPTIONAL
      !material TYPE BAPIORDERS-MATERIAL OPTIONAL
      !material_evg TYPE BAPIMGVMATNR OPTIONAL
      !material_long TYPE BAPIORDERS-MATERIAL_LONG OPTIONAL
      !purchase_order TYPE BAPIORDERS-PURCH_NO OPTIONAL
      !purchase_order_number TYPE BAPIORDERS-PURCH_NO_C OPTIONAL
      !sales_organization TYPE BAPIORDERS-SALES_ORG
      !transaction_group TYPE BAPIFLAG-BAPIFLAG OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !extensionex TYPE zif_zsd_types=>tt_bapiparex
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !sales_orders TYPE zif_zsd_types=>tt_bapiorders
    RAISING zcx_zsd_error.

  "! Wraps BAPI_SALESORDER_REJECTIONREASONS.
  "! No introspection JSON yet — stub signature.
  METHODS salesorder_rejectionreasons RAISING zcx_zsd_error.

  "! Wraps BAPI_SALESORDER_CREATEFROMDAT2.
  METHODS salesorder_createfromdat2
    IMPORTING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE OPTIONAL
      !convert TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !logic_switch TYPE BAPISDLS OPTIONAL
      !order_header_in TYPE BAPISDHD1
      !order_header_inx TYPE BAPISDHD1X OPTIONAL
      !salesdocumentin TYPE BAPIVBELN-VBELN OPTIONAL
      !sender TYPE BAPI_SENDER OPTIONAL
      !testrun TYPE BAPIFLAG-BAPIFLAG OPTIONAL
    EXPORTING
      !salesdocument TYPE BAPIVBELN-VBELN
    CHANGING
      !extensionex TYPE zif_zsd_types=>tt_bapiparex
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !order_ccard TYPE zif_zsd_types=>tt_bapiccard
      !order_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb
      !order_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins
      !order_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt
      !order_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg
      !order_cfgs_refinst TYPE zif_zsd_types=>tt_bapicuref
      !order_cfgs_value TYPE zif_zsd_types=>tt_bapicuval
      !order_cfgs_vk TYPE zif_zsd_types=>tt_bapicuvk
      !order_conditions_in TYPE zif_zsd_types=>tt_bapicond
      !order_conditions_inx TYPE zif_zsd_types=>tt_bapicondx
      !order_items_in TYPE zif_zsd_types=>tt_bapisditm
      !order_items_inx TYPE zif_zsd_types=>tt_bapisditmx
      !order_keys TYPE zif_zsd_types=>tt_bapisdkey
      !order_partners TYPE zif_zsd_types=>tt_bapiparnr
      !order_schedules_in TYPE zif_zsd_types=>tt_bapischdl
      !order_schedules_inx TYPE zif_zsd_types=>tt_bapischdlx
      !order_text TYPE zif_zsd_types=>tt_bapisdtext
      !partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1
      !return TYPE zif_zsd_types=>tt_bapiret2
    RAISING zcx_zsd_error.

  "! Wraps BAPI_SALESORDER_CHANGE.
  METHODS salesorder_change
    IMPORTING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !logic_switch TYPE BAPISDLS OPTIONAL
      !no_status_buf_init TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !order_header_in TYPE BAPISDH1 OPTIONAL
      !order_header_inx TYPE BAPISDH1X
      !salesdocument TYPE BAPIVBELN-VBELN
      !simulation TYPE BAPIFLAG-BAPIFLAG OPTIONAL
    CHANGING
      !conditions_in TYPE zif_zsd_types=>tt_bapicond
      !conditions_inx TYPE zif_zsd_types=>tt_bapicondx
      !extensionex TYPE zif_zsd_types=>tt_bapiparex
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !order_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb
      !order_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins
      !order_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt
      !order_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg
      !order_cfgs_refinst TYPE zif_zsd_types=>tt_bapicuref
      !order_cfgs_value TYPE zif_zsd_types=>tt_bapicuval
      !order_cfgs_vk TYPE zif_zsd_types=>tt_bapicuvk
      !order_item_in TYPE zif_zsd_types=>tt_bapisditm
      !order_item_inx TYPE zif_zsd_types=>tt_bapisditmx
      !order_keys TYPE zif_zsd_types=>tt_bapisdkey
      !order_text TYPE zif_zsd_types=>tt_bapisdtext
      !partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1
      !partnerchanges TYPE zif_zsd_types=>tt_bapiparnrc
      !partners TYPE zif_zsd_types=>tt_bapiparnr
      !return TYPE zif_zsd_types=>tt_bapiret2
      !schedule_lines TYPE zif_zsd_types=>tt_bapischdl
      !schedule_linesx TYPE zif_zsd_types=>tt_bapischdlx
    RAISING zcx_zsd_error.

  "! Wraps BAPI_SALESORDER_CONFIRMDELVRY.
  METHODS salesorder_confirmdelvry
    IMPORTING
      !salesdocument TYPE BAPIVBELN-VBELN
    CHANGING
      !dlvitem TYPE zif_zsd_types=>tt_bapisddlvitem
      !dlvitemdata TYPE zif_zsd_types=>tt_bapisddlvitemdata
      !return TYPE zif_zsd_types=>tt_bapiret2
      !tokenreference TYPE zif_zsd_types=>tt_csl_tr_exs
    RAISING zcx_zsd_error.

  "! Wraps BAPI_SALESORDER_SIMULATE.
  METHODS salesorder_simulate
    IMPORTING
      !convert_parvw_auart TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !order_header_in TYPE BAPISDHEAD
    EXPORTING
      !billing_party TYPE BAPIPAYER
      !return TYPE BAPIRETURN
      !salesdocument TYPE BAPIVBELN-VBELN
      !ship_to_party TYPE BAPISHIPTO
      !sold_to_party TYPE BAPISOLDTO
    CHANGING
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !messagetable TYPE zif_zsd_types=>tt_bapiret2
      !order_ccard TYPE zif_zsd_types=>tt_bapiccard
      !order_ccard_ex TYPE zif_zsd_types=>tt_bapiccard_ex
      !order_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb
      !order_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins
      !order_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt
      !order_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg
      !order_cfgs_value TYPE zif_zsd_types=>tt_bapicuval
      !order_condition_ex TYPE zif_zsd_types=>tt_bapicond
      !order_incomplete TYPE zif_zsd_types=>tt_bapiincomp
      !order_items_in TYPE zif_zsd_types=>tt_bapiitemin
      !order_items_out TYPE zif_zsd_types=>tt_bapiitemex
      !order_partners TYPE zif_zsd_types=>tt_bapipartnr
      !order_schedule_ex TYPE zif_zsd_types=>tt_bapisdhedu
      !order_schedule_in TYPE zif_zsd_types=>tt_bapischdl
      !partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1
    RAISING zcx_zsd_error.

ENDINTERFACE.
