*"* ZSD — Billing Document (BUS2037) adapter. Generated (phase 2).
*"* Optional zif_zsd_billing_exit runs before/after each FM call.
CLASS zcl_zsd_billing DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zsd_billing.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zsd_billing_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zsd_billing_exit.
ENDCLASS.

CLASS zcl_zsd_billing IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zsd_billing~billingdoc_getdetail.
    DATA l_billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC.
    DATA l_billingdocumentdetail TYPE BAPIVBRKOUT.
    DATA l_return TYPE BAPIRETURN1.
    l_billingdocument = billingdocument.

    IF mo_exit IS BOUND.
      mo_exit->before_billingdoc_getdetail( CHANGING
        billingdocument = l_billingdocument
        billingdocumentdetail = l_billingdocumentdetail
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_BILLINGDOC_GETDETAIL'
      EXPORTING
        BILLINGDOCUMENT = l_billingdocument
      IMPORTING
        BILLINGDOCUMENTDETAIL = l_billingdocumentdetail
        RETURN                = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_billingdoc_getdetail( CHANGING
        billingdocument = l_billingdocument
        billingdocumentdetail = l_billingdocumentdetail
        return = l_return ).
    ENDIF.

    billingdocumentdetail = l_billingdocumentdetail.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zsd_billing~billingdoc_getlist.
    DATA l_refdocrange TYPE BAPI_REF_DOC_RANGE.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_billingdocumentdetail TYPE zif_zsd_types=>tt_bapivbrkout.
    DATA l_success TYPE zif_zsd_types=>tt_bapivbrksuccess.
    l_refdocrange = refdocrange.
    l_billingdocumentdetail = billingdocumentdetail.
    l_success = success.

    IF mo_exit IS BOUND.
      mo_exit->before_billingdoc_getlist( CHANGING
        refdocrange = l_refdocrange
        return = l_return
        billingdocumentdetail = l_billingdocumentdetail
        success = l_success ).
    ENDIF.

    CALL FUNCTION 'BAPI_BILLINGDOC_GETLIST'
      EXPORTING
        REFDOCRANGE = l_refdocrange
      IMPORTING
        RETURN = l_return
      TABLES
        BILLINGDOCUMENTDETAIL = l_billingdocumentdetail
        SUCCESS               = l_success.

    IF mo_exit IS BOUND.
      mo_exit->after_billingdoc_getlist( CHANGING
        refdocrange = l_refdocrange
        return = l_return
        billingdocumentdetail = l_billingdocumentdetail
        success = l_success ).
    ENDIF.

    return = l_return.
    billingdocumentdetail = l_billingdocumentdetail.
    success = l_success.
  ENDMETHOD.

  METHOD zif_zsd_billing~billingdoc_createmultiple.
    DATA l_creatordatain TYPE BAPICREATORDATA.
    DATA l_posting TYPE POSTING_TYPE_CT.
    DATA l_testrun TYPE BAPIVBRKTESTRUN-TESTRUN.
    DATA l_billingdatain TYPE zif_zsd_types=>tt_bapivbrk.
    DATA l_ccarddatain TYPE zif_zsd_types=>tt_bapiccard_vf.
    DATA l_conditiondatain TYPE zif_zsd_types=>tt_bapikomv.
    DATA l_errors TYPE zif_zsd_types=>tt_bapivbrkerrors.
    DATA l_return TYPE zif_zsd_types=>tt_bapiret1.
    DATA l_success TYPE zif_zsd_types=>tt_bapivbrksuccess.
    DATA l_textdatain TYPE zif_zsd_types=>tt_bapikomfktx.
    l_creatordatain = creatordatain.
    l_posting = posting.
    l_testrun = testrun.
    l_billingdatain = billingdatain.
    l_ccarddatain = ccarddatain.
    l_conditiondatain = conditiondatain.
    l_errors = errors.
    l_return = return.
    l_success = success.
    l_textdatain = textdatain.

    IF mo_exit IS BOUND.
      mo_exit->before_billingdoc_createmultiple( CHANGING
        creatordatain = l_creatordatain
        posting = l_posting
        testrun = l_testrun
        billingdatain = l_billingdatain
        ccarddatain = l_ccarddatain
        conditiondatain = l_conditiondatain
        errors = l_errors
        return = l_return
        success = l_success
        textdatain = l_textdatain ).
    ENDIF.

    CALL FUNCTION 'BAPI_BILLINGDOC_CREATEMULTIPLE'
      EXPORTING
        CREATORDATAIN = l_creatordatain
        POSTING       = l_posting
        TESTRUN       = l_testrun
      TABLES
        BILLINGDATAIN   = l_billingdatain
        CCARDDATAIN     = l_ccarddatain
        CONDITIONDATAIN = l_conditiondatain
        ERRORS          = l_errors
        RETURN          = l_return
        SUCCESS         = l_success
        TEXTDATAIN      = l_textdatain.

    IF mo_exit IS BOUND.
      mo_exit->after_billingdoc_createmultiple( CHANGING
        creatordatain = l_creatordatain
        posting = l_posting
        testrun = l_testrun
        billingdatain = l_billingdatain
        ccarddatain = l_ccarddatain
        conditiondatain = l_conditiondatain
        errors = l_errors
        return = l_return
        success = l_success
        textdatain = l_textdatain ).
    ENDIF.

    billingdatain = l_billingdatain.
    ccarddatain = l_ccarddatain.
    conditiondatain = l_conditiondatain.
    errors = l_errors.
    return = l_return.
    success = l_success.
    textdatain = l_textdatain.
  ENDMETHOD.

  METHOD zif_zsd_billing~billingdoc_cancel1.
    DATA l_billingdate TYPE BF_DATM1EB.
    DATA l_billingdocument TYPE BAPIVBRKSUCCESS-BILL_DOC.
    DATA l_no_commit TYPE BAPI_NCOMT.
    DATA l_testrun TYPE BAPIVBRKTESTRUN-TESTRUN.
    DATA l_return TYPE zif_zsd_types=>tt_bapireturn1.
    DATA l_success TYPE zif_zsd_types=>tt_bapivbrksuccess.
    l_billingdate = billingdate.
    l_billingdocument = billingdocument.
    l_no_commit = no_commit.
    l_testrun = testrun.
    l_return = return.
    l_success = success.

    IF mo_exit IS BOUND.
      mo_exit->before_billingdoc_cancel1( CHANGING
        billingdate = l_billingdate
        billingdocument = l_billingdocument
        no_commit = l_no_commit
        testrun = l_testrun
        return = l_return
        success = l_success ).
    ENDIF.

    CALL FUNCTION 'BAPI_BILLINGDOC_CANCEL1'
      EXPORTING
        BILLINGDATE     = l_billingdate
        BILLINGDOCUMENT = l_billingdocument
        NO_COMMIT       = l_no_commit
        TESTRUN         = l_testrun
      TABLES
        RETURN  = l_return
        SUCCESS = l_success.

    IF mo_exit IS BOUND.
      mo_exit->after_billingdoc_cancel1( CHANGING
        billingdate = l_billingdate
        billingdocument = l_billingdocument
        no_commit = l_no_commit
        testrun = l_testrun
        return = l_return
        success = l_success ).
    ENDIF.

    return = l_return.
    success = l_success.
  ENDMETHOD.

ENDCLASS.
