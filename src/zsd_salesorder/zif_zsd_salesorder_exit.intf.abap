*"* ZSD — Sales Order (BUS2032) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zsd_salesorder constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zsd_salesorder_exit PUBLIC.

  METHODS before_salesorder_getstatus
    CHANGING
      !salesdocument TYPE BAPIVBELN-VBELN
      !return TYPE BAPIRETURN
      !statusinfo TYPE zif_zsd_types=>tt_bapisdstat.
  METHODS after_salesorder_getstatus
    CHANGING
      !salesdocument TYPE BAPIVBELN-VBELN
      !return TYPE BAPIRETURN
      !statusinfo TYPE zif_zsd_types=>tt_bapisdstat.

  METHODS before_salesorder_getlist
    CHANGING
      !customer_number TYPE BAPI1007-CUSTOMER
      !document_date TYPE BAPIORDERS-DOC_DATE
      !document_date_to TYPE BAPIORDERS-DOC_DATE
      !material TYPE BAPIORDERS-MATERIAL
      !material_evg TYPE BAPIMGVMATNR
      !material_long TYPE BAPIORDERS-MATERIAL_LONG
      !purchase_order TYPE BAPIORDERS-PURCH_NO
      !purchase_order_number TYPE BAPIORDERS-PURCH_NO_C
      !sales_organization TYPE BAPIORDERS-SALES_ORG
      !transaction_group TYPE BAPIFLAG-BAPIFLAG
      !return TYPE BAPIRETURN
      !extensionex TYPE zif_zsd_types=>tt_bapiparex
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !sales_orders TYPE zif_zsd_types=>tt_bapiorders.
  METHODS after_salesorder_getlist
    CHANGING
      !customer_number TYPE BAPI1007-CUSTOMER
      !document_date TYPE BAPIORDERS-DOC_DATE
      !document_date_to TYPE BAPIORDERS-DOC_DATE
      !material TYPE BAPIORDERS-MATERIAL
      !material_evg TYPE BAPIMGVMATNR
      !material_long TYPE BAPIORDERS-MATERIAL_LONG
      !purchase_order TYPE BAPIORDERS-PURCH_NO
      !purchase_order_number TYPE BAPIORDERS-PURCH_NO_C
      !sales_organization TYPE BAPIORDERS-SALES_ORG
      !transaction_group TYPE BAPIFLAG-BAPIFLAG
      !return TYPE BAPIRETURN
      !extensionex TYPE zif_zsd_types=>tt_bapiparex
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !sales_orders TYPE zif_zsd_types=>tt_bapiorders.

  METHODS before_salesorder_rejectionreasons.
  METHODS after_salesorder_rejectionreasons.

  METHODS before_salesorder_createfromdat2
    CHANGING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG
      !binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE
      !convert TYPE BAPIFLAG-BAPIFLAG
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG
      !logic_switch TYPE BAPISDLS
      !order_header_in TYPE BAPISDHD1
      !order_header_inx TYPE BAPISDHD1X
      !salesdocumentin TYPE BAPIVBELN-VBELN
      !sender TYPE BAPI_SENDER
      !testrun TYPE BAPIFLAG-BAPIFLAG
      !salesdocument TYPE BAPIVBELN-VBELN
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
      !return TYPE zif_zsd_types=>tt_bapiret2.
  METHODS after_salesorder_createfromdat2
    CHANGING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG
      !binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE
      !convert TYPE BAPIFLAG-BAPIFLAG
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG
      !logic_switch TYPE BAPISDLS
      !order_header_in TYPE BAPISDHD1
      !order_header_inx TYPE BAPISDHD1X
      !salesdocumentin TYPE BAPIVBELN-VBELN
      !sender TYPE BAPI_SENDER
      !testrun TYPE BAPIFLAG-BAPIFLAG
      !salesdocument TYPE BAPIVBELN-VBELN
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
      !return TYPE zif_zsd_types=>tt_bapiret2.

  METHODS before_salesorder_change
    CHANGING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG
      !logic_switch TYPE BAPISDLS
      !no_status_buf_init TYPE BAPIFLAG-BAPIFLAG
      !order_header_in TYPE BAPISDH1
      !order_header_inx TYPE BAPISDH1X
      !salesdocument TYPE BAPIVBELN-VBELN
      !simulation TYPE BAPIFLAG-BAPIFLAG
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
      !schedule_linesx TYPE zif_zsd_types=>tt_bapischdlx.
  METHODS after_salesorder_change
    CHANGING
      !behave_when_error TYPE BAPIFLAG-BAPIFLAG
      !int_number_assignment TYPE BAPIFLAG-BAPIFLAG
      !logic_switch TYPE BAPISDLS
      !no_status_buf_init TYPE BAPIFLAG-BAPIFLAG
      !order_header_in TYPE BAPISDH1
      !order_header_inx TYPE BAPISDH1X
      !salesdocument TYPE BAPIVBELN-VBELN
      !simulation TYPE BAPIFLAG-BAPIFLAG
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
      !schedule_linesx TYPE zif_zsd_types=>tt_bapischdlx.

  METHODS before_salesorder_confirmdelvry
    CHANGING
      !salesdocument TYPE BAPIVBELN-VBELN
      !dlvitem TYPE zif_zsd_types=>tt_bapisddlvitem
      !dlvitemdata TYPE zif_zsd_types=>tt_bapisddlvitemdata
      !return TYPE zif_zsd_types=>tt_bapiret2
      !tokenreference TYPE zif_zsd_types=>tt_csl_tr_exs.
  METHODS after_salesorder_confirmdelvry
    CHANGING
      !salesdocument TYPE BAPIVBELN-VBELN
      !dlvitem TYPE zif_zsd_types=>tt_bapisddlvitem
      !dlvitemdata TYPE zif_zsd_types=>tt_bapisddlvitemdata
      !return TYPE zif_zsd_types=>tt_bapiret2
      !tokenreference TYPE zif_zsd_types=>tt_csl_tr_exs.

  METHODS before_salesorder_simulate
    CHANGING
      !convert_parvw_auart TYPE BAPIFLAG-BAPIFLAG
      !order_header_in TYPE BAPISDHEAD
      !billing_party TYPE BAPIPAYER
      !return TYPE BAPIRETURN
      !salesdocument TYPE BAPIVBELN-VBELN
      !ship_to_party TYPE BAPISHIPTO
      !sold_to_party TYPE BAPISOLDTO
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
      !partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1.
  METHODS after_salesorder_simulate
    CHANGING
      !convert_parvw_auart TYPE BAPIFLAG-BAPIFLAG
      !order_header_in TYPE BAPISDHEAD
      !billing_party TYPE BAPIPAYER
      !return TYPE BAPIRETURN
      !salesdocument TYPE BAPIVBELN-VBELN
      !ship_to_party TYPE BAPISHIPTO
      !sold_to_party TYPE BAPISOLDTO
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
      !partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1.

ENDINTERFACE.
