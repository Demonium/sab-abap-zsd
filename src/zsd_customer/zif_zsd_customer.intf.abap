*"* ZSD — Customer (BUS1006) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zsd_customer PUBLIC.

  "! Wraps BAPI_CUSTOMER_GETDETAIL2.
  METHODS customer_getdetail2
    IMPORTING
      !companycode TYPE BAPICUSTOMER_ID-COMP_CODE OPTIONAL
      !customerno TYPE BAPICUSTOMER_ID-CUSTOMER
    EXPORTING
      !customeraddress TYPE BAPICUSTOMER_04
      !customercompanydetail TYPE BAPICUSTOMER_05
      !customergeneraldetail TYPE BAPICUSTOMER_KNA1
      !return TYPE BAPIRET1
    CHANGING
      !customerbankdetail TYPE zif_zsd_types=>tt_bapicustomer_02
      !customeribandetail TYPE zif_zsd_types=>tt_bapicustomer_03
      !customersepadetail TYPE zif_zsd_types=>tt_bapicustomer_06
    RAISING zcx_zsd_error.

  "! Wraps BAPI_CUSTOMER_GETLIST.
  METHODS customer_getlist
    IMPORTING
      !cpdonly TYPE BAPICUSTOMER_CPD-CPD_ONLY OPTIONAL
      !maxrows TYPE BAPIF4A-MAX_ROWS OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !addressdata TYPE zif_zsd_types=>tt_bapicustomer_addressdata
      !idrange TYPE zif_zsd_types=>tt_bapicustomer_idrange
      !specialdata TYPE zif_zsd_types=>tt_bapicustomer_specialdata
    RAISING zcx_zsd_error.

  "! Wraps BAPI_CUSTOMER_CREATEFROMDATA1.
  METHODS customer_createfromdata1
    IMPORTING
      !pi_companydata TYPE BAPIKNA106 OPTIONAL
      !pi_consumeren TYPE BAPIKNA107-CONSUMER_FLAG OPTIONAL
      !pi_copyreference TYPE BAPIKNA102
      !pi_credit_control_flag TYPE BAPIKNA108-X_FLAG OPTIONAL
      !pi_opt_companydata TYPE BAPIKNA105 OPTIONAL
      !pi_opt_personaldata TYPE BAPIKNA105 OPTIONAL
      !pi_personaldata TYPE BAPIKNA101_1
    EXPORTING
      !customerno TYPE BAPIKNA103-CUSTOMER
      !return TYPE BAPIRETURN1
    RAISING zcx_zsd_error.

  "! Wraps BAPI_CUSTOMER_CHANGEFROMDATA1.
  METHODS customer_changefromdata1
    IMPORTING
      !customerno TYPE BAPIKNA103-CUSTOMER
      !pi_companydata TYPE BAPIKNA106 OPTIONAL
      !pi_companydatax TYPE BAPIKNA106X OPTIONAL
      !pi_distr_chan TYPE BAPIKNA102-DISTR_CHAN OPTIONAL
      !pi_division TYPE BAPIKNA102-DIVISION OPTIONAL
      !pi_opt_companydata TYPE BAPIKNA105 OPTIONAL
      !pi_opt_companydatax TYPE BAPIKNA105X OPTIONAL
      !pi_opt_personaldata TYPE BAPIKNA105 OPTIONAL
      !pi_opt_personaldatax TYPE BAPIKNA105X OPTIONAL
      !pi_personaldata TYPE BAPIKNA101_1
      !pi_personaldatax TYPE BAPIKNA101_1X
      !pi_salesorg TYPE BAPIKNA102-SALESORG
    EXPORTING
      !return TYPE BAPIRETURN1
    RAISING zcx_zsd_error.

ENDINTERFACE.
