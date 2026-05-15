*"* ZSD — Outbound Delivery (LIKP) adapter. Generated (phase 2).
*"* Optional zif_zsd_delivery_exit runs before/after each FM call.
CLASS zcl_zsd_delivery DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zsd_delivery.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zsd_delivery_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zsd_delivery_exit.
ENDCLASS.

CLASS zcl_zsd_delivery IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zsd_delivery~outb_delivery_getlist.
    " BAPI_OUTB_DELIVERY_GETLIST: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zsd_error( ).
  ENDMETHOD.

  METHOD zif_zsd_delivery~outb_delivery_create_sls.
    DATA l_debug_flg TYPE BAPIDLVCONTROL-DEBUG_FLG.
    DATA l_due_date TYPE BAPIDLVCREATEHEADER-DUE_DATE.
    DATA l_no_dequeue TYPE BAPIFLAG-BAPIFLAG.
    DATA l_ship_point TYPE BAPIDLVCREATEHEADER-SHIP_POINT.
    DATA l_delivery TYPE BAPISHPDELIVNUMB-DELIV_NUMB.
    DATA l_num_deliveries TYPE BAPIDLVCREATEHEADER-NUM_DELIVERIES.
    DATA l_created_items TYPE zif_zsd_types=>tt_bapidlvitemcreated.
    DATA l_deliveries TYPE zif_zsd_types=>tt_bapishpdelivnumb.
    DATA l_extension_in TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_extension_out TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    DATA l_sales_order_items TYPE zif_zsd_types=>tt_bapidlvreftosalesorder.
    DATA l_serial_numbers TYPE zif_zsd_types=>tt_bapidlvserialnumber.
    l_debug_flg = debug_flg.
    l_due_date = due_date.
    l_no_dequeue = no_dequeue.
    l_ship_point = ship_point.
    l_created_items = created_items.
    l_deliveries = deliveries.
    l_extension_in = extension_in.
    l_extension_out = extension_out.
    l_return = return.
    l_sales_order_items = sales_order_items.
    l_serial_numbers = serial_numbers.

    IF mo_exit IS BOUND.
      mo_exit->before_outb_delivery_create_sls( CHANGING
        debug_flg = l_debug_flg
        due_date = l_due_date
        no_dequeue = l_no_dequeue
        ship_point = l_ship_point
        delivery = l_delivery
        num_deliveries = l_num_deliveries
        created_items = l_created_items
        deliveries = l_deliveries
        extension_in = l_extension_in
        extension_out = l_extension_out
        return = l_return
        sales_order_items = l_sales_order_items
        serial_numbers = l_serial_numbers ).
    ENDIF.

    CALL FUNCTION 'BAPI_OUTB_DELIVERY_CREATE_SLS'
      EXPORTING
        DEBUG_FLG  = l_debug_flg
        DUE_DATE   = l_due_date
        NO_DEQUEUE = l_no_dequeue
        SHIP_POINT = l_ship_point
      IMPORTING
        DELIVERY       = l_delivery
        NUM_DELIVERIES = l_num_deliveries
      TABLES
        CREATED_ITEMS     = l_created_items
        DELIVERIES        = l_deliveries
        EXTENSION_IN      = l_extension_in
        EXTENSION_OUT     = l_extension_out
        RETURN            = l_return
        SALES_ORDER_ITEMS = l_sales_order_items
        SERIAL_NUMBERS    = l_serial_numbers.

    IF mo_exit IS BOUND.
      mo_exit->after_outb_delivery_create_sls( CHANGING
        debug_flg = l_debug_flg
        due_date = l_due_date
        no_dequeue = l_no_dequeue
        ship_point = l_ship_point
        delivery = l_delivery
        num_deliveries = l_num_deliveries
        created_items = l_created_items
        deliveries = l_deliveries
        extension_in = l_extension_in
        extension_out = l_extension_out
        return = l_return
        sales_order_items = l_sales_order_items
        serial_numbers = l_serial_numbers ).
    ENDIF.

    delivery = l_delivery.
    num_deliveries = l_num_deliveries.
    created_items = l_created_items.
    deliveries = l_deliveries.
    extension_in = l_extension_in.
    extension_out = l_extension_out.
    return = l_return.
    sales_order_items = l_sales_order_items.
    serial_numbers = l_serial_numbers.
  ENDMETHOD.

  METHOD zif_zsd_delivery~outb_delivery_create_sto.
    DATA l_debug_flg TYPE BAPIDLVCONTROL-DEBUG_FLG.
    DATA l_due_date TYPE BAPIDLVCREATEHEADER-DUE_DATE.
    DATA l_no_dequeue TYPE BAPIFLAG-BAPIFLAG.
    DATA l_ship_point TYPE BAPIDLVCREATEHEADER-SHIP_POINT.
    DATA l_delivery TYPE BAPISHPDELIVNUMB-DELIV_NUMB.
    DATA l_num_deliveries TYPE BAPIDLVCREATEHEADER-NUM_DELIVERIES.
    DATA l_created_items TYPE zif_zsd_types=>tt_bapidlvitemcreated.
    DATA l_deliveries TYPE zif_zsd_types=>tt_bapishpdelivnumb.
    DATA l_extension_in TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_extension_out TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    DATA l_serial_numbers TYPE zif_zsd_types=>tt_bapidlvserialnumber.
    DATA l_stock_trans_items TYPE zif_zsd_types=>tt_bapidlvreftosto.
    l_debug_flg = debug_flg.
    l_due_date = due_date.
    l_no_dequeue = no_dequeue.
    l_ship_point = ship_point.
    l_created_items = created_items.
    l_deliveries = deliveries.
    l_extension_in = extension_in.
    l_extension_out = extension_out.
    l_return = return.
    l_serial_numbers = serial_numbers.
    l_stock_trans_items = stock_trans_items.

    IF mo_exit IS BOUND.
      mo_exit->before_outb_delivery_create_sto( CHANGING
        debug_flg = l_debug_flg
        due_date = l_due_date
        no_dequeue = l_no_dequeue
        ship_point = l_ship_point
        delivery = l_delivery
        num_deliveries = l_num_deliveries
        created_items = l_created_items
        deliveries = l_deliveries
        extension_in = l_extension_in
        extension_out = l_extension_out
        return = l_return
        serial_numbers = l_serial_numbers
        stock_trans_items = l_stock_trans_items ).
    ENDIF.

    CALL FUNCTION 'BAPI_OUTB_DELIVERY_CREATE_STO'
      EXPORTING
        DEBUG_FLG  = l_debug_flg
        DUE_DATE   = l_due_date
        NO_DEQUEUE = l_no_dequeue
        SHIP_POINT = l_ship_point
      IMPORTING
        DELIVERY       = l_delivery
        NUM_DELIVERIES = l_num_deliveries
      TABLES
        CREATED_ITEMS     = l_created_items
        DELIVERIES        = l_deliveries
        EXTENSION_IN      = l_extension_in
        EXTENSION_OUT     = l_extension_out
        RETURN            = l_return
        SERIAL_NUMBERS    = l_serial_numbers
        STOCK_TRANS_ITEMS = l_stock_trans_items.

    IF mo_exit IS BOUND.
      mo_exit->after_outb_delivery_create_sto( CHANGING
        debug_flg = l_debug_flg
        due_date = l_due_date
        no_dequeue = l_no_dequeue
        ship_point = l_ship_point
        delivery = l_delivery
        num_deliveries = l_num_deliveries
        created_items = l_created_items
        deliveries = l_deliveries
        extension_in = l_extension_in
        extension_out = l_extension_out
        return = l_return
        serial_numbers = l_serial_numbers
        stock_trans_items = l_stock_trans_items ).
    ENDIF.

    delivery = l_delivery.
    num_deliveries = l_num_deliveries.
    created_items = l_created_items.
    deliveries = l_deliveries.
    extension_in = l_extension_in.
    extension_out = l_extension_out.
    return = l_return.
    serial_numbers = l_serial_numbers.
    stock_trans_items = l_stock_trans_items.
  ENDMETHOD.

  METHOD zif_zsd_delivery~outb_delivery_change.
    DATA l_delivery TYPE BAPIOBDLVHDRCHG-DELIV_NUMB.
    DATA l_header_control TYPE BAPIOBDLVHDRCTRLCHG.
    DATA l_header_control_spl TYPE /SPE/BAPIOBDLVHDRCTRLCHG.
    DATA l_header_data TYPE BAPIOBDLVHDRCHG.
    DATA l_header_data_spl TYPE /SPE/BAPIOBDLVHDRCHG.
    DATA l_sender_system TYPE TBDLS-LOGSYS.
    DATA l_techn_control TYPE BAPIDLVCONTROL.
    DATA l_collective_change_items TYPE zif_zsd_types=>tt_/spe/bapiobdlvcollchgir.
    DATA l_extension1 TYPE zif_zsd_types=>tt_bapiextc.
    DATA l_extension2 TYPE zif_zsd_types=>tt_bapiext.
    DATA l_header_deadlines TYPE zif_zsd_types=>tt_bapidlvdeadln.
    DATA l_header_partner TYPE zif_zsd_types=>tt_bapidlvpartnerchg.
    DATA l_header_partner_addr TYPE zif_zsd_types=>tt_bapidlvpartnaddrchg.
    DATA l_item_control TYPE zif_zsd_types=>tt_bapiobdlvitemctrlchg.
    DATA l_item_data TYPE zif_zsd_types=>tt_bapiobdlvitemchg.
    DATA l_item_data_docu_batch TYPE zif_zsd_types=>tt_/spe/docubatch_dlv_item_sty.
    DATA l_item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitemchg.
    DATA l_item_serial_no TYPE zif_zsd_types=>tt_bapidlvitmserno.
    DATA l_new_item_data TYPE zif_zsd_types=>tt_bapiobdlvitem.
    DATA l_new_item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitm.
    DATA l_new_item_org TYPE zif_zsd_types=>tt_bapiobdlvitemorg.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    DATA l_supplier_cons_data TYPE zif_zsd_types=>tt_bapiobdlvitemsupcon.
    DATA l_tokenreference TYPE zif_zsd_types=>tt_bapitokenreference.
    l_delivery = delivery.
    l_header_control = header_control.
    l_header_control_spl = header_control_spl.
    l_header_data = header_data.
    l_header_data_spl = header_data_spl.
    l_sender_system = sender_system.
    l_techn_control = techn_control.
    l_collective_change_items = collective_change_items.
    l_extension1 = extension1.
    l_extension2 = extension2.
    l_header_deadlines = header_deadlines.
    l_header_partner = header_partner.
    l_header_partner_addr = header_partner_addr.
    l_item_control = item_control.
    l_item_data = item_data.
    l_item_data_docu_batch = item_data_docu_batch.
    l_item_data_spl = item_data_spl.
    l_item_serial_no = item_serial_no.
    l_new_item_data = new_item_data.
    l_new_item_data_spl = new_item_data_spl.
    l_new_item_org = new_item_org.
    l_return = return.
    l_supplier_cons_data = supplier_cons_data.
    l_tokenreference = tokenreference.

    IF mo_exit IS BOUND.
      mo_exit->before_outb_delivery_change( CHANGING
        delivery = l_delivery
        header_control = l_header_control
        header_control_spl = l_header_control_spl
        header_data = l_header_data
        header_data_spl = l_header_data_spl
        sender_system = l_sender_system
        techn_control = l_techn_control
        collective_change_items = l_collective_change_items
        extension1 = l_extension1
        extension2 = l_extension2
        header_deadlines = l_header_deadlines
        header_partner = l_header_partner
        header_partner_addr = l_header_partner_addr
        item_control = l_item_control
        item_data = l_item_data
        item_data_docu_batch = l_item_data_docu_batch
        item_data_spl = l_item_data_spl
        item_serial_no = l_item_serial_no
        new_item_data = l_new_item_data
        new_item_data_spl = l_new_item_data_spl
        new_item_org = l_new_item_org
        return = l_return
        supplier_cons_data = l_supplier_cons_data
        tokenreference = l_tokenreference ).
    ENDIF.

    CALL FUNCTION 'BAPI_OUTB_DELIVERY_CHANGE'
      EXPORTING
        DELIVERY           = l_delivery
        HEADER_CONTROL     = l_header_control
        HEADER_CONTROL_SPL = l_header_control_spl
        HEADER_DATA        = l_header_data
        HEADER_DATA_SPL    = l_header_data_spl
        SENDER_SYSTEM      = l_sender_system
        TECHN_CONTROL      = l_techn_control
      TABLES
        COLLECTIVE_CHANGE_ITEMS = l_collective_change_items
        EXTENSION1              = l_extension1
        EXTENSION2              = l_extension2
        HEADER_DEADLINES        = l_header_deadlines
        HEADER_PARTNER          = l_header_partner
        HEADER_PARTNER_ADDR     = l_header_partner_addr
        ITEM_CONTROL            = l_item_control
        ITEM_DATA               = l_item_data
        ITEM_DATA_DOCU_BATCH    = l_item_data_docu_batch
        ITEM_DATA_SPL           = l_item_data_spl
        ITEM_SERIAL_NO          = l_item_serial_no
        NEW_ITEM_DATA           = l_new_item_data
        NEW_ITEM_DATA_SPL       = l_new_item_data_spl
        NEW_ITEM_ORG            = l_new_item_org
        RETURN                  = l_return
        SUPPLIER_CONS_DATA      = l_supplier_cons_data
        TOKENREFERENCE          = l_tokenreference.

    IF mo_exit IS BOUND.
      mo_exit->after_outb_delivery_change( CHANGING
        delivery = l_delivery
        header_control = l_header_control
        header_control_spl = l_header_control_spl
        header_data = l_header_data
        header_data_spl = l_header_data_spl
        sender_system = l_sender_system
        techn_control = l_techn_control
        collective_change_items = l_collective_change_items
        extension1 = l_extension1
        extension2 = l_extension2
        header_deadlines = l_header_deadlines
        header_partner = l_header_partner
        header_partner_addr = l_header_partner_addr
        item_control = l_item_control
        item_data = l_item_data
        item_data_docu_batch = l_item_data_docu_batch
        item_data_spl = l_item_data_spl
        item_serial_no = l_item_serial_no
        new_item_data = l_new_item_data
        new_item_data_spl = l_new_item_data_spl
        new_item_org = l_new_item_org
        return = l_return
        supplier_cons_data = l_supplier_cons_data
        tokenreference = l_tokenreference ).
    ENDIF.

    collective_change_items = l_collective_change_items.
    extension1 = l_extension1.
    extension2 = l_extension2.
    header_deadlines = l_header_deadlines.
    header_partner = l_header_partner.
    header_partner_addr = l_header_partner_addr.
    item_control = l_item_control.
    item_data = l_item_data.
    item_data_docu_batch = l_item_data_docu_batch.
    item_data_spl = l_item_data_spl.
    item_serial_no = l_item_serial_no.
    new_item_data = l_new_item_data.
    new_item_data_spl = l_new_item_data_spl.
    new_item_org = l_new_item_org.
    return = l_return.
    supplier_cons_data = l_supplier_cons_data.
    tokenreference = l_tokenreference.
  ENDMETHOD.

  METHOD zif_zsd_delivery~outb_delivery_confirm_dec.
    DATA l_delivery TYPE BAPIOBDLVHDRCON-DELIV_NUMB.
    DATA l_header_control TYPE BAPIOBDLVHDRCTRLCON.
    DATA l_header_control_spl TYPE /SPE/BAPIOBDLVHDRCTRLCON.
    DATA l_header_data TYPE BAPIOBDLVHDRCON.
    DATA l_header_data_spl TYPE /SPE/BAPIOBDLVHDRCONF.
    DATA l_techn_control TYPE BAPIDLVCONTROL.
    DATA l_extension1 TYPE zif_zsd_types=>tt_bapiextc.
    DATA l_extension2 TYPE zif_zsd_types=>tt_bapiext.
    DATA l_handling_unit_header TYPE zif_zsd_types=>tt_bapidlvhdunhdr.
    DATA l_handling_unit_header_cross TYPE zif_zsd_types=>tt_bapidlvhdunhdr.
    DATA l_handling_unit_header_epc TYPE zif_zsd_types=>tt_/spe/bapi_hu_header_epc.
    DATA l_handling_unit_identifiers TYPE zif_zsd_types=>tt_/spe/bapidlvhdunid.
    DATA l_handling_unit_item TYPE zif_zsd_types=>tt_bapidlvhdunitm.
    DATA l_handling_unit_items_epc TYPE zif_zsd_types=>tt_/spe/bapi_hu_items_epc.
    DATA l_handling_unit_item_spl TYPE zif_zsd_types=>tt_/spe/bapidlvhdunitm.
    DATA l_handling_unit_serno TYPE zif_zsd_types=>tt_bapidlvhdunserno.
    DATA l_header_deadlines TYPE zif_zsd_types=>tt_bapidlvdeadln.
    DATA l_header_partner TYPE zif_zsd_types=>tt_bapidlvpartnerchg.
    DATA l_header_partner_addr TYPE zif_zsd_types=>tt_bapidlvpartnaddrchg.
    DATA l_item_coding_block TYPE zif_zsd_types=>tt_bapidlvcoblitem.
    DATA l_item_control TYPE zif_zsd_types=>tt_bapiobdlvitemctrlcon.
    DATA l_item_data TYPE zif_zsd_types=>tt_bapiobdlvitemcon.
    DATA l_item_data_docu_batch TYPE zif_zsd_types=>tt_/spe/docubatch_dlv_item_sty.
    DATA l_item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitemconf.
    DATA l_item_serial_no TYPE zif_zsd_types=>tt_bapidlvitmserno.
    DATA l_new_item_data TYPE zif_zsd_types=>tt_bapiobdlvitem.
    DATA l_new_item_data_sku TYPE zif_zsd_types=>tt_/spe/bapiobdlvitem_sku.
    DATA l_new_item_data_spl TYPE zif_zsd_types=>tt_/spe/bapiobdlvitm.
    DATA l_new_item_org TYPE zif_zsd_types=>tt_bapiobdlvitemorg.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    DATA l_supplier_cons_data TYPE zif_zsd_types=>tt_bapiobdlvitemsupcon.
    DATA l_text_header TYPE zif_zsd_types=>tt_bapidlvtxthdr.
    DATA l_text_lines TYPE zif_zsd_types=>tt_bapidlvtxtitem.
    DATA l_tokenreference TYPE zif_zsd_types=>tt_bapitokenreference.
    l_delivery = delivery.
    l_header_control = header_control.
    l_header_control_spl = header_control_spl.
    l_header_data = header_data.
    l_header_data_spl = header_data_spl.
    l_techn_control = techn_control.
    l_extension1 = extension1.
    l_extension2 = extension2.
    l_handling_unit_header = handling_unit_header.
    l_handling_unit_header_cross = handling_unit_header_cross.
    l_handling_unit_header_epc = handling_unit_header_epc.
    l_handling_unit_identifiers = handling_unit_identifiers.
    l_handling_unit_item = handling_unit_item.
    l_handling_unit_items_epc = handling_unit_items_epc.
    l_handling_unit_item_spl = handling_unit_item_spl.
    l_handling_unit_serno = handling_unit_serno.
    l_header_deadlines = header_deadlines.
    l_header_partner = header_partner.
    l_header_partner_addr = header_partner_addr.
    l_item_coding_block = item_coding_block.
    l_item_control = item_control.
    l_item_data = item_data.
    l_item_data_docu_batch = item_data_docu_batch.
    l_item_data_spl = item_data_spl.
    l_item_serial_no = item_serial_no.
    l_new_item_data = new_item_data.
    l_new_item_data_sku = new_item_data_sku.
    l_new_item_data_spl = new_item_data_spl.
    l_new_item_org = new_item_org.
    l_return = return.
    l_supplier_cons_data = supplier_cons_data.
    l_text_header = text_header.
    l_text_lines = text_lines.
    l_tokenreference = tokenreference.

    IF mo_exit IS BOUND.
      mo_exit->before_outb_delivery_confirm_dec( CHANGING
        delivery = l_delivery
        header_control = l_header_control
        header_control_spl = l_header_control_spl
        header_data = l_header_data
        header_data_spl = l_header_data_spl
        techn_control = l_techn_control
        extension1 = l_extension1
        extension2 = l_extension2
        handling_unit_header = l_handling_unit_header
        handling_unit_header_cross = l_handling_unit_header_cross
        handling_unit_header_epc = l_handling_unit_header_epc
        handling_unit_identifiers = l_handling_unit_identifiers
        handling_unit_item = l_handling_unit_item
        handling_unit_items_epc = l_handling_unit_items_epc
        handling_unit_item_spl = l_handling_unit_item_spl
        handling_unit_serno = l_handling_unit_serno
        header_deadlines = l_header_deadlines
        header_partner = l_header_partner
        header_partner_addr = l_header_partner_addr
        item_coding_block = l_item_coding_block
        item_control = l_item_control
        item_data = l_item_data
        item_data_docu_batch = l_item_data_docu_batch
        item_data_spl = l_item_data_spl
        item_serial_no = l_item_serial_no
        new_item_data = l_new_item_data
        new_item_data_sku = l_new_item_data_sku
        new_item_data_spl = l_new_item_data_spl
        new_item_org = l_new_item_org
        return = l_return
        supplier_cons_data = l_supplier_cons_data
        text_header = l_text_header
        text_lines = l_text_lines
        tokenreference = l_tokenreference ).
    ENDIF.

    CALL FUNCTION 'BAPI_OUTB_DELIVERY_CONFIRM_DEC'
      EXPORTING
        DELIVERY           = l_delivery
        HEADER_CONTROL     = l_header_control
        HEADER_CONTROL_SPL = l_header_control_spl
        HEADER_DATA        = l_header_data
        HEADER_DATA_SPL    = l_header_data_spl
        TECHN_CONTROL      = l_techn_control
      TABLES
        EXTENSION1                 = l_extension1
        EXTENSION2                 = l_extension2
        HANDLING_UNIT_HEADER       = l_handling_unit_header
        HANDLING_UNIT_HEADER_CROSS = l_handling_unit_header_cross
        HANDLING_UNIT_HEADER_EPC   = l_handling_unit_header_epc
        HANDLING_UNIT_IDENTIFIERS  = l_handling_unit_identifiers
        HANDLING_UNIT_ITEM         = l_handling_unit_item
        HANDLING_UNIT_ITEMS_EPC    = l_handling_unit_items_epc
        HANDLING_UNIT_ITEM_SPL     = l_handling_unit_item_spl
        HANDLING_UNIT_SERNO        = l_handling_unit_serno
        HEADER_DEADLINES           = l_header_deadlines
        HEADER_PARTNER             = l_header_partner
        HEADER_PARTNER_ADDR        = l_header_partner_addr
        ITEM_CODING_BLOCK          = l_item_coding_block
        ITEM_CONTROL               = l_item_control
        ITEM_DATA                  = l_item_data
        ITEM_DATA_DOCU_BATCH       = l_item_data_docu_batch
        ITEM_DATA_SPL              = l_item_data_spl
        ITEM_SERIAL_NO             = l_item_serial_no
        NEW_ITEM_DATA              = l_new_item_data
        NEW_ITEM_DATA_SKU          = l_new_item_data_sku
        NEW_ITEM_DATA_SPL          = l_new_item_data_spl
        NEW_ITEM_ORG               = l_new_item_org
        RETURN                     = l_return
        SUPPLIER_CONS_DATA         = l_supplier_cons_data
        TEXT_HEADER                = l_text_header
        TEXT_LINES                 = l_text_lines
        TOKENREFERENCE             = l_tokenreference.

    IF mo_exit IS BOUND.
      mo_exit->after_outb_delivery_confirm_dec( CHANGING
        delivery = l_delivery
        header_control = l_header_control
        header_control_spl = l_header_control_spl
        header_data = l_header_data
        header_data_spl = l_header_data_spl
        techn_control = l_techn_control
        extension1 = l_extension1
        extension2 = l_extension2
        handling_unit_header = l_handling_unit_header
        handling_unit_header_cross = l_handling_unit_header_cross
        handling_unit_header_epc = l_handling_unit_header_epc
        handling_unit_identifiers = l_handling_unit_identifiers
        handling_unit_item = l_handling_unit_item
        handling_unit_items_epc = l_handling_unit_items_epc
        handling_unit_item_spl = l_handling_unit_item_spl
        handling_unit_serno = l_handling_unit_serno
        header_deadlines = l_header_deadlines
        header_partner = l_header_partner
        header_partner_addr = l_header_partner_addr
        item_coding_block = l_item_coding_block
        item_control = l_item_control
        item_data = l_item_data
        item_data_docu_batch = l_item_data_docu_batch
        item_data_spl = l_item_data_spl
        item_serial_no = l_item_serial_no
        new_item_data = l_new_item_data
        new_item_data_sku = l_new_item_data_sku
        new_item_data_spl = l_new_item_data_spl
        new_item_org = l_new_item_org
        return = l_return
        supplier_cons_data = l_supplier_cons_data
        text_header = l_text_header
        text_lines = l_text_lines
        tokenreference = l_tokenreference ).
    ENDIF.

    extension1 = l_extension1.
    extension2 = l_extension2.
    handling_unit_header = l_handling_unit_header.
    handling_unit_header_cross = l_handling_unit_header_cross.
    handling_unit_header_epc = l_handling_unit_header_epc.
    handling_unit_identifiers = l_handling_unit_identifiers.
    handling_unit_item = l_handling_unit_item.
    handling_unit_items_epc = l_handling_unit_items_epc.
    handling_unit_item_spl = l_handling_unit_item_spl.
    handling_unit_serno = l_handling_unit_serno.
    header_deadlines = l_header_deadlines.
    header_partner = l_header_partner.
    header_partner_addr = l_header_partner_addr.
    item_coding_block = l_item_coding_block.
    item_control = l_item_control.
    item_data = l_item_data.
    item_data_docu_batch = l_item_data_docu_batch.
    item_data_spl = l_item_data_spl.
    item_serial_no = l_item_serial_no.
    new_item_data = l_new_item_data.
    new_item_data_sku = l_new_item_data_sku.
    new_item_data_spl = l_new_item_data_spl.
    new_item_org = l_new_item_org.
    return = l_return.
    supplier_cons_data = l_supplier_cons_data.
    text_header = l_text_header.
    text_lines = l_text_lines.
    tokenreference = l_tokenreference.
  ENDMETHOD.

  METHOD zif_zsd_delivery~outb_delivery_split_dec.
    DATA l_businessprocess TYPE BAPIOBDLVHDRDSP-BUSINESSPROCESS.
    DATA l_delivery TYPE BAPIOBDLVHDRDSP-DELIVERY.
    DATA l_deliveryitemsbelongto TYPE BAPIOBDLVHDRDSP-ITEMSBELONGTO.
    DATA l_deliverynew TYPE BAPIOBDLVHDRDSP-DELIVERYNEW.
    DATA l_techncontrol TYPE BAPIDLVCONTROL.
    DATA l_extensionin TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_handling_unit_split_req TYPE zif_zsd_types=>tt_bapidlvhdunsplitreq.
    DATA l_header_deadlines TYPE zif_zsd_types=>tt_bapidlvdeadln.
    DATA l_itemdata TYPE zif_zsd_types=>tt_bapiobdlvitemdsp.
    DATA l_item_deadlines TYPE zif_zsd_types=>tt_bapidlvitemdeadln.
    DATA l_item_serial_no TYPE zif_zsd_types=>tt_bapidlvitmserno.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    l_businessprocess = businessprocess.
    l_delivery = delivery.
    l_deliveryitemsbelongto = deliveryitemsbelongto.
    l_deliverynew = deliverynew.
    l_techncontrol = techncontrol.
    l_extensionin = extensionin.
    l_handling_unit_split_req = handling_unit_split_req.
    l_header_deadlines = header_deadlines.
    l_itemdata = itemdata.
    l_item_deadlines = item_deadlines.
    l_item_serial_no = item_serial_no.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_outb_delivery_split_dec( CHANGING
        businessprocess = l_businessprocess
        delivery = l_delivery
        deliveryitemsbelongto = l_deliveryitemsbelongto
        deliverynew = l_deliverynew
        techncontrol = l_techncontrol
        extensionin = l_extensionin
        handling_unit_split_req = l_handling_unit_split_req
        header_deadlines = l_header_deadlines
        itemdata = l_itemdata
        item_deadlines = l_item_deadlines
        item_serial_no = l_item_serial_no
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_OUTB_DELIVERY_SPLIT_DEC'
      EXPORTING
        BUSINESSPROCESS       = l_businessprocess
        DELIVERY              = l_delivery
        DELIVERYITEMSBELONGTO = l_deliveryitemsbelongto
        DELIVERYNEW           = l_deliverynew
        TECHNCONTROL          = l_techncontrol
      TABLES
        EXTENSIONIN             = l_extensionin
        HANDLING_UNIT_SPLIT_REQ = l_handling_unit_split_req
        HEADER_DEADLINES        = l_header_deadlines
        ITEMDATA                = l_itemdata
        ITEM_DEADLINES          = l_item_deadlines
        ITEM_SERIAL_NO          = l_item_serial_no
        RETURN                  = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_outb_delivery_split_dec( CHANGING
        businessprocess = l_businessprocess
        delivery = l_delivery
        deliveryitemsbelongto = l_deliveryitemsbelongto
        deliverynew = l_deliverynew
        techncontrol = l_techncontrol
        extensionin = l_extensionin
        handling_unit_split_req = l_handling_unit_split_req
        header_deadlines = l_header_deadlines
        itemdata = l_itemdata
        item_deadlines = l_item_deadlines
        item_serial_no = l_item_serial_no
        return = l_return ).
    ENDIF.

    extensionin = l_extensionin.
    handling_unit_split_req = l_handling_unit_split_req.
    header_deadlines = l_header_deadlines.
    itemdata = l_itemdata.
    item_deadlines = l_item_deadlines.
    item_serial_no = l_item_serial_no.
    return = l_return.
  ENDMETHOD.

ENDCLASS.
