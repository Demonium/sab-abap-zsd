*"* ZSD — Billing Document (BUS2037) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zsd_billing PUBLIC.

  "! Wraps BAPI_BILLINGDOC_GETDETAIL.
  METHODS billingdoc_getdetail
    IMPORTING
      !billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC
    EXPORTING
      !billingdocumentdetail TYPE BAPIVBRKOUT
      !return TYPE BAPIRETURN1
    RAISING zcx_zsd_error.

  "! Wraps BAPI_BILLINGDOC_GETLIST.
  METHODS billingdoc_getlist
    IMPORTING
      !refdocrange TYPE BAPI_REF_DOC_RANGE OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !billingdocumentdetail TYPE zif_zsd_types=>tt_bapivbrkout
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess
    RAISING zcx_zsd_error.

  "! Wraps BAPI_BILLINGDOC_CREATEMULTIPLE.
  METHODS billingdoc_createmultiple
    IMPORTING
      !creatordatain TYPE BAPICREATORDATA OPTIONAL
      !posting TYPE POSTING_TYPE_CT OPTIONAL
      !testrun TYPE BAPIVBRKTESTRUN-TESTRUN OPTIONAL
    CHANGING
      !billingdatain TYPE zif_zsd_types=>tt_bapivbrk
      !ccarddatain TYPE zif_zsd_types=>tt_bapiccard_vf
      !conditiondatain TYPE zif_zsd_types=>tt_bapikomv
      !errors TYPE zif_zsd_types=>tt_bapivbrkerrors
      !return TYPE zif_zsd_types=>tt_bapiret1
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess
      !textdatain TYPE zif_zsd_types=>tt_bapikomfktx
    RAISING zcx_zsd_error.

  "! Wraps BAPI_BILLINGDOC_CANCEL1.
  METHODS billingdoc_cancel1
    IMPORTING
      !billingdate TYPE BF_DATM1EB OPTIONAL
      !billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC
      !no_commit TYPE BAPI_NCOMT OPTIONAL
      !testrun TYPE BAPIVBRKTESTRUN-TESTRUN OPTIONAL
    CHANGING
      !return TYPE zif_zsd_types=>tt_bapireturn1
      !success TYPE zif_zsd_types=>tt_bapivbrksuccess
    RAISING zcx_zsd_error.

ENDINTERFACE.
