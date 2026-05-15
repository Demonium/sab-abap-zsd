*"* ZSD — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zsd_<area>) and calls its port method.
CLASS zcl_zgw_sd_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_sd_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_billing TYPE REF TO zcl_zsd_billing.
    DATA lo_customer TYPE REF TO zcl_zsd_customer.
    DATA lo_delivery TYPE REF TO zcl_zsd_delivery.
    DATA lo_quotation TYPE REF TO zcl_zsd_quotation.
    DATA lo_salesorder TYPE REF TO zcl_zsd_salesorder.
    CASE iv_entity_set_name.
      WHEN 'SalesOrderSet'.
        CREATE OBJECT lo_salesorder.
        " assistance class: zcl_zsd_salesorder ; read FM: BAPI_SALESORDER_GETSTATUS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_salesorder->zif_zsd_salesorder~salesorder_getstatus( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'RejectionReasonSet'.
        CREATE OBJECT lo_salesorder.
        " assistance class: zcl_zsd_salesorder ; read FM: BAPI_SALESORDER_REJECTIONREASONS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_salesorder->zif_zsd_salesorder~salesorder_rejectionreasons( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'QuotationSet'.
        CREATE OBJECT lo_quotation.
        " assistance class: zcl_zsd_quotation ; read FM: BAPI_QUOTATION_GETDETAILBOS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_quotation->zif_zsd_quotation~quotation_getdetailbos( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'OutboundDeliverySet'.
        CREATE OBJECT lo_delivery.
        " assistance class: zcl_zsd_delivery ; read FM: BAPI_OUTB_DELIVERY_GETLIST
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_delivery->zif_zsd_delivery~outb_delivery_getlist( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'BillingDocumentSet'.
        CREATE OBJECT lo_billing.
        " assistance class: zcl_zsd_billing ; read FM: BAPI_BILLINGDOC_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_billing->zif_zsd_billing~billingdoc_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'CustomerSet'.
        CREATE OBJECT lo_customer.
        " assistance class: zcl_zsd_customer ; read FM: BAPI_CUSTOMER_GETDETAIL2
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_customer->zif_zsd_customer~customer_getdetail2( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_billing TYPE REF TO zcl_zsd_billing.
    DATA lo_customer TYPE REF TO zcl_zsd_customer.
    DATA lo_delivery TYPE REF TO zcl_zsd_delivery.
    DATA lo_quotation TYPE REF TO zcl_zsd_quotation.
    DATA lo_salesorder TYPE REF TO zcl_zsd_salesorder.
    CASE iv_action_name.
      WHEN 'SalesOrderCreate'.
        CREATE OBJECT lo_salesorder.
        " assistance class: zcl_zsd_salesorder ; write FM: BAPI_SALESORDER_CREATEFROMDAT2
        " TODO bind it_parameter -> adapter params
        " lo_salesorder->zif_zsd_salesorder~salesorder_createfromdat2( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'SalesOrderChange'.
        CREATE OBJECT lo_salesorder.
        " assistance class: zcl_zsd_salesorder ; write FM: BAPI_SALESORDER_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_salesorder->zif_zsd_salesorder~salesorder_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'SalesOrderConfirmDelivery'.
        CREATE OBJECT lo_salesorder.
        " assistance class: zcl_zsd_salesorder ; write FM: BAPI_SALESORDER_CONFIRMDELVRY
        " TODO bind it_parameter -> adapter params
        " lo_salesorder->zif_zsd_salesorder~salesorder_confirmdelvry( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'SalesOrderSimulate'.
        CREATE OBJECT lo_salesorder.
        " assistance class: zcl_zsd_salesorder ; write FM: BAPI_SALESORDER_SIMULATE
        " TODO bind it_parameter -> adapter params
        " lo_salesorder->zif_zsd_salesorder~salesorder_simulate( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'QuotationCreate'.
        CREATE OBJECT lo_quotation.
        " assistance class: zcl_zsd_quotation ; write FM: BAPI_QUOTATION_CREATEFROMDATA2
        " TODO bind it_parameter -> adapter params
        " lo_quotation->zif_zsd_quotation~quotation_createfromdata2( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'QuotationChange'.
        CREATE OBJECT lo_quotation.
        " assistance class: zcl_zsd_quotation ; write FM: BAPI_QUOTATION_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_quotation->zif_zsd_quotation~quotation_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DeliveryCreateFromSales'.
        CREATE OBJECT lo_delivery.
        " assistance class: zcl_zsd_delivery ; write FM: BAPI_OUTB_DELIVERY_CREATE_SLS
        " TODO bind it_parameter -> adapter params
        " lo_delivery->zif_zsd_delivery~outb_delivery_create_sls( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DeliveryCreateFromSto'.
        CREATE OBJECT lo_delivery.
        " assistance class: zcl_zsd_delivery ; write FM: BAPI_OUTB_DELIVERY_CREATE_STO
        " TODO bind it_parameter -> adapter params
        " lo_delivery->zif_zsd_delivery~outb_delivery_create_sto( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DeliveryChange'.
        CREATE OBJECT lo_delivery.
        " assistance class: zcl_zsd_delivery ; write FM: BAPI_OUTB_DELIVERY_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_delivery->zif_zsd_delivery~outb_delivery_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DeliveryConfirm'.
        CREATE OBJECT lo_delivery.
        " assistance class: zcl_zsd_delivery ; write FM: BAPI_OUTB_DELIVERY_CONFIRM_DEC
        " TODO bind it_parameter -> adapter params
        " lo_delivery->zif_zsd_delivery~outb_delivery_confirm_dec( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DeliverySplit'.
        CREATE OBJECT lo_delivery.
        " assistance class: zcl_zsd_delivery ; write FM: BAPI_OUTB_DELIVERY_SPLIT_DEC
        " TODO bind it_parameter -> adapter params
        " lo_delivery->zif_zsd_delivery~outb_delivery_split_dec( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BillingCreate'.
        CREATE OBJECT lo_billing.
        " assistance class: zcl_zsd_billing ; write FM: BAPI_BILLINGDOC_CREATEMULTIPLE
        " TODO bind it_parameter -> adapter params
        " lo_billing->zif_zsd_billing~billingdoc_createmultiple( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BillingCancel'.
        CREATE OBJECT lo_billing.
        " assistance class: zcl_zsd_billing ; write FM: BAPI_BILLINGDOC_CANCEL1
        " TODO bind it_parameter -> adapter params
        " lo_billing->zif_zsd_billing~billingdoc_cancel1( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'CustomerCreate'.
        CREATE OBJECT lo_customer.
        " assistance class: zcl_zsd_customer ; write FM: BAPI_CUSTOMER_CREATEFROMDATA1
        " TODO bind it_parameter -> adapter params
        " lo_customer->zif_zsd_customer~customer_createfromdata1( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'CustomerChange'.
        CREATE OBJECT lo_customer.
        " assistance class: zcl_zsd_customer ; write FM: BAPI_CUSTOMER_CHANGEFROMDATA1
        " TODO bind it_parameter -> adapter params
        " lo_customer->zif_zsd_customer~customer_changefromdata1( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
