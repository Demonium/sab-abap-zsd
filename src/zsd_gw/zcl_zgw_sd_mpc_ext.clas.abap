*"* ZSD — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_sd_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_sd_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType SalesOrder ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'SalesOrder' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Code' iv_abap_fieldname = 'CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'SalesOrderSet' iv_entity_type_name = 'SalesOrder' ).

    " --- EntityType RejectionReason ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'RejectionReason' ).
    " TODO no introspected structure — add properties after phase 1
    model->create_entity_set( iv_entity_set_name = 'RejectionReasonSet' iv_entity_type_name = 'RejectionReason' ).

    " --- EntityType Quotation ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Quotation' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Operation' iv_abap_fieldname = 'OPERATION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocNumber' iv_abap_fieldname = 'DOC_NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RecDate' iv_abap_fieldname = 'REC_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RecTime' iv_abap_fieldname = 'REC_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CreatedBy' iv_abap_fieldname = 'CREATED_BY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'QtValidF' iv_abap_fieldname = 'QT_VALID_F' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'QtValidT' iv_abap_fieldname = 'QT_VALID_T' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocDate' iv_abap_fieldname = 'DOC_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SdDocCat' iv_abap_fieldname = 'SD_DOC_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TranGroup' iv_abap_fieldname = 'TRAN_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocType' iv_abap_fieldname = 'DOC_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrdReason' iv_abap_fieldname = 'ORD_REASON' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'WarDate' iv_abap_fieldname = 'WAR_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SdColNum' iv_abap_fieldname = 'SD_COL_NUM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DlvBlock' iv_abap_fieldname = 'DLV_BLOCK' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BillBlock' iv_abap_fieldname = 'BILL_BLOCK' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NetValHd' iv_abap_fieldname = 'NET_VAL_HD' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Currency' iv_abap_fieldname = 'CURRENCY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CurrenIso' iv_abap_fieldname = 'CURREN_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SalesOrg' iv_abap_fieldname = 'SALES_ORG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DistrChan' iv_abap_fieldname = 'DISTR_CHAN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Division' iv_abap_fieldname = 'DIVISION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SalesGrp' iv_abap_fieldname = 'SALES_GRP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SalesOff' iv_abap_fieldname = 'SALES_OFF' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BusArea' iv_abap_fieldname = 'BUS_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CtArea' iv_abap_fieldname = 'CT_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CtValidF' iv_abap_fieldname = 'CT_VALID_F' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CtValidT' iv_abap_fieldname = 'CT_VALID_T' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Conditions' iv_abap_fieldname = 'CONDITIONS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ReqDateH' iv_abap_fieldname = 'REQ_DATE_H' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DateType' iv_abap_fieldname = 'DATE_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ComplDlv' iv_abap_fieldname = 'COMPL_DLV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocClass' iv_abap_fieldname = 'DOC_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocIndic' iv_abap_fieldname = 'DOC_INDIC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SdPricPr' iv_abap_fieldname = 'SD_PRIC_PR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ShipCond' iv_abap_fieldname = 'SHIP_COND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ordbilltyp' iv_abap_fieldname = 'ORDBILLTYP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrdProbab' iv_abap_fieldname = 'ORD_PROBAB' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SearPrpr' iv_abap_fieldname = 'SEAR_PRPR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurchNo' iv_abap_fieldname = 'PURCH_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoMethod' iv_abap_fieldname = 'PO_METHOD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurchDate' iv_abap_fieldname = 'PURCH_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoSupplem' iv_abap_fieldname = 'PO_SUPPLEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ref1' iv_abap_fieldname = 'REF_1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrdererNa' iv_abap_fieldname = 'ORDERER_NA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Telephone' iv_abap_fieldname = 'TELEPHONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DunCount' iv_abap_fieldname = 'DUN_COUNT' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DunDate' iv_abap_fieldname = 'DUN_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SoldTo' iv_abap_fieldname = 'SOLD_TO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Costcenter' iv_abap_fieldname = 'COSTCENTER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'UpdateGrp' iv_abap_fieldname = 'UPDATE_GRP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'StatCurr' iv_abap_fieldname = 'STAT_CURR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Isostatcur' iv_abap_fieldname = 'ISOSTATCUR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ChOn' iv_abap_fieldname = 'CH_ON' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CustGrp1' iv_abap_fieldname = 'CUST_GRP1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CustGrp2' iv_abap_fieldname = 'CUST_GRP2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CustGrp3' iv_abap_fieldname = 'CUST_GRP3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CustGrp4' iv_abap_fieldname = 'CUST_GRP4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CustGrp5' iv_abap_fieldname = 'CUST_GRP5' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AgreeCond' iv_abap_fieldname = 'AGREE_COND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CoArea' iv_abap_fieldname = 'CO_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'WbsElem' iv_abap_fieldname = 'WBS_ELEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ExchgRate' iv_abap_fieldname = 'EXCHG_RATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CCtrArea' iv_abap_fieldname = 'C_CTR_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CredAccnt' iv_abap_fieldname = 'CRED_ACCNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CredGroup' iv_abap_fieldname = 'CRED_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ReprGroup' iv_abap_fieldname = 'REPR_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RiskCateg' iv_abap_fieldname = 'RISK_CATEG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CurrCred' iv_abap_fieldname = 'CURR_CRED' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Isocurrcre' iv_abap_fieldname = 'ISOCURRCRE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelDatDd' iv_abap_fieldname = 'REL_DAT_DD' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NextChdat' iv_abap_fieldname = 'NEXT_CHDAT' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NextDate' iv_abap_fieldname = 'NEXT_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelCredit' iv_abap_fieldname = 'REL_CREDIT' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'HiTypePr' iv_abap_fieldname = 'HI_TYPE_PR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dlvschedus' iv_abap_fieldname = 'DLVSCHEDUS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlanDlv' iv_abap_fieldname = 'PLAN_DLV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RefDoc' iv_abap_fieldname = 'REF_DOC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ObJnrHd' iv_abap_fieldname = 'OB_JNR_HD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AltTaxCl' iv_abap_fieldname = 'ALT_TAX_CL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass2' iv_abap_fieldname = 'TAX_CLASS2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass3' iv_abap_fieldname = 'TAX_CLASS3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass4' iv_abap_fieldname = 'TAX_CLASS4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass5' iv_abap_fieldname = 'TAX_CLASS5' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass6' iv_abap_fieldname = 'TAX_CLASS6' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass7' iv_abap_fieldname = 'TAX_CLASS7' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass8' iv_abap_fieldname = 'TAX_CLASS8' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxClass9' iv_abap_fieldname = 'TAX_CLASS9' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RefDocL' iv_abap_fieldname = 'REF_DOC_L' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AssNumber' iv_abap_fieldname = 'ASS_NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocCatSd' iv_abap_fieldname = 'DOC_CAT_SD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'KalsmCh' iv_abap_fieldname = 'KALSM_CH' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AccPeriod' iv_abap_fieldname = 'ACC_PERIOD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Orderid' iv_abap_fieldname = 'ORDERID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NotifNo' iv_abap_fieldname = 'NOTIF_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MasterCon' iv_abap_fieldname = 'MASTER_CON' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RefProc' iv_abap_fieldname = 'REF_PROC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CheckPart' iv_abap_fieldname = 'CHECK_PART' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PickUpDa' iv_abap_fieldname = 'PICK_UP_DA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PickUpT1' iv_abap_fieldname = 'PICK_UP_T1' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PickUpT2' iv_abap_fieldname = 'PICK_UP_T2' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NumPayCa' iv_abap_fieldname = 'NUM_PAY_CA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LineTime' iv_abap_fieldname = 'LINE_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxDestCt' iv_abap_fieldname = 'TAX_DEST_CT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Isotaxdest' iv_abap_fieldname = 'ISOTAXDEST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxDepart' iv_abap_fieldname = 'TAX_DEPART' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Isotaxdepa' iv_abap_fieldname = 'ISOTAXDEPA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EuTriang' iv_abap_fieldname = 'EU_TRIANG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MastContr' iv_abap_fieldname = 'MAST_CONTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CmlQtyDa' iv_abap_fieldname = 'CML_QTY_DA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MsDate' iv_abap_fieldname = 'MS_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Version' iv_abap_fieldname = 'VERSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RefDocLLong' iv_abap_fieldname = 'REF_DOC_L_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CrmGuid' iv_abap_fieldname = 'CRM_GUID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SdDocCatLong' iv_abap_fieldname = 'SD_DOC_CAT_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocCatSdLong' iv_abap_fieldname = 'DOC_CAT_SD_LONG' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'QuotationSet' iv_entity_type_name = 'Quotation' ).

    " --- EntityType OutboundDelivery ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'OutboundDelivery' ).
    " TODO no introspected structure — add properties after phase 1
    model->create_entity_set( iv_entity_set_name = 'OutboundDeliverySet' iv_entity_type_name = 'OutboundDelivery' ).

    " --- EntityType BillingDocument ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'BillingDocument' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Billingdoc' iv_abap_fieldname = 'BILLINGDOC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BillType' iv_abap_fieldname = 'BILL_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Billcateg' iv_abap_fieldname = 'BILLCATEG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SdDocCat' iv_abap_fieldname = 'SD_DOC_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Currency' iv_abap_fieldname = 'CURRENCY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CurrencyIso' iv_abap_fieldname = 'CURRENCY_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Acctstatus' iv_abap_fieldname = 'ACCTSTATUS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NetValue' iv_abap_fieldname = 'NET_VALUE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxValue' iv_abap_fieldname = 'TAX_VALUE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cancelled' iv_abap_fieldname = 'CANCELLED' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cancbilldc' iv_abap_fieldname = 'CANCBILLDC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SdDocCatLong' iv_abap_fieldname = 'SD_DOC_CAT_LONG' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'BillingDocumentSet' iv_entity_type_name = 'BillingDocument' ).

    " --- EntityType Customer ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Customer' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Customer' iv_abap_fieldname = 'CUSTOMER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name' iv_abap_fieldname = 'NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name2' iv_abap_fieldname = 'NAME_2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name3' iv_abap_fieldname = 'NAME_3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name4' iv_abap_fieldname = 'NAME_4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'City' iv_abap_fieldname = 'CITY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'District' iv_abap_fieldname = 'DISTRICT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoBox' iv_abap_fieldname = 'PO_BOX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PobxPcd' iv_abap_fieldname = 'POBX_PCD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PostlCode' iv_abap_fieldname = 'POSTL_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Region' iv_abap_fieldname = 'REGION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Countycode' iv_abap_fieldname = 'COUNTYCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CityCode' iv_abap_fieldname = 'CITY_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Street' iv_abap_fieldname = 'STREET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Telephone' iv_abap_fieldname = 'TELEPHONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Country' iv_abap_fieldname = 'COUNTRY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Countryiso' iv_abap_fieldname = 'COUNTRYISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PobxCty' iv_abap_fieldname = 'POBX_CTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Langu' iv_abap_fieldname = 'LANGU' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LanguIso' iv_abap_fieldname = 'LANGU_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SortFld' iv_abap_fieldname = 'SORT_FLD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Matchcode1' iv_abap_fieldname = 'MATCHCODE1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Matchcode2' iv_abap_fieldname = 'MATCHCODE2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Matchcode3' iv_abap_fieldname = 'MATCHCODE3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Formofaddr' iv_abap_fieldname = 'FORMOFADDR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Telebox' iv_abap_fieldname = 'TELEBOX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Telephone2' iv_abap_fieldname = 'TELEPHONE2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Teletex' iv_abap_fieldname = 'TELETEX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Telex' iv_abap_fieldname = 'TELEX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Transpzone' iv_abap_fieldname = 'TRANSPZONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NielsenId' iv_abap_fieldname = 'NIELSEN_ID' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'CustomerSet' iv_entity_type_name = 'Customer' ).

    " --- FunctionImport SalesOrderCreate (BAPI_SALESORDER_CREATEFROMDAT2) ---
    lo_action = model->create_action( iv_action_name = 'SalesOrderCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'BehaveWhenError' iv_abap_fieldname = 'BEHAVE_WHEN_ERROR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'BinaryRelationshiptype' iv_abap_fieldname = 'BINARY_RELATIONSHIPTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Convert' iv_abap_fieldname = 'CONVERT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IntNumberAssignment' iv_abap_fieldname = 'INT_NUMBER_ASSIGNMENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'LogicSwitch' iv_abap_fieldname = 'LOGIC_SWITCH' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'OrderHeaderIn' iv_abap_fieldname = 'ORDER_HEADER_IN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'OrderHeaderInx' iv_abap_fieldname = 'ORDER_HEADER_INX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Salesdocumentin' iv_abap_fieldname = 'SALESDOCUMENTIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Sender' iv_abap_fieldname = 'SENDER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport SalesOrderChange (BAPI_SALESORDER_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'SalesOrderChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'BehaveWhenError' iv_abap_fieldname = 'BEHAVE_WHEN_ERROR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IntNumberAssignment' iv_abap_fieldname = 'INT_NUMBER_ASSIGNMENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'LogicSwitch' iv_abap_fieldname = 'LOGIC_SWITCH' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoStatusBufInit' iv_abap_fieldname = 'NO_STATUS_BUF_INIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'OrderHeaderIn' iv_abap_fieldname = 'ORDER_HEADER_IN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'OrderHeaderInx' iv_abap_fieldname = 'ORDER_HEADER_INX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Salesdocument' iv_abap_fieldname = 'SALESDOCUMENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Simulation' iv_abap_fieldname = 'SIMULATION' )->set_type_edm_string( ).

    " --- FunctionImport SalesOrderConfirmDelivery (BAPI_SALESORDER_CONFIRMDELVRY) ---
    lo_action = model->create_action( iv_action_name = 'SalesOrderConfirmDelivery' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Salesdocument' iv_abap_fieldname = 'SALESDOCUMENT' )->set_type_edm_string( ).

    " --- FunctionImport SalesOrderSimulate (BAPI_SALESORDER_SIMULATE) ---
    lo_action = model->create_action( iv_action_name = 'SalesOrderSimulate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ConvertParvwAuart' iv_abap_fieldname = 'CONVERT_PARVW_AUART' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'OrderHeaderIn' iv_abap_fieldname = 'ORDER_HEADER_IN' )->set_type_edm_string( ).

    " --- FunctionImport QuotationCreate (BAPI_QUOTATION_CREATEFROMDATA2) ---
    lo_action = model->create_action( iv_action_name = 'QuotationCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'BehaveWhenError' iv_abap_fieldname = 'BEHAVE_WHEN_ERROR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'BinaryRelationshiptype' iv_abap_fieldname = 'BINARY_RELATIONSHIPTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Convert' iv_abap_fieldname = 'CONVERT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IntNumberAssignment' iv_abap_fieldname = 'INT_NUMBER_ASSIGNMENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'LogicSwitch' iv_abap_fieldname = 'LOGIC_SWITCH' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'QuotationHeaderIn' iv_abap_fieldname = 'QUOTATION_HEADER_IN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'QuotationHeaderInx' iv_abap_fieldname = 'QUOTATION_HEADER_INX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Salesdocumentin' iv_abap_fieldname = 'SALESDOCUMENTIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Sender' iv_abap_fieldname = 'SENDER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport QuotationChange (BAPI_QUOTATION_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'QuotationChange' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport DeliveryCreateFromSales (BAPI_OUTB_DELIVERY_CREATE_SLS) ---
    lo_action = model->create_action( iv_action_name = 'DeliveryCreateFromSales' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'DebugFlg' iv_abap_fieldname = 'DEBUG_FLG' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DueDate' iv_abap_fieldname = 'DUE_DATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoDequeue' iv_abap_fieldname = 'NO_DEQUEUE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ShipPoint' iv_abap_fieldname = 'SHIP_POINT' )->set_type_edm_string( ).

    " --- FunctionImport DeliveryCreateFromSto (BAPI_OUTB_DELIVERY_CREATE_STO) ---
    lo_action = model->create_action( iv_action_name = 'DeliveryCreateFromSto' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'DebugFlg' iv_abap_fieldname = 'DEBUG_FLG' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DueDate' iv_abap_fieldname = 'DUE_DATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoDequeue' iv_abap_fieldname = 'NO_DEQUEUE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ShipPoint' iv_abap_fieldname = 'SHIP_POINT' )->set_type_edm_string( ).

    " --- FunctionImport DeliveryChange (BAPI_OUTB_DELIVERY_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'DeliveryChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Delivery' iv_abap_fieldname = 'DELIVERY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderControl' iv_abap_fieldname = 'HEADER_CONTROL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderControlSpl' iv_abap_fieldname = 'HEADER_CONTROL_SPL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderData' iv_abap_fieldname = 'HEADER_DATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderDataSpl' iv_abap_fieldname = 'HEADER_DATA_SPL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SenderSystem' iv_abap_fieldname = 'SENDER_SYSTEM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'TechnControl' iv_abap_fieldname = 'TECHN_CONTROL' )->set_type_edm_string( ).

    " --- FunctionImport DeliveryConfirm (BAPI_OUTB_DELIVERY_CONFIRM_DEC) ---
    lo_action = model->create_action( iv_action_name = 'DeliveryConfirm' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Delivery' iv_abap_fieldname = 'DELIVERY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderControl' iv_abap_fieldname = 'HEADER_CONTROL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderControlSpl' iv_abap_fieldname = 'HEADER_CONTROL_SPL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderData' iv_abap_fieldname = 'HEADER_DATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'HeaderDataSpl' iv_abap_fieldname = 'HEADER_DATA_SPL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'TechnControl' iv_abap_fieldname = 'TECHN_CONTROL' )->set_type_edm_string( ).

    " --- FunctionImport DeliverySplit (BAPI_OUTB_DELIVERY_SPLIT_DEC) ---
    lo_action = model->create_action( iv_action_name = 'DeliverySplit' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businessprocess' iv_abap_fieldname = 'BUSINESSPROCESS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Delivery' iv_abap_fieldname = 'DELIVERY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Deliveryitemsbelongto' iv_abap_fieldname = 'DELIVERYITEMSBELONGTO' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Deliverynew' iv_abap_fieldname = 'DELIVERYNEW' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Techncontrol' iv_abap_fieldname = 'TECHNCONTROL' )->set_type_edm_string( ).

    " --- FunctionImport BillingCreate (BAPI_BILLINGDOC_CREATEMULTIPLE) ---
    lo_action = model->create_action( iv_action_name = 'BillingCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Creatordatain' iv_abap_fieldname = 'CREATORDATAIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Posting' iv_abap_fieldname = 'POSTING' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport BillingCancel (BAPI_BILLINGDOC_CANCEL1) ---
    lo_action = model->create_action( iv_action_name = 'BillingCancel' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Billingdate' iv_abap_fieldname = 'BILLINGDATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Billingdocument' iv_abap_fieldname = 'BILLINGDOCUMENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoCommit' iv_abap_fieldname = 'NO_COMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport CustomerCreate (BAPI_CUSTOMER_CREATEFROMDATA1) ---
    lo_action = model->create_action( iv_action_name = 'CustomerCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiCompanydata' iv_abap_fieldname = 'PI_COMPANYDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiConsumeren' iv_abap_fieldname = 'PI_CONSUMEREN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiCopyreference' iv_abap_fieldname = 'PI_COPYREFERENCE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiCreditControlFlag' iv_abap_fieldname = 'PI_CREDIT_CONTROL_FLAG' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiOptCompanydata' iv_abap_fieldname = 'PI_OPT_COMPANYDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiOptPersonaldata' iv_abap_fieldname = 'PI_OPT_PERSONALDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiPersonaldata' iv_abap_fieldname = 'PI_PERSONALDATA' )->set_type_edm_string( ).

    " --- FunctionImport CustomerChange (BAPI_CUSTOMER_CHANGEFROMDATA1) ---
    lo_action = model->create_action( iv_action_name = 'CustomerChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Customerno' iv_abap_fieldname = 'CUSTOMERNO' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiCompanydata' iv_abap_fieldname = 'PI_COMPANYDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiCompanydatax' iv_abap_fieldname = 'PI_COMPANYDATAX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiDistrChan' iv_abap_fieldname = 'PI_DISTR_CHAN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiDivision' iv_abap_fieldname = 'PI_DIVISION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiOptCompanydata' iv_abap_fieldname = 'PI_OPT_COMPANYDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiOptCompanydatax' iv_abap_fieldname = 'PI_OPT_COMPANYDATAX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiOptPersonaldata' iv_abap_fieldname = 'PI_OPT_PERSONALDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiOptPersonaldatax' iv_abap_fieldname = 'PI_OPT_PERSONALDATAX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiPersonaldata' iv_abap_fieldname = 'PI_PERSONALDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiPersonaldatax' iv_abap_fieldname = 'PI_PERSONALDATAX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PiSalesorg' iv_abap_fieldname = 'PI_SALESORG' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
