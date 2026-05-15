*"* ZSD — Customer (BUS1006) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zsd_customer constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zsd_customer_exit PUBLIC.

  METHODS before_customer_getdetail2
    CHANGING
      !companycode TYPE BAPICUSTOMER_ID-COMP_CODE
      !customerno TYPE BAPICUSTOMER_ID-CUSTOMER
      !customeraddress TYPE BAPICUSTOMER_04
      !customercompanydetail TYPE BAPICUSTOMER_05
      !customergeneraldetail TYPE BAPICUSTOMER_KNA1
      !return TYPE BAPIRET1
      !customerbankdetail TYPE zif_zsd_types=>tt_bapicustomer_02
      !customeribandetail TYPE zif_zsd_types=>tt_bapicustomer_03
      !customersepadetail TYPE zif_zsd_types=>tt_bapicustomer_06.
  METHODS after_customer_getdetail2
    CHANGING
      !companycode TYPE BAPICUSTOMER_ID-COMP_CODE
      !customerno TYPE BAPICUSTOMER_ID-CUSTOMER
      !customeraddress TYPE BAPICUSTOMER_04
      !customercompanydetail TYPE BAPICUSTOMER_05
      !customergeneraldetail TYPE BAPICUSTOMER_KNA1
      !return TYPE BAPIRET1
      !customerbankdetail TYPE zif_zsd_types=>tt_bapicustomer_02
      !customeribandetail TYPE zif_zsd_types=>tt_bapicustomer_03
      !customersepadetail TYPE zif_zsd_types=>tt_bapicustomer_06.

  METHODS before_customer_getlist
    CHANGING
      !cpdonly TYPE BAPICUSTOMER_CPD-CPD_ONLY
      !maxrows TYPE BAPIF4A-MAX_ROWS
      !return TYPE BAPIRETURN1
      !addressdata TYPE zif_zsd_types=>tt_bapicustomer_addressdata
      !idrange TYPE zif_zsd_types=>tt_bapicustomer_idrange
      !specialdata TYPE zif_zsd_types=>tt_bapicustomer_specialdata.
  METHODS after_customer_getlist
    CHANGING
      !cpdonly TYPE BAPICUSTOMER_CPD-CPD_ONLY
      !maxrows TYPE BAPIF4A-MAX_ROWS
      !return TYPE BAPIRETURN1
      !addressdata TYPE zif_zsd_types=>tt_bapicustomer_addressdata
      !idrange TYPE zif_zsd_types=>tt_bapicustomer_idrange
      !specialdata TYPE zif_zsd_types=>tt_bapicustomer_specialdata.

  METHODS before_customer_createfromdata1
    CHANGING
      !pi_companydata TYPE BAPIKNA106
      !pi_consumeren TYPE BAPIKNA107-CONSUMER_FLAG
      !pi_copyreference TYPE BAPIKNA102
      !pi_credit_control_flag TYPE BAPIKNA108-X_FLAG
      !pi_opt_companydata TYPE BAPIKNA105
      !pi_opt_personaldata TYPE BAPIKNA105
      !pi_personaldata TYPE BAPIKNA101_1
      !customerno TYPE BAPIKNA103-CUSTOMER
      !return TYPE BAPIRETURN1.
  METHODS after_customer_createfromdata1
    CHANGING
      !pi_companydata TYPE BAPIKNA106
      !pi_consumeren TYPE BAPIKNA107-CONSUMER_FLAG
      !pi_copyreference TYPE BAPIKNA102
      !pi_credit_control_flag TYPE BAPIKNA108-X_FLAG
      !pi_opt_companydata TYPE BAPIKNA105
      !pi_opt_personaldata TYPE BAPIKNA105
      !pi_personaldata TYPE BAPIKNA101_1
      !customerno TYPE BAPIKNA103-CUSTOMER
      !return TYPE BAPIRETURN1.

  METHODS before_customer_changefromdata1
    CHANGING
      !customerno TYPE BAPIKNA103-CUSTOMER
      !pi_companydata TYPE BAPIKNA106
      !pi_companydatax TYPE BAPIKNA106X
      !pi_distr_chan TYPE BAPIKNA102-DISTR_CHAN
      !pi_division TYPE BAPIKNA102-DIVISION
      !pi_opt_companydata TYPE BAPIKNA105
      !pi_opt_companydatax TYPE BAPIKNA105X
      !pi_opt_personaldata TYPE BAPIKNA105
      !pi_opt_personaldatax TYPE BAPIKNA105X
      !pi_personaldata TYPE BAPIKNA101_1
      !pi_personaldatax TYPE BAPIKNA101_1X
      !pi_salesorg TYPE BAPIKNA102-SALESORG
      !return TYPE BAPIRETURN1.
  METHODS after_customer_changefromdata1
    CHANGING
      !customerno TYPE BAPIKNA103-CUSTOMER
      !pi_companydata TYPE BAPIKNA106
      !pi_companydatax TYPE BAPIKNA106X
      !pi_distr_chan TYPE BAPIKNA102-DISTR_CHAN
      !pi_division TYPE BAPIKNA102-DIVISION
      !pi_opt_companydata TYPE BAPIKNA105
      !pi_opt_companydatax TYPE BAPIKNA105X
      !pi_opt_personaldata TYPE BAPIKNA105
      !pi_opt_personaldatax TYPE BAPIKNA105X
      !pi_personaldata TYPE BAPIKNA101_1
      !pi_personaldatax TYPE BAPIKNA101_1X
      !pi_salesorg TYPE BAPIKNA102-SALESORG
      !return TYPE BAPIRETURN1.

ENDINTERFACE.
