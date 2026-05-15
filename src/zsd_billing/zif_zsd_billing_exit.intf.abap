*"* ZSD — Billing Document (BUS2037) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zsd_billing constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zsd_billing_exit PUBLIC.

  METHODS before_billingdoc_getdetail
    CHANGING
      !billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC
      !billingdocumentdetail TYPE BAPIVBRKOUT
      !return TYPE BAPIRETURN1.
  METHODS after_billingdoc_getdetail
    CHANGING
      !billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC
      !billingdocumentdetail TYPE BAPIVBRKOUT
      !return TYPE BAPIRETURN1.

  METHODS before_billingdoc_getlist
    CHANGING
      !refdocrange TYPE BAPI_REF_DOC_RANGE
      !return TYPE BAPIRETURN1
      !billingdocumentdetail TYPE zif_zsd_types=>tt_bapivbrkout
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess.
  METHODS after_billingdoc_getlist
    CHANGING
      !refdocrange TYPE BAPI_REF_DOC_RANGE
      !return TYPE BAPIRETURN1
      !billingdocumentdetail TYPE zif_zsd_types=>tt_bapivbrkout
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess.

  METHODS before_billingdoc_createmultiple
    CHANGING
      !creatordatain TYPE BAPICREATORDATA
      !posting TYPE POSTING_TYPE_CT
      !testrun TYPE BAPIVBRKTESTRUN-TESTRUN
      !billingdatain TYPE zif_zsd_types=>tt_bapivbrk
      !ccarddatain TYPE zif_zsd_types=>tt_bapiccard_vf
      !conditiondatain TYPE zif_zsd_types=>tt_bapikomv
      !errors TYPE zif_zsd_types=>tt_bapivbrkerrors
      !return TYPE zif_zsd_types=>tt_bapiret1
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess
      !textdatain TYPE zif_zsd_types=>tt_bapikomfktx.
  METHODS after_billingdoc_createmultiple
    CHANGING
      !creatordatain TYPE BAPICREATORDATA
      !posting TYPE POSTING_TYPE_CT
      !testrun TYPE BAPIVBRKTESTRUN-TESTRUN
      !billingdatain TYPE zif_zsd_types=>tt_bapivbrk
      !ccarddatain TYPE zif_zsd_types=>tt_bapiccard_vf
      !conditiondatain TYPE zif_zsd_types=>tt_bapikomv
      !errors TYPE zif_zsd_types=>tt_bapivbrkerrors
      !return TYPE zif_zsd_types=>tt_bapiret1
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess
      !textdatain TYPE zif_zsd_types=>tt_bapikomfktx.

  METHODS before_billingdoc_cancel1
    CHANGING
      !billingdate TYPE BF_DATM1EB
      !billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC
      !no_commit TYPE BAPI_NCOMT
      !testrun TYPE BAPIVBRKTESTRUN-TESTRUN
      !return TYPE zif_zsd_types=>tt_bapireturn1
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess.
  METHODS after_billingdoc_cancel1
    CHANGING
      !billingdate TYPE BF_DATM1EB
      !billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC
      !no_commit TYPE BAPI_NCOMT
      !testrun TYPE BAPIVBRKTESTRUN-TESTRUN
      !return TYPE zif_zsd_types=>tt_bapireturn1
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess.

ENDINTERFACE.
