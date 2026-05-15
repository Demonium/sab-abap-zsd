*"* ZSD — Outbound Delivery (LIKP) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zsd_delivery PUBLIC.

  "! Wraps BAPI_OUTB_DELIVERY_GETLIST.
  "! No introspection JSON yet — stub signature.
  METHODS outb_delivery_getlist RAISING zcx_zsd_error.

  "! Wraps BAPI_OUTB_DELIVERY_CREATE_SLS.
  METHODS outb_delivery_create_sls
    IMPORTING
      !debug_flg TYPE BAPIDLVCONTROL-DEBUG_FLG OPTIONAL
      !due_date TYPE BAPIDLVCREATEHEADER-DUE_DATE OPTIONAL
      !no_dequeue TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !ship_point TYPE BAPIDLVCREATEHEADER-SHIP_POINT OPTIONAL
    EXPORTING
      !delivery TYPE BAPISHPDELIVNUMB-DELIV_NUMB
      !num_deliveries TYPE BAPIDLVCREATEHEADER-NUM_DELIVERIES
    CHANGING
      !created_items TYPE zif_zsd_types=>tt_bapidlvitemcreated
      !deliveries TYPE zif_zsd_types=>tt_bapishpdelivnumb
      !extension_in TYPE zif_zsd_types=>tt_bapiparex
      !extension_out TYPE zif_zsd_types=>tt_bapiparex
      !return TYPE zif_zsd_types=>tt_bapiret2
      !sales_order_items TYPE zif_zsd_types=>tt_bapidlvreftosalesorder
      !serial_numbers TYPE zif_zsd_types=>tt_bapidlvserialnumber
    RAISING zcx_zsd_error.

  "! Wraps BAPI_OUTB_DELIVERY_CREATE_STO.
  METHODS outb_delivery_create_sto
    IMPORTING
      !debug_flg TYPE BAPIDLVCONTROL-DEBUG_FLG OPTIONAL
      !due_date TYPE BAPIDLVCREATEHEADER-DUE_DATE OPTIONAL
      !no_dequeue TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !ship_point TYPE BAPIDLVCREATEHEADER-SHIP_POINT OPTIONAL
    EXPORTING
      !delivery TYPE BAPISHPDELIVNUMB-DELIV_NUMB
      !num_deliveries TYPE BAPIDLVCREATEHEADER-NUM_DELIVERIES
    CHANGING
      !created_items TYPE zif_zsd_types=>tt_bapidlvitemcreated
      !deliveries TYPE zif_zsd_types=>tt_bapishpdelivnumb
      !extension_in TYPE zif_zsd_types=>tt_bapiparex
      !extension_out TYPE zif_zsd_types=>tt_bapiparex
      !return TYPE zif_zsd_types=>tt_bapiret2
      !serial_numbers TYPE zif_zsd_types=>tt_bapidlvserialnumber
      !stock_trans_items TYPE zif_zsd_types=>tt_bapidlvreftosto
    RAISING zcx_zsd_error.

  "! Wraps BAPI_OUTB_DELIVERY_CHANGE.
  METHODS outb_delivery_change
    IMPORTING
      !delivery TYPE BAPIOBDLVHDRCHG-DELIV_NUMB
      !header_control TYPE BAPIOBDLVHDRCTRLCHG
      !header_control_spl TYPE /SPE/BAPIOBDLVHDRCTRLCHG OPTIONAL
      !header_data TYPE BAPIOBDLVHDRCHG
      !header_data_spl TYPE /SPE/BAPIOBDLVHDRCHG OPTIONAL
      !sender_system TYPE TBDLS-LOGSYS OPTIONAL
      !techn_control TYPE BAPIDLVCONTROL OPTIONAL
    CHANGING
      !collective_change_items TYPE zif_zsd_types=>tt_/spe/bapiobdlvcollchgir
      !extension1 TYPE zif_zsd_types=>tt_bapiextc
      !extension2 TYPE zif_zsd_types=>tt_bapiext
      !header_deadlines TYPE zif_zsd_types=>tt_bapidlvdeadln
      !header_partner TYPE zif_zsd_types=>tt_bapidlvpartnerchg
      !header_partner_addr TYPE zif_zsd_types=>tt_bapidlvpartnaddrchg
      !item_control TYPE zif_zsd_types=>tt_bapiobdlvitemctrlchg
      !item_data TYPE zif_zsd_types=>tt_bapiobdlvitemchg
      !item_data_docu_batch TYPE zif_zsd_types=>tt_/spe/docubatch_dlv_item_sty
      !item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitemchg
      !item_serial_no TYPE zif_zsd_types=>tt_bapidlvitmserno
      !new_item_data TYPE zif_zsd_types=>tt_bapiobdlvitem
      !new_item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitm
      !new_item_org TYPE zif_zsd_types=>tt_bapiobdlvitemorg
      !return TYPE zif_zsd_types=>tt_bapiret2
      !supplier_cons_data TYPE zif_zsd_types=>tt_bapiobdlvitemsupcon
      !tokenreference TYPE zif_zsd_types=>tt_bapitokenreference
    RAISING zcx_zsd_error.

  "! Wraps BAPI_OUTB_DELIVERY_CONFIRM_DEC.
  METHODS outb_delivery_confirm_dec
    IMPORTING
      !delivery TYPE BAPIOBDLVHDRCON-DELIV_NUMB
      !header_control TYPE BAPIOBDLVHDRCTRLCON
      !header_control_spl TYPE /SPE/BAPIOBDLVHDRCTRLCON OPTIONAL
      !header_data TYPE BAPIOBDLVHDRCON
      !header_data_spl TYPE /SPE/BAPIOBDLVHDRCONF OPTIONAL
      !techn_control TYPE BAPIDLVCONTROL OPTIONAL
    CHANGING
      !extension1 TYPE zif_zsd_types=>tt_bapiextc
      !extension2 TYPE zif_zsd_types=>tt_bapiext
      !handling_unit_header TYPE zif_zsd_types=>tt_bapidlvhdunhdr
      !handling_unit_header_cross TYPE zif_zsd_types=>tt_bapidlvhdunhdr
      !handling_unit_header_epc TYPE zif_zsd_types=>tt_/spe/bapi_hu_header_epc
      !handling_unit_identifiers TYPE zif_zsd_types=>tt_/spe/bapidlvhdunid
      !handling_unit_item TYPE zif_zsd_types=>tt_bapidlvhdunitm
      !handling_unit_items_epc TYPE zif_zsd_types=>tt_/spe/bapi_hu_items_epc
      !handling_unit_item_spl TYPE zif_zsd_types=>tt_/spe/bapidlvhdunitm
      !handling_unit_serno TYPE zif_zsd_types=>tt_bapidlvhdunserno
      !header_deadlines TYPE zif_zsd_types=>tt_bapidlvdeadln
      !header_partner TYPE zif_zsd_types=>tt_bapidlvpartnerchg
      !header_partner_addr TYPE zif_zsd_types=>tt_bapidlvpartnaddrchg
      !item_coding_block TYPE zif_zsd_types=>tt_bapidlvcoblitem
      !item_control TYPE zif_zsd_types=>tt_bapiobdlvitemctrlcon
      !item_data TYPE zif_zsd_types=>tt_bapiobdlvitemcon
      !item_data_docu_batch TYPE zif_zsd_types=>tt_/spe/docubatch_dlv_item_sty
      !item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitemconf
      !item_serial_no TYPE zif_zsd_types=>tt_bapidlvitmserno
      !new_item_data TYPE zif_zsd_types=>tt_bapiobdlvitem
      !new_item_data_sku TYPE zif_zsd_types=>tt_/spe/bapiobdlvitem_sku
      !new_item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitm
      !new_item_org TYPE zif_zsd_types=>tt_bapiobdlvitemorg
      !return TYPE zif_zsd_types=>tt_bapiret2
      !supplier_cons_data TYPE zif_zsd_types=>tt_bapiobdlvitemsupcon
      !text_header TYPE zif_zsd_types=>tt_bapidlvtxthdr
      !text_lines TYPE zif_zsd_types=>tt_bapidlvtxtitem
      !tokenreference TYPE zif_zsd_types=>tt_bapitokenreference
    RAISING zcx_zsd_error.

  "! Wraps BAPI_OUTB_DELIVERY_SPLIT_DEC.
  METHODS outb_delivery_split_dec
    IMPORTING
      !businessprocess TYPE BAPIOBDLVHDRDSP-BUSINESSPROCESS
      !delivery TYPE BAPIOBDLVHDRDSP-DELIVERY
      !deliveryitemsbelongto TYPE BAPIOBDLVHDRDSP-ITEMSBELONGTO
      !deliverynew TYPE BAPIOBDLVHDRDSP-DELIVERYNEW
      !techncontrol TYPE BAPIDLVCONTROL OPTIONAL
    CHANGING
      !extensionin TYPE zif_zsd_types=>tt_bapiparex
      !handling_unit_split_req TYPE zif_zsd_types=>tt_bapidlvhdunsplitreq
      !header_deadlines TYPE zif_zsd_types=>tt_bapidlvdeadln
      !itemdata TYPE zif_zsd_types=>tt_bapiobdlvitemdsp
      !item_deadlines TYPE zif_zsd_types=>tt_bapidlvitemdeadln
      !item_serial_no TYPE zif_zsd_types=>tt_bapidlvitmserno
      !return TYPE zif_zsd_types=>tt_bapiret2
    RAISING zcx_zsd_error.

ENDINTERFACE.
