*"* ZSD — Customer (BUS1006) adapter. Generated (phase 2).
*"* Optional zif_zsd_customer_exit runs before/after each FM call.
CLASS zcl_zsd_customer DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zsd_customer.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zsd_customer_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zsd_customer_exit.
ENDCLASS.

CLASS zcl_zsd_customer IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zsd_customer~customer_getdetail2.
    DATA l_companycode TYPE BAPICUSTOMER_ID-COMP_CODE.
    DATA l_customerno TYPE BAPICUSTOMER_ID-CUSTOMER.
    DATA l_customeraddress TYPE BAPICUSTOMER_04.
    DATA l_customercompanydetail TYPE BAPICUSTOMER_05.
    DATA l_customergeneraldetail TYPE BAPICUSTOMER_KNA1.
    DATA l_return TYPE BAPIRET1.
    DATA l_customerbankdetail TYPE zif_zsd_types=>tt_bapicustomer_02.
    DATA l_customeribandetail TYPE zif_zsd_types=>tt_bapicustomer_03.
    DATA l_customersepadetail TYPE zif_zsd_types=>tt_bapicustomer_06.
    l_companycode = companycode.
    l_customerno = customerno.
    l_customerbankdetail = customerbankdetail.
    l_customeribandetail = customeribandetail.
    l_customersepadetail = customersepadetail.

    IF mo_exit IS BOUND.
      mo_exit->before_customer_getdetail2( CHANGING
        companycode = l_companycode
        customerno = l_customerno
        customeraddress = l_customeraddress
        customercompanydetail = l_customercompanydetail
        customergeneraldetail = l_customergeneraldetail
        return = l_return
        customerbankdetail = l_customerbankdetail
        customeribandetail = l_customeribandetail
        customersepadetail = l_customersepadetail ).
    ENDIF.

    CALL FUNCTION 'BAPI_CUSTOMER_GETDETAIL2'
      EXPORTING
        COMPANYCODE = l_companycode
        CUSTOMERNO  = l_customerno
      IMPORTING
        CUSTOMERADDRESS       = l_customeraddress
        CUSTOMERCOMPANYDETAIL = l_customercompanydetail
        CUSTOMERGENERALDETAIL = l_customergeneraldetail
        RETURN                = l_return
      TABLES
        CUSTOMERBANKDETAIL = l_customerbankdetail
        CUSTOMERIBANDETAIL = l_customeribandetail
        CUSTOMERSEPADETAIL = l_customersepadetail.

    IF mo_exit IS BOUND.
      mo_exit->after_customer_getdetail2( CHANGING
        companycode = l_companycode
        customerno = l_customerno
        customeraddress = l_customeraddress
        customercompanydetail = l_customercompanydetail
        customergeneraldetail = l_customergeneraldetail
        return = l_return
        customerbankdetail = l_customerbankdetail
        customeribandetail = l_customeribandetail
        customersepadetail = l_customersepadetail ).
    ENDIF.

    customeraddress = l_customeraddress.
    customercompanydetail = l_customercompanydetail.
    customergeneraldetail = l_customergeneraldetail.
    return = l_return.
    customerbankdetail = l_customerbankdetail.
    customeribandetail = l_customeribandetail.
    customersepadetail = l_customersepadetail.
  ENDMETHOD.

  METHOD zif_zsd_customer~customer_getlist.
    DATA l_cpdonly TYPE BAPICUSTOMER_CPD-CPD_ONLY.
    DATA l_maxrows TYPE BAPIF4A-MAX_ROWS.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_addressdata TYPE zif_zsd_types=>tt_bapicustomer_addressdata.
    DATA l_idrange TYPE zif_zsd_types=>tt_bapicustomer_idrange.
    DATA l_specialdata TYPE zif_zsd_types=>tt_bapicustomer_specialdata.
    l_cpdonly = cpdonly.
    l_maxrows = maxrows.
    l_addressdata = addressdata.
    l_idrange = idrange.
    l_specialdata = specialdata.

    IF mo_exit IS BOUND.
      mo_exit->before_customer_getlist( CHANGING
        cpdonly = l_cpdonly
        maxrows = l_maxrows
        return = l_return
        addressdata = l_addressdata
        idrange = l_idrange
        specialdata = l_specialdata ).
    ENDIF.

    CALL FUNCTION 'BAPI_CUSTOMER_GETLIST'
      EXPORTING
        CPDONLY = l_cpdonly
        MAXROWS = l_maxrows
      IMPORTING
        RETURN = l_return
      TABLES
        ADDRESSDATA = l_addressdata
        IDRANGE     = l_idrange
        SPECIALDATA = l_specialdata.

    IF mo_exit IS BOUND.
      mo_exit->after_customer_getlist( CHANGING
        cpdonly = l_cpdonly
        maxrows = l_maxrows
        return = l_return
        addressdata = l_addressdata
        idrange = l_idrange
        specialdata = l_specialdata ).
    ENDIF.

    return = l_return.
    addressdata = l_addressdata.
    idrange = l_idrange.
    specialdata = l_specialdata.
  ENDMETHOD.

  METHOD zif_zsd_customer~customer_createfromdata1.
    DATA l_pi_companydata TYPE BAPIKNA106.
    DATA l_pi_consumeren TYPE BAPIKNA107-CONSUMER_FLAG.
    DATA l_pi_copyreference TYPE BAPIKNA102.
    DATA l_pi_credit_control_flag TYPE BAPIKNA108-X_FLAG.
    DATA l_pi_opt_companydata TYPE BAPIKNA105.
    DATA l_pi_opt_personaldata TYPE BAPIKNA105.
    DATA l_pi_personaldata TYPE BAPIKNA101_1.
    DATA l_customerno TYPE BAPIKNA103-CUSTOMER.
    DATA l_return TYPE BAPIRETURN1.
    l_pi_companydata = pi_companydata.
    l_pi_consumeren = pi_consumeren.
    l_pi_copyreference = pi_copyreference.
    l_pi_credit_control_flag = pi_credit_control_flag.
    l_pi_opt_companydata = pi_opt_companydata.
    l_pi_opt_personaldata = pi_opt_personaldata.
    l_pi_personaldata = pi_personaldata.

    IF mo_exit IS BOUND.
      mo_exit->before_customer_createfromdata1( CHANGING
        pi_companydata = l_pi_companydata
        pi_consumeren = l_pi_consumeren
        pi_copyreference = l_pi_copyreference
        pi_credit_control_flag = l_pi_credit_control_flag
        pi_opt_companydata = l_pi_opt_companydata
        pi_opt_personaldata = l_pi_opt_personaldata
        pi_personaldata = l_pi_personaldata
        customerno = l_customerno
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_CUSTOMER_CREATEFROMDATA1'
      EXPORTING
        PI_COMPANYDATA         = l_pi_companydata
        PI_CONSUMEREN          = l_pi_consumeren
        PI_COPYREFERENCE       = l_pi_copyreference
        PI_CREDIT_CONTROL_FLAG = l_pi_credit_control_flag
        PI_OPT_COMPANYDATA     = l_pi_opt_companydata
        PI_OPT_PERSONALDATA    = l_pi_opt_personaldata
        PI_PERSONALDATA        = l_pi_personaldata
      IMPORTING
        CUSTOMERNO = l_customerno
        RETURN     = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_customer_createfromdata1( CHANGING
        pi_companydata = l_pi_companydata
        pi_consumeren = l_pi_consumeren
        pi_copyreference = l_pi_copyreference
        pi_credit_control_flag = l_pi_credit_control_flag
        pi_opt_companydata = l_pi_opt_companydata
        pi_opt_personaldata = l_pi_opt_personaldata
        pi_personaldata = l_pi_personaldata
        customerno = l_customerno
        return = l_return ).
    ENDIF.

    customerno = l_customerno.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zsd_customer~customer_changefromdata1.
    DATA l_customerno TYPE BAPIKNA103-CUSTOMER.
    DATA l_pi_companydata TYPE BAPIKNA106.
    DATA l_pi_companydatax TYPE BAPIKNA106X.
    DATA l_pi_distr_chan TYPE BAPIKNA102-DISTR_CHAN.
    DATA l_pi_division TYPE BAPIKNA102-DIVISION.
    DATA l_pi_opt_companydata TYPE BAPIKNA105.
    DATA l_pi_opt_companydatax TYPE BAPIKNA105X.
    DATA l_pi_opt_personaldata TYPE BAPIKNA105.
    DATA l_pi_opt_personaldatax TYPE BAPIKNA105X.
    DATA l_pi_personaldata TYPE BAPIKNA101_1.
    DATA l_pi_personaldatax TYPE BAPIKNA101_1X.
    DATA l_pi_salesorg TYPE BAPIKNA102-SALESORG.
    DATA l_return TYPE BAPIRETURN1.
    l_customerno = customerno.
    l_pi_companydata = pi_companydata.
    l_pi_companydatax = pi_companydatax.
    l_pi_distr_chan = pi_distr_chan.
    l_pi_division = pi_division.
    l_pi_opt_companydata = pi_opt_companydata.
    l_pi_opt_companydatax = pi_opt_companydatax.
    l_pi_opt_personaldata = pi_opt_personaldata.
    l_pi_opt_personaldatax = pi_opt_personaldatax.
    l_pi_personaldata = pi_personaldata.
    l_pi_personaldatax = pi_personaldatax.
    l_pi_salesorg = pi_salesorg.

    IF mo_exit IS BOUND.
      mo_exit->before_customer_changefromdata1( CHANGING
        customerno = l_customerno
        pi_companydata = l_pi_companydata
        pi_companydatax = l_pi_companydatax
        pi_distr_chan = l_pi_distr_chan
        pi_division = l_pi_division
        pi_opt_companydata = l_pi_opt_companydata
        pi_opt_companydatax = l_pi_opt_companydatax
        pi_opt_personaldata = l_pi_opt_personaldata
        pi_opt_personaldatax = l_pi_opt_personaldatax
        pi_personaldata = l_pi_personaldata
        pi_personaldatax = l_pi_personaldatax
        pi_salesorg = l_pi_salesorg
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_CUSTOMER_CHANGEFROMDATA1'
      EXPORTING
        CUSTOMERNO           = l_customerno
        PI_COMPANYDATA       = l_pi_companydata
        PI_COMPANYDATAX      = l_pi_companydatax
        PI_DISTR_CHAN        = l_pi_distr_chan
        PI_DIVISION          = l_pi_division
        PI_OPT_COMPANYDATA   = l_pi_opt_companydata
        PI_OPT_COMPANYDATAX  = l_pi_opt_companydatax
        PI_OPT_PERSONALDATA  = l_pi_opt_personaldata
        PI_OPT_PERSONALDATAX = l_pi_opt_personaldatax
        PI_PERSONALDATA      = l_pi_personaldata
        PI_PERSONALDATAX     = l_pi_personaldatax
        PI_SALESORG          = l_pi_salesorg
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_customer_changefromdata1( CHANGING
        customerno = l_customerno
        pi_companydata = l_pi_companydata
        pi_companydatax = l_pi_companydatax
        pi_distr_chan = l_pi_distr_chan
        pi_division = l_pi_division
        pi_opt_companydata = l_pi_opt_companydata
        pi_opt_companydatax = l_pi_opt_companydatax
        pi_opt_personaldata = l_pi_opt_personaldata
        pi_opt_personaldatax = l_pi_opt_personaldatax
        pi_personaldata = l_pi_personaldata
        pi_personaldatax = l_pi_personaldatax
        pi_salesorg = l_pi_salesorg
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

ENDCLASS.
