*"* ZSD — Quotation (BUS2030) adapter. Generated (phase 2).
*"* Optional zif_zsd_quotation_exit runs before/after each FM call.
CLASS zcl_zsd_quotation DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zsd_quotation.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zsd_quotation_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zsd_quotation_exit.
ENDCLASS.

CLASS zcl_zsd_quotation IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zsd_quotation~quotation_getdetailbos.
    DATA l_internaluse TYPE BAPIFLAG-BAPIFLAG.
    DATA l_salesdocument TYPE BAPIVBELN-VBELN.
    DATA l_quotationheader TYPE BAPISDHD.
    DATA l_extensionout TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_quotationaddress TYPE zif_zsd_types=>tt_bapisdcoad.
    DATA l_quotationbillingdates TYPE zif_zsd_types=>tt_bapisdbpld.
    DATA l_quotationbillingplans TYPE zif_zsd_types=>tt_bapisdbpl.
    DATA l_quotationbusiness TYPE zif_zsd_types=>tt_bapisdbusi.
    DATA l_quotationcfgscublbs TYPE zif_zsd_types=>tt_bapicublbm.
    DATA l_quotationcfgscucfgs TYPE zif_zsd_types=>tt_bapicucfgm.
    DATA l_quotationcfgscuins TYPE zif_zsd_types=>tt_bapicuinsm.
    DATA l_quotationcfgscuprts TYPE zif_zsd_types=>tt_bapicuprtm.
    DATA l_quotationcfgscurefs TYPE zif_zsd_types=>tt_bapicurefm.
    DATA l_quotationcfgscuvals TYPE zif_zsd_types=>tt_bapicuvalm.
    DATA l_quotationcfgscuvks TYPE zif_zsd_types=>tt_bapicuvkm.
    DATA l_quotationcondhead TYPE zif_zsd_types=>tt_bapicondhd.
    DATA l_quotationconditem TYPE zif_zsd_types=>tt_bapicondit.
    DATA l_quotationconditions TYPE zif_zsd_types=>tt_bapisdcond.
    DATA l_quotationcondqtyscale TYPE zif_zsd_types=>tt_bapicondqs.
    DATA l_quotationcondvalscale TYPE zif_zsd_types=>tt_bapicondvs.
    DATA l_quotationcontracts TYPE zif_zsd_types=>tt_bapisdcntr.
    DATA l_quotationcreditcards TYPE zif_zsd_types=>tt_bapiccardm.
    DATA l_quotationflows TYPE zif_zsd_types=>tt_bapisdflow.
    DATA l_quotationitems TYPE zif_zsd_types=>tt_bapisditbos.
    DATA l_quotationpartners TYPE zif_zsd_types=>tt_bapisdpart.
    DATA l_quotationschedulelines TYPE zif_zsd_types=>tt_bapisdhedu.
    DATA l_quotationservices TYPE zif_zsd_types=>tt_bapisdesllbos.
    DATA l_quotationservicescond TYPE zif_zsd_types=>tt_bapiboscd.
    DATA l_quotationservicescost TYPE zif_zsd_types=>tt_bapiboscost.
    DATA l_quotationservicestext TYPE zif_zsd_types=>tt_bapieslltx.
    DATA l_quotationstatusheaders TYPE zif_zsd_types=>tt_bapisdhdst.
    DATA l_quotationstatusitems TYPE zif_zsd_types=>tt_bapisditst.
    DATA l_quotationtextheaders TYPE zif_zsd_types=>tt_bapisdtehd.
    DATA l_quotationtextlines TYPE zif_zsd_types=>tt_bapitextli.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    l_internaluse = internaluse.
    l_salesdocument = salesdocument.
    l_extensionout = extensionout.
    l_quotationaddress = quotationaddress.
    l_quotationbillingdates = quotationbillingdates.
    l_quotationbillingplans = quotationbillingplans.
    l_quotationbusiness = quotationbusiness.
    l_quotationcfgscublbs = quotationcfgscublbs.
    l_quotationcfgscucfgs = quotationcfgscucfgs.
    l_quotationcfgscuins = quotationcfgscuins.
    l_quotationcfgscuprts = quotationcfgscuprts.
    l_quotationcfgscurefs = quotationcfgscurefs.
    l_quotationcfgscuvals = quotationcfgscuvals.
    l_quotationcfgscuvks = quotationcfgscuvks.
    l_quotationcondhead = quotationcondhead.
    l_quotationconditem = quotationconditem.
    l_quotationconditions = quotationconditions.
    l_quotationcondqtyscale = quotationcondqtyscale.
    l_quotationcondvalscale = quotationcondvalscale.
    l_quotationcontracts = quotationcontracts.
    l_quotationcreditcards = quotationcreditcards.
    l_quotationflows = quotationflows.
    l_quotationitems = quotationitems.
    l_quotationpartners = quotationpartners.
    l_quotationschedulelines = quotationschedulelines.
    l_quotationservices = quotationservices.
    l_quotationservicescond = quotationservicescond.
    l_quotationservicescost = quotationservicescost.
    l_quotationservicestext = quotationservicestext.
    l_quotationstatusheaders = quotationstatusheaders.
    l_quotationstatusitems = quotationstatusitems.
    l_quotationtextheaders = quotationtextheaders.
    l_quotationtextlines = quotationtextlines.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_quotation_getdetailbos( CHANGING
        internaluse = l_internaluse
        salesdocument = l_salesdocument
        quotationheader = l_quotationheader
        extensionout = l_extensionout
        quotationaddress = l_quotationaddress
        quotationbillingdates = l_quotationbillingdates
        quotationbillingplans = l_quotationbillingplans
        quotationbusiness = l_quotationbusiness
        quotationcfgscublbs = l_quotationcfgscublbs
        quotationcfgscucfgs = l_quotationcfgscucfgs
        quotationcfgscuins = l_quotationcfgscuins
        quotationcfgscuprts = l_quotationcfgscuprts
        quotationcfgscurefs = l_quotationcfgscurefs
        quotationcfgscuvals = l_quotationcfgscuvals
        quotationcfgscuvks = l_quotationcfgscuvks
        quotationcondhead = l_quotationcondhead
        quotationconditem = l_quotationconditem
        quotationconditions = l_quotationconditions
        quotationcondqtyscale = l_quotationcondqtyscale
        quotationcondvalscale = l_quotationcondvalscale
        quotationcontracts = l_quotationcontracts
        quotationcreditcards = l_quotationcreditcards
        quotationflows = l_quotationflows
        quotationitems = l_quotationitems
        quotationpartners = l_quotationpartners
        quotationschedulelines = l_quotationschedulelines
        quotationservices = l_quotationservices
        quotationservicescond = l_quotationservicescond
        quotationservicescost = l_quotationservicescost
        quotationservicestext = l_quotationservicestext
        quotationstatusheaders = l_quotationstatusheaders
        quotationstatusitems = l_quotationstatusitems
        quotationtextheaders = l_quotationtextheaders
        quotationtextlines = l_quotationtextlines
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_QUOTATION_GETDETAILBOS'
      EXPORTING
        INTERNALUSE   = l_internaluse
        SALESDOCUMENT = l_salesdocument
      IMPORTING
        QUOTATIONHEADER = l_quotationheader
      TABLES
        EXTENSIONOUT           = l_extensionout
        QUOTATIONADDRESS       = l_quotationaddress
        QUOTATIONBILLINGDATES  = l_quotationbillingdates
        QUOTATIONBILLINGPLANS  = l_quotationbillingplans
        QUOTATIONBUSINESS      = l_quotationbusiness
        QUOTATIONCFGSCUBLBS    = l_quotationcfgscublbs
        QUOTATIONCFGSCUCFGS    = l_quotationcfgscucfgs
        QUOTATIONCFGSCUINS     = l_quotationcfgscuins
        QUOTATIONCFGSCUPRTS    = l_quotationcfgscuprts
        QUOTATIONCFGSCUREFS    = l_quotationcfgscurefs
        QUOTATIONCFGSCUVALS    = l_quotationcfgscuvals
        QUOTATIONCFGSCUVKS     = l_quotationcfgscuvks
        QUOTATIONCONDHEAD      = l_quotationcondhead
        QUOTATIONCONDITEM      = l_quotationconditem
        QUOTATIONCONDITIONS    = l_quotationconditions
        QUOTATIONCONDQTYSCALE  = l_quotationcondqtyscale
        QUOTATIONCONDVALSCALE  = l_quotationcondvalscale
        QUOTATIONCONTRACTS     = l_quotationcontracts
        QUOTATIONCREDITCARDS   = l_quotationcreditcards
        QUOTATIONFLOWS         = l_quotationflows
        QUOTATIONITEMS         = l_quotationitems
        QUOTATIONPARTNERS      = l_quotationpartners
        QUOTATIONSCHEDULELINES = l_quotationschedulelines
        QUOTATIONSERVICES      = l_quotationservices
        QUOTATIONSERVICESCOND  = l_quotationservicescond
        QUOTATIONSERVICESCOST  = l_quotationservicescost
        QUOTATIONSERVICESTEXT  = l_quotationservicestext
        QUOTATIONSTATUSHEADERS = l_quotationstatusheaders
        QUOTATIONSTATUSITEMS   = l_quotationstatusitems
        QUOTATIONTEXTHEADERS   = l_quotationtextheaders
        QUOTATIONTEXTLINES     = l_quotationtextlines
        RETURN                 = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_quotation_getdetailbos( CHANGING
        internaluse = l_internaluse
        salesdocument = l_salesdocument
        quotationheader = l_quotationheader
        extensionout = l_extensionout
        quotationaddress = l_quotationaddress
        quotationbillingdates = l_quotationbillingdates
        quotationbillingplans = l_quotationbillingplans
        quotationbusiness = l_quotationbusiness
        quotationcfgscublbs = l_quotationcfgscublbs
        quotationcfgscucfgs = l_quotationcfgscucfgs
        quotationcfgscuins = l_quotationcfgscuins
        quotationcfgscuprts = l_quotationcfgscuprts
        quotationcfgscurefs = l_quotationcfgscurefs
        quotationcfgscuvals = l_quotationcfgscuvals
        quotationcfgscuvks = l_quotationcfgscuvks
        quotationcondhead = l_quotationcondhead
        quotationconditem = l_quotationconditem
        quotationconditions = l_quotationconditions
        quotationcondqtyscale = l_quotationcondqtyscale
        quotationcondvalscale = l_quotationcondvalscale
        quotationcontracts = l_quotationcontracts
        quotationcreditcards = l_quotationcreditcards
        quotationflows = l_quotationflows
        quotationitems = l_quotationitems
        quotationpartners = l_quotationpartners
        quotationschedulelines = l_quotationschedulelines
        quotationservices = l_quotationservices
        quotationservicescond = l_quotationservicescond
        quotationservicescost = l_quotationservicescost
        quotationservicestext = l_quotationservicestext
        quotationstatusheaders = l_quotationstatusheaders
        quotationstatusitems = l_quotationstatusitems
        quotationtextheaders = l_quotationtextheaders
        quotationtextlines = l_quotationtextlines
        return = l_return ).
    ENDIF.

    quotationheader = l_quotationheader.
    extensionout = l_extensionout.
    quotationaddress = l_quotationaddress.
    quotationbillingdates = l_quotationbillingdates.
    quotationbillingplans = l_quotationbillingplans.
    quotationbusiness = l_quotationbusiness.
    quotationcfgscublbs = l_quotationcfgscublbs.
    quotationcfgscucfgs = l_quotationcfgscucfgs.
    quotationcfgscuins = l_quotationcfgscuins.
    quotationcfgscuprts = l_quotationcfgscuprts.
    quotationcfgscurefs = l_quotationcfgscurefs.
    quotationcfgscuvals = l_quotationcfgscuvals.
    quotationcfgscuvks = l_quotationcfgscuvks.
    quotationcondhead = l_quotationcondhead.
    quotationconditem = l_quotationconditem.
    quotationconditions = l_quotationconditions.
    quotationcondqtyscale = l_quotationcondqtyscale.
    quotationcondvalscale = l_quotationcondvalscale.
    quotationcontracts = l_quotationcontracts.
    quotationcreditcards = l_quotationcreditcards.
    quotationflows = l_quotationflows.
    quotationitems = l_quotationitems.
    quotationpartners = l_quotationpartners.
    quotationschedulelines = l_quotationschedulelines.
    quotationservices = l_quotationservices.
    quotationservicescond = l_quotationservicescond.
    quotationservicescost = l_quotationservicescost.
    quotationservicestext = l_quotationservicestext.
    quotationstatusheaders = l_quotationstatusheaders.
    quotationstatusitems = l_quotationstatusitems.
    quotationtextheaders = l_quotationtextheaders.
    quotationtextlines = l_quotationtextlines.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zsd_quotation~quotation_getlist.
    " BAPI_QUOTATION_GETLIST: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zsd_error( ).
  ENDMETHOD.

  METHOD zif_zsd_quotation~quotation_createfromdata2.
    DATA l_behave_when_error TYPE BAPIFLAG-BAPIFLAG.
    DATA l_binary_relationshiptype TYPE BAPIRELTYPE-RELTYPE.
    DATA l_convert TYPE BAPIFLAG-BAPIFLAG.
    DATA l_int_number_assignment TYPE BAPIFLAG-BAPIFLAG.
    DATA l_logic_switch TYPE BAPISDLS.
    DATA l_quotation_header_in TYPE BAPISDHD1.
    DATA l_quotation_header_inx TYPE BAPISDHD1X.
    DATA l_salesdocumentin TYPE BAPIVBELN-VBELN.
    DATA l_sender TYPE BAPI_SENDER.
    DATA l_testrun TYPE BAPIFLAG-BAPIFLAG.
    DATA l_salesdocument TYPE BAPIVBELN-VBELN.
    DATA l_extensionex TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_extensionin TYPE zif_zsd_types=>tt_bapiparex.
    DATA l_partneraddresses TYPE zif_zsd_types=>tt_bapiaddr1.
    DATA l_quotation_cfgs_blob TYPE zif_zsd_types=>tt_bapicublb.
    DATA l_quotation_cfgs_inst TYPE zif_zsd_types=>tt_bapicuins.
    DATA l_quotation_cfgs_part_of TYPE zif_zsd_types=>tt_bapicuprt.
    DATA l_quotation_cfgs_ref TYPE zif_zsd_types=>tt_bapicucfg.
    DATA l_quotation_cfgs_refinst TYPE zif_zsd_types=>tt_bapicuref.
    DATA l_quotation_cfgs_value TYPE zif_zsd_types=>tt_bapicuval.
    DATA l_quotation_cfgs_vk TYPE zif_zsd_types=>tt_bapicuvk.
    DATA l_quotation_conditions_in TYPE zif_zsd_types=>tt_bapicond.
    DATA l_quotation_conditions_inx TYPE zif_zsd_types=>tt_bapicondx.
    DATA l_quotation_items_in TYPE zif_zsd_types=>tt_bapisditm.
    DATA l_quotation_items_inx TYPE zif_zsd_types=>tt_bapisditmx.
    DATA l_quotation_keys TYPE zif_zsd_types=>tt_bapisdkey.
    DATA l_quotation_partners TYPE zif_zsd_types=>tt_bapiparnr.
    DATA l_quotation_schedules_in TYPE zif_zsd_types=>tt_bapischdl.
    DATA l_quotation_schedules_inx TYPE zif_zsd_types=>tt_bapischdlx.
    DATA l_quotation_text TYPE zif_zsd_types=>tt_bapisdtext.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret2.
    l_behave_when_error = behave_when_error.
    l_binary_relationshiptype = binary_relationshiptype.
    l_convert = convert.
    l_int_number_assignment = int_number_assignment.
    l_logic_switch = logic_switch.
    l_quotation_header_in = quotation_header_in.
    l_quotation_header_inx = quotation_header_inx.
    l_salesdocumentin = salesdocumentin.
    l_sender = sender.
    l_testrun = testrun.
    l_extensionex = extensionex.
    l_extensionin = extensionin.
    l_partneraddresses = partneraddresses.
    l_quotation_cfgs_blob = quotation_cfgs_blob.
    l_quotation_cfgs_inst = quotation_cfgs_inst.
    l_quotation_cfgs_part_of = quotation_cfgs_part_of.
    l_quotation_cfgs_ref = quotation_cfgs_ref.
    l_quotation_cfgs_refinst = quotation_cfgs_refinst.
    l_quotation_cfgs_value = quotation_cfgs_value.
    l_quotation_cfgs_vk = quotation_cfgs_vk.
    l_quotation_conditions_in = quotation_conditions_in.
    l_quotation_conditions_inx = quotation_conditions_inx.
    l_quotation_items_in = quotation_items_in.
    l_quotation_items_inx = quotation_items_inx.
    l_quotation_keys = quotation_keys.
    l_quotation_partners = quotation_partners.
    l_quotation_schedules_in = quotation_schedules_in.
    l_quotation_schedules_inx = quotation_schedules_inx.
    l_quotation_text = quotation_text.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_quotation_createfromdata2( CHANGING
        behave_when_error = l_behave_when_error
        binary_relationshiptype = l_binary_relationshiptype
        convert = l_convert
        int_number_assignment = l_int_number_assignment
        logic_switch = l_logic_switch
        quotation_header_in = l_quotation_header_in
        quotation_header_inx = l_quotation_header_inx
        salesdocumentin = l_salesdocumentin
        sender = l_sender
        testrun = l_testrun
        salesdocument = l_salesdocument
        extensionex = l_extensionex
        extensionin = l_extensionin
        partneraddresses = l_partneraddresses
        quotation_cfgs_blob = l_quotation_cfgs_blob
        quotation_cfgs_inst = l_quotation_cfgs_inst
        quotation_cfgs_part_of = l_quotation_cfgs_part_of
        quotation_cfgs_ref = l_quotation_cfgs_ref
        quotation_cfgs_refinst = l_quotation_cfgs_refinst
        quotation_cfgs_value = l_quotation_cfgs_value
        quotation_cfgs_vk = l_quotation_cfgs_vk
        quotation_conditions_in = l_quotation_conditions_in
        quotation_conditions_inx = l_quotation_conditions_inx
        quotation_items_in = l_quotation_items_in
        quotation_items_inx = l_quotation_items_inx
        quotation_keys = l_quotation_keys
        quotation_partners = l_quotation_partners
        quotation_schedules_in = l_quotation_schedules_in
        quotation_schedules_inx = l_quotation_schedules_inx
        quotation_text = l_quotation_text
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_QUOTATION_CREATEFROMDATA2'
      EXPORTING
        BEHAVE_WHEN_ERROR       = l_behave_when_error
        BINARY_RELATIONSHIPTYPE = l_binary_relationshiptype
        CONVERT                 = l_convert
        INT_NUMBER_ASSIGNMENT   = l_int_number_assignment
        LOGIC_SWITCH            = l_logic_switch
        QUOTATION_HEADER_IN     = l_quotation_header_in
        QUOTATION_HEADER_INX    = l_quotation_header_inx
        SALESDOCUMENTIN         = l_salesdocumentin
        SENDER                  = l_sender
        TESTRUN                 = l_testrun
      IMPORTING
        SALESDOCUMENT = l_salesdocument
      TABLES
        EXTENSIONEX              = l_extensionex
        EXTENSIONIN              = l_extensionin
        PARTNERADDRESSES         = l_partneraddresses
        QUOTATION_CFGS_BLOB      = l_quotation_cfgs_blob
        QUOTATION_CFGS_INST      = l_quotation_cfgs_inst
        QUOTATION_CFGS_PART_OF   = l_quotation_cfgs_part_of
        QUOTATION_CFGS_REF       = l_quotation_cfgs_ref
        QUOTATION_CFGS_REFINST   = l_quotation_cfgs_refinst
        QUOTATION_CFGS_VALUE     = l_quotation_cfgs_value
        QUOTATION_CFGS_VK        = l_quotation_cfgs_vk
        QUOTATION_CONDITIONS_IN  = l_quotation_conditions_in
        QUOTATION_CONDITIONS_INX = l_quotation_conditions_inx
        QUOTATION_ITEMS_IN       = l_quotation_items_in
        QUOTATION_ITEMS_INX      = l_quotation_items_inx
        QUOTATION_KEYS           = l_quotation_keys
        QUOTATION_PARTNERS       = l_quotation_partners
        QUOTATION_SCHEDULES_IN   = l_quotation_schedules_in
        QUOTATION_SCHEDULES_INX  = l_quotation_schedules_inx
        QUOTATION_TEXT           = l_quotation_text
        RETURN                   = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_quotation_createfromdata2( CHANGING
        behave_when_error = l_behave_when_error
        binary_relationshiptype = l_binary_relationshiptype
        convert = l_convert
        int_number_assignment = l_int_number_assignment
        logic_switch = l_logic_switch
        quotation_header_in = l_quotation_header_in
        quotation_header_inx = l_quotation_header_inx
        salesdocumentin = l_salesdocumentin
        sender = l_sender
        testrun = l_testrun
        salesdocument = l_salesdocument
        extensionex = l_extensionex
        extensionin = l_extensionin
        partneraddresses = l_partneraddresses
        quotation_cfgs_blob = l_quotation_cfgs_blob
        quotation_cfgs_inst = l_quotation_cfgs_inst
        quotation_cfgs_part_of = l_quotation_cfgs_part_of
        quotation_cfgs_ref = l_quotation_cfgs_ref
        quotation_cfgs_refinst = l_quotation_cfgs_refinst
        quotation_cfgs_value = l_quotation_cfgs_value
        quotation_cfgs_vk = l_quotation_cfgs_vk
        quotation_conditions_in = l_quotation_conditions_in
        quotation_conditions_inx = l_quotation_conditions_inx
        quotation_items_in = l_quotation_items_in
        quotation_items_inx = l_quotation_items_inx
        quotation_keys = l_quotation_keys
        quotation_partners = l_quotation_partners
        quotation_schedules_in = l_quotation_schedules_in
        quotation_schedules_inx = l_quotation_schedules_inx
        quotation_text = l_quotation_text
        return = l_return ).
    ENDIF.

    salesdocument = l_salesdocument.
    extensionex = l_extensionex.
    extensionin = l_extensionin.
    partneraddresses = l_partneraddresses.
    quotation_cfgs_blob = l_quotation_cfgs_blob.
    quotation_cfgs_inst = l_quotation_cfgs_inst.
    quotation_cfgs_part_of = l_quotation_cfgs_part_of.
    quotation_cfgs_ref = l_quotation_cfgs_ref.
    quotation_cfgs_refinst = l_quotation_cfgs_refinst.
    quotation_cfgs_value = l_quotation_cfgs_value.
    quotation_cfgs_vk = l_quotation_cfgs_vk.
    quotation_conditions_in = l_quotation_conditions_in.
    quotation_conditions_inx = l_quotation_conditions_inx.
    quotation_items_in = l_quotation_items_in.
    quotation_items_inx = l_quotation_items_inx.
    quotation_keys = l_quotation_keys.
    quotation_partners = l_quotation_partners.
    quotation_schedules_in = l_quotation_schedules_in.
    quotation_schedules_inx = l_quotation_schedules_inx.
    quotation_text = l_quotation_text.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zsd_quotation~quotation_change.
    " BAPI_QUOTATION_CHANGE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zsd_error( ).
  ENDMETHOD.

ENDCLASS.
