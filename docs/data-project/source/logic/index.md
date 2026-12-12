---
title: "Logic"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.7ae7bd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logic

153 routine(s); a name defined in the database and in files is shown once, the database's first.

| routine | language | origin | fidelity | reads | writes |
|---|---|---|---|---|---|
| [acctBalance](../../source/logic/acctbalance.md) | plpgsql | file | statements | c_elementvalue |  |
| [addDays](../../source/logic/adddays.md) | plsql | file | statements |  |  |
| [add_missing_translations](../../source/logic/add_missing_translations.md) | plpgsql | file | statements | ad_column, ad_table |  |
| [add_months](../../source/logic/add_months.md) | plpgsql | file | statements |  |  |
| [adempiere.acctbalance](../../source/logic/adempiere.acctbalance.md) | plpgsql | live | statements | c_elementvalue |  |
| [adempiere.adddays](../../source/logic/adempiere.adddays.md) | plpgsql | live | statements |  |  |
| [adempiere.add_missing_translations](../../source/logic/adempiere.add_missing_translations.md) | plpgsql | live | statements | ad_column, ad_table |  |
| [adempiere.add_months](../../source/logic/adempiere.add_months.md) | plpgsql | live | statements |  |  |
| [adempiere.altercolumn](../../source/logic/adempiere.altercolumn.md) | plpgsql | live | statements | information_schema.role_table_grants, pg_attribute, pg_class, pg_depend, pg_namespace, pg_rewrite, pg_type |  |
| [adempiere.bompricelimit](../../source/logic/adempiere.bompricelimit.md) | plpgsql | live | statements | m_product, m_product_bom, m_productprice |  |
| [adempiere.bompricelist](../../source/logic/adempiere.bompricelist.md) | plpgsql | live | statements | m_product, m_product_bom, m_productprice |  |
| [adempiere.bompricestd](../../source/logic/adempiere.bompricestd.md) | plpgsql | live | statements | m_product, m_product_bom, m_productprice |  |
| [adempiere.bomqtyavailable](../../source/logic/adempiere.bomqtyavailable.md) | plpgsql | live | statements |  |  |
| [adempiere.bomqtyonhand](../../source/logic/adempiere.bomqtyonhand.md) | plpgsql | live | statements | c_uom, m_locator, m_product, m_product_bom, m_storageonhand |  |
| [adempiere.bomqtyonhandforreservation](../../source/logic/adempiere.bomqtyonhandforreservation.md) | plpgsql | live | statements | c_uom, m_locator, m_locatortype, m_product, m_product_bom, m_storageonhand |  |
| [adempiere.bomqtyordered](../../source/logic/adempiere.bomqtyordered.md) | plpgsql | live | statements | c_uom, m_locator, m_product, m_product_bom, m_storagereservation |  |
| [adempiere.bomqtyreserved](../../source/logic/adempiere.bomqtyreserved.md) | plpgsql | live | statements | c_uom, m_locator, m_product, m_product_bom, m_storagereservation |  |
| [adempiere.bpartnerremitlocation](../../source/logic/adempiere.bpartnerremitlocation.md) | plpgsql | live | statements | c_bpartner_location |  |
| [adempiere.charat](../../source/logic/adempiere.charat.md) | plpgsql | live | statements |  |  |
| [adempiere.currencybase](../../source/logic/adempiere.currencybase.md) | plpgsql | live | statements | ad_clientinfo, c_acctschema |  |
| [adempiere.currencyconvert](../../source/logic/adempiere.currencyconvert.md) | plpgsql | live | statements |  |  |
| [adempiere.currencyconvertinvoice](../../source/logic/adempiere.currencyconvertinvoice.md) | plpgsql | live | statements | ad_clientinfo, c_acctschema, c_invoice |  |
| [adempiere.currencyconvertpayment](../../source/logic/adempiere.currencyconvertpayment.md) | plpgsql | live | statements | ad_clientinfo, c_acctschema, c_payment_v |  |
| [adempiere.currencyrate](../../source/logic/adempiere.currencyrate.md) | plpgsql | live | statements | c_conversion_rate, c_conversiontype, c_currency |  |
| [adempiere.currencyround](../../source/logic/adempiere.currencyround.md) | plpgsql | live | statements | c_currency |  |
| [adempiere.daysbetween](../../source/logic/adempiere.daysbetween.md) | plpgsql | live | statements |  |  |
| [adempiere.documentno](../../source/logic/adempiere.documentno.md) | plpgsql | live | statements | c_order, dd_order, m_forecast, m_requisition, pp_mrp, pp_order |  |
| [adempiere.firstof](../../source/logic/adempiere.firstof.md) | plpgsql | live | statements |  |  |
| [adempiere.forbid_multiple_rows_in_dbreplicasyncverifier](../../source/logic/adempiere.forbid_multiple_rows_in_dbreplicasyncverifier.md) | plpgsql | live | statements | dbreplicasyncverifier |  |
| [adempiere.generate_uuid](../../source/logic/adempiere.generate_uuid.md) | plpgsql | live | statements |  |  |
| [adempiere.get1099bucket](../../source/logic/adempiere.get1099bucket.md) | plpgsql | live | statements | c_1099box, c_doctype, c_invoice, c_invoiceline |  |
| [adempiere.getdate](../../source/logic/adempiere.getdate.md) | plpgsql | live | statements |  |  |
| [adempiere.get_sysconfig](../../source/logic/adempiere.get_sysconfig.md) | plpgsql | live | statements | ad_sysconfig |  |
| [adempiere.instr](../../source/logic/adempiere.instr.md) | plpgsql | live | statements |  |  |
| [adempiere.invoicediscount](../../source/logic/adempiere.invoicediscount.md) | plpgsql | live | statements | ad_clientinfo, c_invoice, c_invoicepayschedule |  |
| [adempiere.invoiceopen](../../source/logic/adempiere.invoiceopen.md) | plpgsql | live | statements | c_allocationhdr, c_allocationline, c_currency, c_invoice_v, c_invoicepayschedule |  |
| [adempiere.invoiceopentodate](../../source/logic/adempiere.invoiceopentodate.md) | plpgsql | live | statements | c_allocationhdr, c_allocationline, c_currency, c_invoice_v, c_invoicepayschedule |  |
| [adempiere.invoicepaid](../../source/logic/adempiere.invoicepaid.md) | plpgsql | live | statements | c_allocationhdr, c_allocationline, c_currency |  |
| [adempiere.invoicepaidtodate](../../source/logic/adempiere.invoicepaidtodate.md) | plpgsql | live | statements | c_allocationhdr, c_allocationline, c_currency |  |
| [adempiere.invoicewriteoff](../../source/logic/adempiere.invoicewriteoff.md) | plpgsql | live | statements | c_invoice |  |
| [adempiere.isintersectcsv](../../source/logic/adempiere.isintersectcsv.md) | plpgsql | live | statements |  |  |
| [adempiere.ismemberofacctschema](../../source/logic/adempiere.ismemberofacctschema.md) | plpgsql | live | statements | ad_org, ad_tree, ad_treenode, c_acctschema |  |
| [adempiere.migr_fix_payment_cashline](../../source/logic/adempiere.migr_fix_payment_cashline.md) | plpgsql | live | statements | c_cash, c_cashline, c_payment | c_cashline |
| [adempiere.nextbusinessday](../../source/logic/adempiere.nextbusinessday.md) | plpgsql | live | statements | ad_client, ad_language, c_country, c_nonbusinessday |  |
| [adempiere.nextid](../../source/logic/adempiere.nextid.md) | plpgsql | live | statements | ad_sequence | ad_sequence |
| [adempiere.nextidfunc](../../source/logic/adempiere.nextidfunc.md) | plpgsql | live | statements |  |  |
| [adempiere.nvl](../../source/logic/adempiere.nvl.md) | plpgsql | live | statements |  |  |
| [adempiere.paymentallocated](../../source/logic/adempiere.paymentallocated.md) | plpgsql | live | statements | c_allocationhdr, c_allocationline, c_currency, c_payment |  |
| [adempiere.paymentavailable](../../source/logic/adempiere.paymentavailable.md) | plpgsql | live | statements | c_allocationhdr, c_allocationline, c_currency, c_payment, c_payment_v |  |
| [adempiere.paymenttermdiscount](../../source/logic/adempiere.paymenttermdiscount.md) | plpgsql | live | statements | ad_clientinfo, c_acctschema, c_currency, c_paymentterm |  |
| [adempiere.paymenttermduedate](../../source/logic/adempiere.paymenttermduedate.md) | plpgsql | live | statements | c_paymentterm |  |
| [adempiere.paymenttermduedays](../../source/logic/adempiere.paymenttermduedays.md) | plpgsql | live | statements | c_paymentterm |  |
| [adempiere.prodqtyordered](../../source/logic/adempiere.prodqtyordered.md) | plpgsql | live | statements | c_uom, m_locator, m_product, m_productionline |  |
| [adempiere.prodqtyreserved](../../source/logic/adempiere.prodqtyreserved.md) | plpgsql | live | statements | c_uom, m_locator, m_product, m_productionline |  |
| [adempiere.productattribute](../../source/logic/adempiere.productattribute.md) | plpgsql | live | statements | m_attribute, m_attributeinstance, m_attributeset, m_attributesetinstance |  |
| [adempiere.register_migration_script](../../source/logic/adempiere.register_migration_script.md) | plpgsql | live | statements | ad_migrationscript, ad_system | ad_migrationscript, ad_system |
| [adempiere.role_access_update](../../source/logic/adempiere.role_access_update.md) | plpgsql | live | statements | ad_role | ad_document_action_access, ad_form_access, ad_infowindow_access, ad_process_access, ad_window_access, ad_workflow_access |
| [adempiere.round](../../source/logic/adempiere.round.md) | plpgsql | live | statements |  |  |
| [adempiere.subtractdays](../../source/logic/adempiere.subtractdays.md) | plpgsql | live | statements |  |  |
| [adempiere.torecordid](../../source/logic/adempiere.torecordid.md) | plpgsql | live | statements | ad_column, ad_table |  |
| [adempiere.trunc](../../source/logic/adempiere.trunc.md) | plpgsql | live | statements |  |  |
| [adempiere.update_sequences](../../source/logic/adempiere.update_sequences.md) | plpgsql | live | statements | ad_column, ad_table |  |
| [adempiere.uuid_generate_v1](../../source/logic/adempiere.uuid_generate_v1.md) | c | live | signature |  |  |
| [adempiere.uuid_generate_v1mc](../../source/logic/adempiere.uuid_generate_v1mc.md) | c | live | signature |  |  |
| [adempiere.uuid_generate_v3](../../source/logic/adempiere.uuid_generate_v3.md) | c | live | signature |  |  |
| [adempiere.uuid_generate_v4](../../source/logic/adempiere.uuid_generate_v4.md) | c | live | signature |  |  |
| [adempiere.uuid_generate_v5](../../source/logic/adempiere.uuid_generate_v5.md) | c | live | signature |  |  |
| [adempiere.uuid_nil](../../source/logic/adempiere.uuid_nil.md) | c | live | signature |  |  |
| [adempiere.uuid_ns_dns](../../source/logic/adempiere.uuid_ns_dns.md) | c | live | signature |  |  |
| [adempiere.uuid_ns_oid](../../source/logic/adempiere.uuid_ns_oid.md) | c | live | signature |  |  |
| [adempiere.uuid_ns_url](../../source/logic/adempiere.uuid_ns_url.md) | c | live | signature |  |  |
| [adempiere.uuid_ns_x500](../../source/logic/adempiere.uuid_ns_x500.md) | c | live | signature |  |  |
| [AD_Column_Sync](../../source/logic/ad_column_sync.md) | plsql | file | partial | ad_column, ad_table, user_tab_columns, user_tables | ad_pinstance |
| [AD_Sequence_Doc](../../source/logic/ad_sequence_doc.md) | plsql | file | statements |  | ad_sequence |
| [AD_Sequence_DocType](../../source/logic/ad_sequence_doctype.md) | plsql | file | statements | c_doctype | ad_sequence |
| [AD_Sequence_Next](../../source/logic/ad_sequence_next.md) | plsql | file | statements |  | ad_sequence |
| [AD_Synchronize](../../source/logic/ad_synchronize.md) | plsql | file | statements | ad_client, ad_column, ad_element, ad_element_trl, ad_field, ad_form, ad_form_trl, ad_language, ad_menu, ad_printformat, ad_printformatitem, ad_process, ad_process_para, ad_process_trl, ad_tab, ad_table, ad_task, ad_task_trl, ad_wf_node, ad_window, ad_window_trl, ad_workflow, ad_workflow_trl | ad_column, ad_column_trl, ad_element, ad_element_trl, ad_field, ad_field_trl, ad_menu, ad_menu_trl, ad_pinstance, ad_printformatitem, ad_printformatitem_trl, ad_process_para, ad_process_para_trl, ad_table, ad_table_trl, ad_wf_node, ad_wf_node_trl |
| [altercolumn](../../source/logic/altercolumn.md) | plpgsql | file | statements | pg_attribute, pg_class, pg_depend, pg_rewrite, pg_type |  |
| [asu_get1099bucket](../../source/logic/asu_get1099bucket.md) | plpgsql | file | statements | asu_1099box, c_doctype, c_invoice, c_invoiceline |  |
| [BOMPRICELIMIT](../../source/logic/bompricelimit.md) | plsql | file | statements | m_productprice |  |
| [BOMPRICELIST](../../source/logic/bompricelist.md) | plsql | file | statements | m_productprice |  |
| [Bompricestd](../../source/logic/bompricestd.md) | plsql | file | statements | m_productprice |  |
| [bomqtyavailable](../../source/logic/bomqtyavailable.md) | plpgsql | file | statements |  |  |
| [bomQtyAvailableASI](../../source/logic/bomqtyavailableasi.md) | plpgsql | file | statements |  |  |
| [Bomqtyonhand](../../source/logic/bomqtyonhand.md) | plpgsql | file | statements | c_uom, m_locator, m_product, m_storage, pp_product_bom, pp_product_bomline |  |
| [BomqtyonhandASI](../../source/logic/bomqtyonhandasi.md) | plpgsql | file | statements | c_uom, m_locator, m_product, m_storage, pp_product_bom, pp_product_bomline |  |
| [BOMQTYONHANDFORRESERVATION](../../source/logic/bomqtyonhandforreservation.md) | plsql | file | statements | c_uom, m_locator, m_locatortype, m_product, m_storageonhand |  |
| [Bomqtyordered](../../source/logic/bomqtyordered.md) | plsql | file | statements | c_uom, m_locator, m_product, m_storage |  |
| [BomqtyorderedASI](../../source/logic/bomqtyorderedasi.md) | plsql | file | statements | c_uom, m_locator, m_product, m_storage |  |
| [bomqtyreserved](../../source/logic/bomqtyreserved.md) | plpgsql | file | statements | c_uom, m_locator, m_product, m_product_bom, m_storagereservation |  |
| [BomqtyreservedASI](../../source/logic/bomqtyreservedasi.md) | plsql | file | statements | c_uom, m_locator, m_product, m_storage |  |
| [bpartnerRemitLocation](../../source/logic/bpartnerremitlocation.md) | plpgsql | file | statements | c_bpartner_location |  |
| [charAt](../../source/logic/charat.md) | plpgsql | file | statements |  |  |
| [Cleanup](../../source/logic/cleanup.md) | plsql | file | statements |  | ad_find, ad_pinstance |
| [currencyBase](../../source/logic/currencybase.md) | plpgsql | file | statements | ad_clientinfo, c_acctschema |  |
| [currencyConvert](../../source/logic/currencyconvert.md) | plpgsql | file | statements |  |  |
| [currencyConvertInvoice](../../source/logic/currencyconvertinvoice.md) | plpgsql | file | statements | ad_clientinfo, c_acctschema, c_invoice |  |
| [currencyConvertPayment](../../source/logic/currencyconvertpayment.md) | plpgsql | file | statements | ad_clientinfo, c_acctschema, c_payment |  |
| [currencyRate](../../source/logic/currencyrate.md) | plpgsql | file | statements | c_conversion_rate, c_conversiontype, c_currency |  |
| [currencyRound](../../source/logic/currencyround.md) | plpgsql | file | statements | c_currency |  |
| [C_ORDER_DRILLDOWN](../../source/logic/c_order_drilldown.md) | plsql | file | statements |  | ad_pinstance, t_spool |
| [daysBetween](../../source/logic/daysbetween.md) | plsql | file | statements |  |  |
| [DBA_AfterImport](../../source/logic/dba_afterimport.md) | plsql | file | statements | user_tables |  |
| [DBA_Cleanup](../../source/logic/dba_cleanup.md) | plsql | file | statements | ad_table, user_tab_cols, user_tables |  |
| [DBA_ConstraintCmd](../../source/logic/dba_constraintcmd.md) | plsql | file | statements | user_cons_columns, user_constraints |  |
| [DBA_DisplayType](../../source/logic/dba_displaytype.md) | plsql | file | statements |  |  |
| [DBA_Recompile](../../source/logic/dba_recompile.md) | plsql | file | statements | user_objects | ad_pinstance |
| [delete_ad_archive_binary](../../source/logic/delete_ad_archive_binary.md) | plpgsql | file | statements |  |  |
| [delete_ad_attachment_binary](../../source/logic/delete_ad_attachment_binary.md) | plpgsql | file | statements |  |  |
| [delete_ad_image_binary](../../source/logic/delete_ad_image_binary.md) | plpgsql | file | statements |  |  |
| [documentNo](../../source/logic/documentno.md) | java | file | signature |  |  |
| [Fact_Acct_Balance_Update](../../source/logic/fact_acct_balance_update.md) | plsql | file | statements | fact_acct | fact_acct_balance |
| [firstOf](../../source/logic/firstof.md) | plpgsql | file | statements |  |  |
| [forbid_multiple_rows_in_dbreplicasyncverifier](../../source/logic/forbid_multiple_rows_in_dbreplicasyncverifier.md) | plpgsql | file | statements | dbreplicasyncverifier |  |
| [generate_insert_asAUTHIDCURRENT_USERASdbsourceVARCHAR2](../../source/logic/generate_insert_asauthidcurrent_userasdbsourcevarchar2.md) | plpgsql | file | signature |  |  |
| [Generate_UUID](../../source/logic/generate_uuid.md) | plpgsql | file | statements |  |  |
| [get1099bucket](../../source/logic/get1099bucket.md) | plpgsql | file | statements | c_1099box, c_doctype, c_invoice, c_invoiceline |  |
| [getdate](../../source/logic/getdate.md) | plsql | file | statements |  |  |
| [get_Sysconfig](../../source/logic/get_sysconfig.md) | plpgsql | file | statements | ad_sysconfig |  |
| [instr](../../source/logic/instr.md) | plpgsql | file | statements |  |  |
| [invoiceDiscount](../../source/logic/invoicediscount.md) | plpgsql | file | statements | ad_clientinfo, c_invoice, c_invoicepayschedule |  |
| [invoiceOpen](../../source/logic/invoiceopen.md) | plpgsql | file | statements | c_allocationhdr, c_allocationline, c_invoice_v, c_invoicepayschedule |  |
| [InvoiceopenToDate](../../source/logic/invoiceopentodate.md) | plpgsql | file | statements | c_allocationhdr, c_allocationline, c_currency, c_invoice_v, c_invoicepayschedule |  |
| [invoicePaid](../../source/logic/invoicepaid.md) | plpgsql | file | statements | c_allocationhdr, c_allocationline, c_currency |  |
| [InvoicepaidToDate](../../source/logic/invoicepaidtodate.md) | plpgsql | file | statements | c_allocationhdr, c_allocationline, c_currency |  |
| [invoiceWriteOff](../../source/logic/invoicewriteoff.md) | plsql | file | statements | c_invoice |  |
| [isintersectcsv](../../source/logic/isintersectcsv.md) | plpgsql | file | statements |  |  |
| [IsMemberOfAcctSchema](../../source/logic/ismemberofacctschema.md) | plsql | file | statements | ad_org, ad_tree, ad_treenode, c_acctschema |  |
| [migr_fix_payment_cashline](../../source/logic/migr_fix_payment_cashline.md) | plpgsql | file | statements | c_cash, c_cashline, c_payment | c_cashline |
| [M_PriceList_Create](../../source/logic/m_pricelist_create.md) | plpgsql | file | signature |  |  |
| [M_Product_BOM_Check](../../source/logic/m_product_bom_check.md) | plpgsql | file | signature |  |  |
| [M_Product_Delete](../../source/logic/m_product_delete.md) | plsql | file | statements | m_product |  |
| [nextBusinessDay](../../source/logic/nextbusinessday.md) | plsql | file | statements | ad_client, ad_language, c_country, dual |  |
| [nextid](../../source/logic/nextid.md) | plpgsql | file | statements | ad_sequence | ad_sequence |
| [NextIDByYear](../../source/logic/nextidbyyear.md) | plsql | file | statements | ad_sequence_no | ad_sequence_no |
| [nextidfunc](../../source/logic/nextidfunc.md) | plpgsql | file | statements |  |  |
| [nvl](../../source/logic/nvl.md) | plpgsql | file | statements |  |  |
| [paymentAllocated](../../source/logic/paymentallocated.md) | plsql | file | statements | c_currency, c_payment, dual |  |
| [paymentAvailable](../../source/logic/paymentavailable.md) | plsql | file | statements | c_payment, c_payment_v |  |
| [paymentTermDiscount](../../source/logic/paymenttermdiscount.md) | plsql | file | statements | ad_clientinfo, c_acctschema, c_currency, c_paymentterm, dual |  |
| [paymenttermduedate](../../source/logic/paymenttermduedate.md) | plpgsql | file | statements | c_paymentterm |  |
| [paymentTermDueDays](../../source/logic/paymenttermduedays.md) | plpgsql | file | signature |  |  |
| [prodqtyordered](../../source/logic/prodqtyordered.md) | plsql | file | statements | c_uom, m_locator, m_product, m_productionline |  |
| [prodqtyreserved](../../source/logic/prodqtyreserved.md) | plpgsql | file | statements | c_uom, m_locator, m_product, m_productionline |  |
| [ProductAttribute](../../source/logic/productattribute.md) | plpgsql | file | statements | m_attribute, m_attributeinstance, m_attributeset, m_attributesetinstance |  |
| [register_migration_script](../../source/logic/register_migration_script.md) | plpgsql | file | statements | ad_migrationscript, ad_system | ad_migrationscript, ad_system |
| [role_access_update](../../source/logic/role_access_update.md) | plpgsql | file | statements | ad_role | ad_document_action_access, ad_form_access, ad_infowindow_access, ad_process_access, ad_window_access, ad_workflow_access |
| [round](../../source/logic/round.md) | plpgsql | file | statements |  |  |
| [subtractdays](../../source/logic/subtractdays.md) | plpgsql | file | statements |  |  |
| [torecordid](../../source/logic/torecordid.md) | plpgsql | file | statements | ad_column, ad_table |  |
| [toTableOfVarchar2](../../source/logic/totableofvarchar2.md) | plsql | file | statements |  |  |
| [trunc](../../source/logic/trunc.md) | plpgsql | file | statements |  |  |
| [update_sequences](../../source/logic/update_sequences.md) | plpgsql | file | statements | ad_column, ad_table |  |
