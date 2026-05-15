*"* ZSD — Sales Order (BUS2032) adapter. Generated (phase 2).
*"* Optional zif_zsd_salesorder_exit runs before/after each FM call.
CLASS zcl_zsd_salesorder DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zsd_salesorder.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zsd_salesorder_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zsd_salesorder_exit.
ENDCLASS.

CLASS zcl_zsd_salesorder IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zsd_salesorder~salesorder_getstatus.
    DATA l_salesdocument TYPE BAPIVBELN-VBELN.
    DATA l_return TYPE BAPIRETURN.
    DATA l_statusinfo TYPE zif_zsd_types=>tt_bapisdstat.
    l_salesdocument = salesdocument.
    l_statusinfo = statusinfo.

    IF mo_exit IS BOUND.
      mo_exit->before_salesorder_getstatus( CHANGING
        salesdocument = l_salesdocument
        return = l_return
        statusinfo = l_statusinfo ).
    ENDIF.

    CALL FUNCTION 'BAPI_SALESORDER_GETSTATUS'
      EXPORTING
        SALESDOCUMENT = l_salesdocument
      IMPORTING
        RETURN = l_return
      TABLES
        STATUSINFO = l_statusinfo.

    IF mo_exit IS BOUND.
      mo_exit->after_salesorder_getstatus( CHANGING
        salesdocument = l_salesdocument
        return = l_return
        statusinfo = l_statusinfo ).
    ENDIF.

    return = l_return.
    statusinfo = l_statusinfo.
  ENDMETHOD.

  METHOD zif_zsd_salesorder~salesorder_getlist.
    DATA l_customer_number TYPE BAPI1007-CUSTOMER.
    DATA l_document_date TYPE BAPIORDERS-DOC_DATE.
    DATA l_document_date_to TYPE BAPIORDERS-DOC_DATE.
    DATA l_material TYPE BAPIORDERS-MATERIAL.
    DATA l_material_evg TYPE BAPIMGVMATNR.
    DATA l_material_long TYPE BAPIORDERS-MATERIAL_LONG.
    DATA l_purchase_order TYPE BAPIORDERS-PURCH_NO.
    DATA l_purchase_order_number TYPE BAPIORDERS-PURCH_NO_C.
    DATA l_sales_organization TYPE BAPIORDERS-SALES_ORG.
    DATA l_transaction_group TYPE BAPIFLAG-BAPIFLAG.
    DATA l_return TYPE BAPIRETURN.
    DATA l_extensionex TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_extensionin TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_sales_orders TYPE zif_zsd_types=>tt_bapiorders.
    l_customer_number = customer_number.
    l_document_date = document_date.
    l_document_date_to = document_date_to.
    l_material = material.
    l_material_evg = material_evg.
    l_material_long = material_long.
    l_purchase_order = purchase_order.
    l_purchase_order_number = purchase_order_number.
    l_sales_organization = sales_organization.
    l_transaction_group = transaction_group.
    l_extensionex = extensionex.
    l_extensionin = extensionin.
    l_sales_orders = sales_orders.

    IF mo_exit IS BOUND.
      mo_exit->before_salesorder_getlist( CHANGING
        customer_number = l_customer_number
        document_date = l_document_date
        document_date_to = l_document_date_to
        material = l_material
        material_evg = l_material_evg
        material_long = l_material_long
        purchase_order = l_purchase_order
        purchase_order_number = l_purchase_order_number
        sales_organization = l_sales_organization
        transaction_group = l_transaction_group
        return = l_return
        extensionex = l_extensionex
        extensionin = l_extensionin
        sales_orders = l_sales_orders ).
    ENDIF.

    CALL FUNCTION 'BAPI_SALESORDER_GETLIST'
      EXPORTING
        CUSTOMER_NUMBER       = l_customer_number
        DOCUMENT_DATE         = l_document_date
        DOCUMENT_DATE_TO      = l_document_date_to
        MATERIAL              = l_material
        MATERIAL_EVG          = l_material_evg
        MATERIAL_LONG         = l_material_long
        PURCHASE_ORDER        = l_purchase_order
        PURCHASE_ORDER_NUMBER = l_purchase_order_number
        SALES_ORGANIZATION    = l_sales_organization
        TRANSACTION_GROUP     = l_transaction_group
      IMPORTING
        RETURN = l_return
      TABLES
        EXTENSIONEX  = l_extensionex
        EXTENSIONIN  = l_extensionin
        SALES_ORDERS = l_sales_orders.

    IF mo_exit IS BOUND.
      mo_exit->after_salesorder_getlist( CHANGING
        customer_number = l_customer_number
        document_date = l_document_date
        document_date_to = l_document_date_to
        material = l_material
        material_evg = l_material_evg
        material_long = l_material_long
        purchase_order = l_purchase_order
        purchase_order_number = l_purchase_order_number
        sales_organization = l_sales_organization
        transaction_group = l_transaction_group
        return = l_return
        extensionex = l_extensionex
        extensionin = l_extensionin
        sales_orders = l_sales_orders ).
    ENDIF.

    return = l_return.
    extensionex = l_extensionex.
    extensionin = l_extensionin.
    sales_orders = l_sales_orders.
  ENDMETHOD.

  METHOD zif_zsd_salesorder~salesorder_rejectionreasons.
    " BAPI_SALESORDER_REJECTIONREASONS: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zsd_error( ).
  ENDMETHOD.

  METHOD zif_zsd_salesorder~salesorder_createfromdat2.
    DATA l_behave_when_error TYPE BAPIFLAG-BAPIFLAG.
    DATA l_binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE.
    DATA l_convert TYPE BAPIFLAG-BAPIFLAG.
    DATA l_int_number_assignment TYPE BAPIFLAG-BAPIFLAG.
    DATA l_logic_switch TYPE BAPISDLS.
    DATA l_order_header_in TYPE BAPISDHD1.
    DATA l_order_header_inx TYPE BAPISDHD1X.
    DATA l_salesdocumentin TYPE BAPIVBELN-VBELN.
    DATA l_sender TYPE BAPI_SENDER.
    DATA l_testrun TYPE BAPIFLAG-BAPIFLAG.
    DATA l_salesdocument TYPE BAPIVBELN-VBELN.
    DATA l_extensionex TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_extensionin TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_order_ccard TYPE zif_zsd_types=>tt_bapiccard.
    DATA l_order_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb.
    DATA l_order_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins.
    DATA l_order_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt.
    DATA l_order_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg.
    DATA l_order_cfgs_refinst TYPE zif_zsd_types=>tt_bapicuref.
    DATA l_order_cfgs_value TYPE zif_zsd_types=>tt_bapicuval.
    DATA l_order_cfgs_vk TYPE zif_zsd_types=>tt_bapicuvk.
    DATA l_order_conditions_in TYPE zif_zsd_types=>tt_bapicond.
    DATA l_order_conditions_inx TYPE zif_zsd_types=>tt_bapicondx.
    DATA l_order_items_in TYPE zif_zsd_types=>tt_bapisditm.
    DATA l_order_items_inx TYPE zif_zsd_types=>tt_bapisditmx.
    DATA l_order_keys TYPE zif_zsd_types=>tt_bapisdkey.
    DATA l_order_partners TYPE zif_zsd_types=>tt_bapiparnr.
    DATA l_order_schedules_in TYPE zif_zsd_types=>tt_bapischdl.
    DATA l_order_schedules_inx TYPE zif_zsd_types=>tt_bapischdlx.
    DATA l_order_text TYPE zif_zsd_types=>tt_bapisdtext.
    DATA l_partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    l_behave_when_error = behave_when_error.
    l_binary_relationshiptype = binary_relationshiptype.
    l_convert = convert.
    l_int_number_assignment = int_number_assignment.
    l_logic_switch = logic_switch.
    l_order_header_in = order_header_in.
    l_order_header_inx = order_header_inx.
    l_salesdocumentin = salesdocumentin.
    l_sender = sender.
    l_testrun = testrun.
    l_extensionex = extensionex.
    l_extensionin = extensionin.
    l_order_ccard = order_ccard.
    l_order_cfgs_blob = order_cfgs_blob.
    l_order_cfgs_inst = order_cfgs_inst.
    l_order_cfgs_part_of = order_cfgs_part_of.
    l_order_cfgs_ref = order_cfgs_ref.
    l_order_cfgs_refinst = order_cfgs_refinst.
    l_order_cfgs_value = order_cfgs_value.
    l_order_cfgs_vk = order_cfgs_vk.
    l_order_conditions_in = order_conditions_in.
    l_order_conditions_inx = order_conditions_inx.
    l_order_items_in = order_items_in.
    l_order_items_inx = order_items_inx.
    l_order_keys = order_keys.
    l_order_partners = order_partners.
    l_order_schedules_in = order_schedules_in.
    l_order_schedules_inx = order_schedules_inx.
    l_order_text = order_text.
    l_partneraddresses = partneraddresses.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_salesorder_createfromdat2( CHANGING
        behave_when_error = l_behave_when_error
        binary_relationshiptype = l_binary_relationshiptype
        convert = l_convert
        int_number_assignment = l_int_number_assignment
        logic_switch = l_logic_switch
        order_header_in = l_order_header_in
        order_header_inx = l_order_header_inx
        salesdocumentin = l_salesdocumentin
        sender = l_sender
        testrun = l_testrun
        salesdocument = l_salesdocument
        extensionex = l_extensionex
        extensionin = l_extensionin
        order_ccard = l_order_ccard
        order_cfgs_blob = l_order_cfgs_blob
        order_cfgs_inst = l_order_cfgs_inst
        order_cfgs_part_of = l_order_cfgs_part_of
        order_cfgs_ref = l_order_cfgs_ref
        order_cfgs_refinst = l_order_cfgs_refinst
        order_cfgs_value = l_order_cfgs_value
        order_cfgs_vk = l_order_cfgs_vk
        order_conditions_in = l_order_conditions_in
        order_conditions_inx = l_order_conditions_inx
        order_items_in = l_order_items_in
        order_items_inx = l_order_items_inx
        order_keys = l_order_keys
        order_partners = l_order_partners
        order_schedules_in = l_order_schedules_in
        order_schedules_inx = l_order_schedules_inx
        order_text = l_order_text
        partneraddresses = l_partneraddresses
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_SALESORDER_CREATEFROMDAT2'
      EXPORTING
        BEHAVE_WHEN_ERROR       = l_behave_when_error
        BINARY_RELATIONSHIPTYPE = l_binary_relationshiptype
        CONVERT                 = l_convert
        INT_NUMBER_ASSIGNMENT   = l_int_number_assignment
        LOGIC_SWITCH            = l_logic_switch
        ORDER_HEADER_IN         = l_order_header_in
        ORDER_HEADER_INX        = l_order_header_inx
        SALESDOCUMENTIN         = l_salesdocumentin
        SENDER                  = l_sender
        TESTRUN                 = l_testrun
      IMPORTING
        SALESDOCUMENT = l_salesdocument
      TABLES
        EXTENSIONEX          = l_extensionex
        EXTENSIONIN          = l_extensionin
        ORDER_CCARD          = l_order_ccard
        ORDER_CFGS_BLOB      = l_order_cfgs_blob
        ORDER_CFGS_INST      = l_order_cfgs_inst
        ORDER_CFGS_PART_OF   = l_order_cfgs_part_of
        ORDER_CFGS_REF       = l_order_cfgs_ref
        ORDER_CFGS_REFINST   = l_order_cfgs_refinst
        ORDER_CFGS_VALUE     = l_order_cfgs_value
        ORDER_CFGS_VK        = l_order_cfgs_vk
        ORDER_CONDITIONS_IN  = l_order_conditions_in
        ORDER_CONDITIONS_INX = l_order_conditions_inx
        ORDER_ITEMS_IN       = l_order_items_in
        ORDER_ITEMS_INX      = l_order_items_inx
        ORDER_KEYS           = l_order_keys
        ORDER_PARTNERS       = l_order_partners
        ORDER_SCHEDULES_IN   = l_order_schedules_in
        ORDER_SCHEDULES_INX  = l_order_schedules_inx
        ORDER_TEXT           = l_order_text
        PARTNERADDRESSES     = l_partneraddresses
        RETURN               = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_salesorder_createfromdat2( CHANGING
        behave_when_error = l_behave_when_error
        binary_relationshiptype = l_binary_relationshiptype
        convert = l_convert
        int_number_assignment = l_int_number_assignment
        logic_switch = l_logic_switch
        order_header_in = l_order_header_in
        order_header_inx = l_order_header_inx
        salesdocumentin = l_salesdocumentin
        sender = l_sender
        testrun = l_testrun
        salesdocument = l_salesdocument
        extensionex = l_extensionex
        extensionin = l_extensionin
        order_ccard = l_order_ccard
        order_cfgs_blob = l_order_cfgs_blob
        order_cfgs_inst = l_order_cfgs_inst
        order_cfgs_part_of = l_order_cfgs_part_of
        order_cfgs_ref = l_order_cfgs_ref
        order_cfgs_refinst = l_order_cfgs_refinst
        order_cfgs_value = l_order_cfgs_value
        order_cfgs_vk = l_order_cfgs_vk
        order_conditions_in = l_order_conditions_in
        order_conditions_inx = l_order_conditions_inx
        order_items_in = l_order_items_in
        order_items_inx = l_order_items_inx
        order_keys = l_order_keys
        order_partners = l_order_partners
        order_schedules_in = l_order_schedules_in
        order_schedules_inx = l_order_schedules_inx
        order_text = l_order_text
        partneraddresses = l_partneraddresses
        return = l_return ).
    ENDIF.

    salesdocument = l_salesdocument.
    extensionex = l_extensionex.
    extensionin = l_extensionin.
    order_ccard = l_order_ccard.
    order_cfgs_blob = l_order_cfgs_blob.
    order_cfgs_inst = l_order_cfgs_inst.
    order_cfgs_part_of = l_order_cfgs_part_of.
    order_cfgs_ref = l_order_cfgs_ref.
    order_cfgs_refinst = l_order_cfgs_refinst.
    order_cfgs_value = l_order_cfgs_value.
    order_cfgs_vk = l_order_cfgs_vk.
    order_conditions_in = l_order_conditions_in.
    order_conditions_inx = l_order_conditions_inx.
    order_items_in = l_order_items_in.
    order_items_inx = l_order_items_inx.
    order_keys = l_order_keys.
    order_partners = l_order_partners.
    order_schedules_in = l_order_schedules_in.
    order_schedules_inx = l_order_schedules_inx.
    order_text = l_order_text.
    partneraddresses = l_partneraddresses.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zsd_salesorder~salesorder_change.
    DATA l_behave_when_error TYPE BAPIFLAG-BAPIFLAG.
    DATA l_int_number_assignment TYPE BAPIFLAG-BAPIFLAG.
    DATA l_logic_switch TYPE BAPISDLS.
    DATA l_no_status_buf_init TYPE BAPIFLAG-BAPIFLAG.
    DATA l_order_header_in TYPE BAPISDH1.
    DATA l_order_header_inx TYPE BAPISDH1X.
    DATA l_salesdocument TYPE BAPIVBELN-VBELN.
    DATA l_simulation TYPE BAPIFLAG-BAPIFLAG.
    DATA l_conditions_in TYPE zif_zsd_types=>tt_bapicond.
    DATA l_conditions_inx TYPE zif_zsd_types=>tt_bapicondx.
    DATA l_extensionex TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_extensionin TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_order_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb.
    DATA l_order_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins.
    DATA l_order_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt.
    DATA l_order_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg.
    DATA l_order_cfgs_refinst TYPE zif_zsd_types=>tt_bapicuref.
    DATA l_order_cfgs_value TYPE zif_zsd_types=>tt_bapicuval.
    DATA l_order_cfgs_vk TYPE zif_zsd_types=>tt_bapicuvk.
    DATA l_order_item_in TYPE zif_zsd_types=>tt_bapisditm.
    DATA l_order_item_inx TYPE zif_zsd_types=>tt_bapisditmx.
    DATA l_order_keys TYPE zif_zsd_types=>tt_bapisdkey.
    DATA l_order_text TYPE zif_zsd_types=>tt_bapisdtext.
    DATA l_partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1.
    DATA l_partnerchanges TYPE zif_zsd_types=>tt_bapiparnrc.
    DATA l_partners TYPE zif_zsd_types=>tt_bapiparnr.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    DATA l_schedule_lines TYPE zif_zsd_types=>tt_bapischdl.
    DATA l_schedule_linesx TYPE zif_zsd_types=>tt_bapischdlx.
    l_behave_when_error = behave_when_error.
    l_int_number_assignment = int_number_assignment.
    l_logic_switch = logic_switch.
    l_no_status_buf_init = no_status_buf_init.
    l_order_header_in = order_header_in.
    l_order_header_inx = order_header_inx.
    l_salesdocument = salesdocument.
    l_simulation = simulation.
    l_conditions_in = conditions_in.
    l_conditions_inx = conditions_inx.
    l_extensionex = extensionex.
    l_extensionin = extensionin.
    l_order_cfgs_blob = order_cfgs_blob.
    l_order_cfgs_inst = order_cfgs_inst.
    l_order_cfgs_part_of = order_cfgs_part_of.
    l_order_cfgs_ref = order_cfgs_ref.
    l_order_cfgs_refinst = order_cfgs_refinst.
    l_order_cfgs_value = order_cfgs_value.
    l_order_cfgs_vk = order_cfgs_vk.
    l_order_item_in = order_item_in.
    l_order_item_inx = order_item_inx.
    l_order_keys = order_keys.
    l_order_text = order_text.
    l_partneraddresses = partneraddresses.
    l_partnerchanges = partnerchanges.
    l_partners = partners.
    l_return = return.
    l_schedule_lines = schedule_lines.
    l_schedule_linesx = schedule_linesx.

    IF mo_exit IS BOUND.
      mo_exit->before_salesorder_change( CHANGING
        behave_when_error = l_behave_when_error
        int_number_assignment = l_int_number_assignment
        logic_switch = l_logic_switch
        no_status_buf_init = l_no_status_buf_init
        order_header_in = l_order_header_in
        order_header_inx = l_order_header_inx
        salesdocument = l_salesdocument
        simulation = l_simulation
        conditions_in = l_conditions_in
        conditions_inx = l_conditions_inx
        extensionex = l_extensionex
        extensionin = l_extensionin
        order_cfgs_blob = l_order_cfgs_blob
        order_cfgs_inst = l_order_cfgs_inst
        order_cfgs_part_of = l_order_cfgs_part_of
        order_cfgs_ref = l_order_cfgs_ref
        order_cfgs_refinst = l_order_cfgs_refinst
        order_cfgs_value = l_order_cfgs_value
        order_cfgs_vk = l_order_cfgs_vk
        order_item_in = l_order_item_in
        order_item_inx = l_order_item_inx
        order_keys = l_order_keys
        order_text = l_order_text
        partneraddresses = l_partneraddresses
        partnerchanges = l_partnerchanges
        partners = l_partners
        return = l_return
        schedule_lines = l_schedule_lines
        schedule_linesx = l_schedule_linesx ).
    ENDIF.

    CALL FUNCTION 'BAPI_SALESORDER_CHANGE'
      EXPORTING
        BEHAVE_WHEN_ERROR     = l_behave_when_error
        INT_NUMBER_ASSIGNMENT = l_int_number_assignment
        LOGIC_SWITCH          = l_logic_switch
        NO_STATUS_BUF_INIT    = l_no_status_buf_init
        ORDER_HEADER_IN       = l_order_header_in
        ORDER_HEADER_INX      = l_order_header_inx
        SALESDOCUMENT         = l_salesdocument
        SIMULATION            = l_simulation
      TABLES
        CONDITIONS_IN      = l_conditions_in
        CONDITIONS_INX     = l_conditions_inx
        EXTENSIONEX        = l_extensionex
        EXTENSIONIN        = l_extensionin
        ORDER_CFGS_BLOB    = l_order_cfgs_blob
        ORDER_CFGS_INST    = l_order_cfgs_inst
        ORDER_CFGS_PART_OF = l_order_cfgs_part_of
        ORDER_CFGS_REF     = l_order_cfgs_ref
        ORDER_CFGS_REFINST = l_order_cfgs_refinst
        ORDER_CFGS_VALUE   = l_order_cfgs_value
        ORDER_CFGS_VK      = l_order_cfgs_vk
        ORDER_ITEM_IN      = l_order_item_in
        ORDER_ITEM_INX     = l_order_item_inx
        ORDER_KEYS         = l_order_keys
        ORDER_TEXT         = l_order_text
        PARTNERADDRESSES   = l_partneraddresses
        PARTNERCHANGES     = l_partnerchanges
        PARTNERS           = l_partners
        RETURN             = l_return
        SCHEDULE_LINES     = l_schedule_lines
        SCHEDULE_LINESX    = l_schedule_linesx.

    IF mo_exit IS BOUND.
      mo_exit->after_salesorder_change( CHANGING
        behave_when_error = l_behave_when_error
        int_number_assignment = l_int_number_assignment
        logic_switch = l_logic_switch
        no_status_buf_init = l_no_status_buf_init
        order_header_in = l_order_header_in
        order_header_inx = l_order_header_inx
        salesdocument = l_salesdocument
        simulation = l_simulation
        conditions_in = l_conditions_in
        conditions_inx = l_conditions_inx
        extensionex = l_extensionex
        extensionin = l_extensionin
        order_cfgs_blob = l_order_cfgs_blob
        order_cfgs_inst = l_order_cfgs_inst
        order_cfgs_part_of = l_order_cfgs_part_of
        order_cfgs_ref = l_order_cfgs_ref
        order_cfgs_refinst = l_order_cfgs_refinst
        order_cfgs_value = l_order_cfgs_value
        order_cfgs_vk = l_order_cfgs_vk
        order_item_in = l_order_item_in
        order_item_inx = l_order_item_inx
        order_keys = l_order_keys
        order_text = l_order_text
        partneraddresses = l_partneraddresses
        partnerchanges = l_partnerchanges
        partners = l_partners
        return = l_return
        schedule_lines = l_schedule_lines
        schedule_linesx = l_schedule_linesx ).
    ENDIF.

    conditions_in = l_conditions_in.
    conditions_inx = l_conditions_inx.
    extensionex = l_extensionex.
    extensionin = l_extensionin.
    order_cfgs_blob = l_order_cfgs_blob.
    order_cfgs_inst = l_order_cfgs_inst.
    order_cfgs_part_of = l_order_cfgs_part_of.
    order_cfgs_ref = l_order_cfgs_ref.
    order_cfgs_refinst = l_order_cfgs_refinst.
    order_cfgs_value = l_order_cfgs_value.
    order_cfgs_vk = l_order_cfgs_vk.
    order_item_in = l_order_item_in.
    order_item_inx = l_order_item_inx.
    order_keys = l_order_keys.
    order_text = l_order_text.
    partneraddresses = l_partneraddresses.
    partnerchanges = l_partnerchanges.
    partners = l_partners.
    return = l_return.
    schedule_lines = l_schedule_lines.
    schedule_linesx = l_schedule_linesx.
  ENDMETHOD.

  METHOD zif_zsd_salesorder~salesorder_confirmdelvry.
    DATA l_salesdocument TYPE BAPIVBELN-VBELN.
    DATA l_dlvitem TYPE zif_zsd_types=>tt_bapisddlvitem.
    DATA l_dlvitemdata TYPE zif_zsd_types=>tt_bapisddlvitemdata.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    DATA l_tokenreference TYPE zif_zsd_types=>tt_csl_tr_exs.
    l_salesdocument = salesdocument.
    l_dlvitem = dlvitem.
    l_dlvitemdata = dlvitemdata.
    l_return = return.
    l_tokenreference = tokenreference.

    IF mo_exit IS BOUND.
      mo_exit->before_salesorder_confirmdelvry( CHANGING
        salesdocument = l_salesdocument
        dlvitem = l_dlvitem
        dlvitemdata = l_dlvitemdata
        return = l_return
        tokenreference = l_tokenreference ).
    ENDIF.

    CALL FUNCTION 'BAPI_SALESORDER_CONFIRMDELVRY'
      EXPORTING
        SALESDOCUMENT = l_salesdocument
      TABLES
        DLVITEM        = l_dlvitem
        DLVITEMDATA    = l_dlvitemdata
        RETURN         = l_return
        TOKENREFERENCE = l_tokenreference.

    IF mo_exit IS BOUND.
      mo_exit->after_salesorder_confirmdelvry( CHANGING
        salesdocument = l_salesdocument
        dlvitem = l_dlvitem
        dlvitemdata = l_dlvitemdata
        return = l_return
        tokenreference = l_tokenreference ).
    ENDIF.

    dlvitem = l_dlvitem.
    dlvitemdata = l_dlvitemdata.
    return = l_return.
    tokenreference = l_tokenreference.
  ENDMETHOD.

  METHOD zif_zsd_salesorder~salesorder_simulate.
    DATA l_convert_parvw_auart TYPE BAPIFLAG-BAPIFLAG.
    DATA l_order_header_in TYPE BAPISDHEAD.
    DATA l_billing_party TYPE BAPIPAYER.
    DATA l_return TYPE BAPIRETURN.
    DATA l_salesdocument TYPE BAPIVBELN-VBELN.
    DATA l_ship_to_party TYPE BAPISHIPTO.
    DATA l_sold_to_party TYPE BAPISOLDTO.
    DATA l_extensionin TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_messagetable TYPE zif_zsd_types=>tt_bapiret2.
    DATA l_order_ccard TYPE zif_zsd_types=>tt_bapiccard.
    DATA l_order_ccard_ex TYPE zif_zsd_types=>tt_bapiccard_ex.
    DATA l_order_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb.
    DATA l_order_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins.
    DATA l_order_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt.
    DATA l_order_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg.
    DATA l_order_cfgs_value TYPE zif_zsd_types=>tt_bapicuval.
    DATA l_order_condition_ex TYPE zif_zsd_types=>tt_bapicond.
    DATA l_order_incomplete TYPE zif_zsd_types=>tt_bapiincomp.
    DATA l_order_items_in TYPE zif_zsd_types=>tt_bapiitemin.
    DATA l_order_items_out TYPE zif_zsd_types=>tt_bapiitemex.
    DATA l_order_partners TYPE zif_zsd_types=>tt_bapipartnr.
    DATA l_order_schedule_ex TYPE zif_zsd_types=>tt_bapisdhedu.
    DATA l_order_schedule_in TYPE zif_zsd_types=>tt_bapischdl.
    DATA l_partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1.
    l_convert_parvw_auart = convert_parvw_auart.
    l_order_header_in = order_header_in.
    l_extensionin = extensionin.
    l_messagetable = messagetable.
    l_order_ccard = order_ccard.
    l_order_ccard_ex = order_ccard_ex.
    l_order_cfgs_blob = order_cfgs_blob.
    l_order_cfgs_inst = order_cfgs_inst.
    l_order_cfgs_part_of = order_cfgs_part_of.
    l_order_cfgs_ref = order_cfgs_ref.
    l_order_cfgs_value = order_cfgs_value.
    l_order_condition_ex = order_condition_ex.
    l_order_incomplete = order_incomplete.
    l_order_items_in = order_items_in.
    l_order_items_out = order_items_out.
    l_order_partners = order_partners.
    l_order_schedule_ex = order_schedule_ex.
    l_order_schedule_in = order_schedule_in.
    l_partneraddresses = partneraddresses.

    IF mo_exit IS BOUND.
      mo_exit->before_salesorder_simulate( CHANGING
        convert_parvw_auart = l_convert_parvw_auart
        order_header_in = l_order_header_in
        billing_party = l_billing_party
        return = l_return
        salesdocument = l_salesdocument
        ship_to_party = l_ship_to_party
        sold_to_party = l_sold_to_party
        extensionin = l_extensionin
        messagetable = l_messagetable
        order_ccard = l_order_ccard
        order_ccard_ex = l_order_ccard_ex
        order_cfgs_blob = l_order_cfgs_blob
        order_cfgs_inst = l_order_cfgs_inst
        order_cfgs_part_of = l_order_cfgs_part_of
        order_cfgs_ref = l_order_cfgs_ref
        order_cfgs_value = l_order_cfgs_value
        order_condition_ex = l_order_condition_ex
        order_incomplete = l_order_incomplete
        order_items_in = l_order_items_in
        order_items_out = l_order_items_out
        order_partners = l_order_partners
        order_schedule_ex = l_order_schedule_ex
        order_schedule_in = l_order_schedule_in
        partneraddresses = l_partneraddresses ).
    ENDIF.

    CALL FUNCTION 'BAPI_SALESORDER_SIMULATE'
      EXPORTING
        CONVERT_PARVW_AUART = l_convert_parvw_auart
        ORDER_HEADER_IN     = l_order_header_in
      IMPORTING
        BILLING_PARTY = l_billing_party
        RETURN        = l_return
        SALESDOCUMENT = l_salesdocument
        SHIP_TO_PARTY = l_ship_to_party
        SOLD_TO_PARTY = l_sold_to_party
      TABLES
        EXTENSIONIN        = l_extensionin
        MESSAGETABLE       = l_messagetable
        ORDER_CCARD        = l_order_ccard
        ORDER_CCARD_EX     = l_order_ccard_ex
        ORDER_CFGS_BLOB    = l_order_cfgs_blob
        ORDER_CFGS_INST    = l_order_cfgs_inst
        ORDER_CFGS_PART_OF = l_order_cfgs_part_of
        ORDER_CFGS_REF     = l_order_cfgs_ref
        ORDER_CFGS_VALUE   = l_order_cfgs_value
        ORDER_CONDITION_EX = l_order_condition_ex
        ORDER_INCOMPLETE   = l_order_incomplete
        ORDER_ITEMS_IN     = l_order_items_in
        ORDER_ITEMS_OUT    = l_order_items_out
        ORDER_PARTNERS     = l_order_partners
        ORDER_SCHEDULE_EX  = l_order_schedule_ex
        ORDER_SCHEDULE_IN  = l_order_schedule_in
        PARTNERADDRESSES   = l_partneraddresses.

    IF mo_exit IS BOUND.
      mo_exit->after_salesorder_simulate( CHANGING
        convert_parvw_auart = l_convert_parvw_auart
        order_header_in = l_order_header_in
        billing_party = l_billing_party
        return = l_return
        salesdocument = l_salesdocument
        ship_to_party = l_ship_to_party
        sold_to_party = l_sold_to_party
        extensionin = l_extensionin
        messagetable = l_messagetable
        order_ccard = l_order_ccard
        order_ccard_ex = l_order_ccard_ex
        order_cfgs_blob = l_order_cfgs_blob
        order_cfgs_inst = l_order_cfgs_inst
        order_cfgs_part_of = l_order_cfgs_part_of
        order_cfgs_ref = l_order_cfgs_ref
        order_cfgs_value = l_order_cfgs_value
        order_condition_ex = l_order_condition_ex
        order_incomplete = l_order_incomplete
        order_items_in = l_order_items_in
        order_items_out = l_order_items_out
        order_partners = l_order_partners
        order_schedule_ex = l_order_schedule_ex
        order_schedule_in = l_order_schedule_in
        partneraddresses = l_partneraddresses ).
    ENDIF.

    billing_party = l_billing_party.
    return = l_return.
    salesdocument = l_salesdocument.
    ship_to_party = l_ship_to_party.
    sold_to_party = l_sold_to_party.
    extensionin = l_extensionin.
    messagetable = l_messagetable.
    order_ccard = l_order_ccard.
    order_ccard_ex = l_order_ccard_ex.
    order_cfgs_blob = l_order_cfgs_blob.
    order_cfgs_inst = l_order_cfgs_inst.
    order_cfgs_part_of = l_order_cfgs_part_of.
    order_cfgs_ref = l_order_cfgs_ref.
    order_cfgs_value = l_order_cfgs_value.
    order_condition_ex = l_order_condition_ex.
    order_incomplete = l_order_incomplete.
    order_items_in = l_order_items_in.
    order_items_out = l_order_items_out.
    order_partners = l_order_partners.
    order_schedule_ex = l_order_schedule_ex.
    order_schedule_in = l_order_schedule_in.
    partneraddresses = l_partneraddresses.
  ENDMETHOD.

ENDCLASS.
