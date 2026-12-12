---
title: "ADR-007 — Load pattern: full load, no delete detection"
order: 37
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 2.ffa704
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADR-007 — Load pattern: full load, no delete detection

This decision record says what was decided about the load pattern, why, and what follows from it.

- **Status:** Accepted
- **Kind:** load pattern

## Context

Each source table gets the cheapest load mode its catalog facts prove safe.

## Decision

134 tables load this way; the generator recorded the evidence for each.

## Consequences

A table changes pattern when its evidence changes (a trigger appears or disappears); the plan records it.

## Evidence

| Table | Evidence | Notes |
|---|---|---|
| [ADEMPIERE.AD_ALERT](../../source/data-model/ad/ad_alert.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md) | about 0 rows |  |
| [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_CLIENT](../../source/data-model/ad/ad_client.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_COLUMN](../../source/data-model/ad/ad_column.md) | about 26006 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | about 26006 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | about 2156 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | about 5923 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_FIELD](../../source/data-model/ad/ad_field.md) | about 20951 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | about 20951 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | about 134 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | about 198 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | about 76 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_MENU](../../source/data-model/ad/ad_menu.md) | about 808 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | about 808 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_MESSAGE](../../source/data-model/ad/ad_message.md) | operator (ops-test: small dictionary table) changed: load in full | the proposal said: update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212); the proposal said: an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it; the proposal said: deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| [ADEMPIERE.AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | about 1211 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_NOTE](../../source/data-model/ad/ad_note.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | about 10 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | about 17 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | about 92 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | about 2737 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | about 2737 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | about 92 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS](../../source/data-model/ad/ad_process.md) | about 472 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | about 1297 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | about 1187 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | about 1187 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | about 1438 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_SESSION](../../source/data-model/ad/ad_session.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_SYSTEM](../../source/data-model/ad/ad_system.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TABLE](../../source/data-model/ad/ad_table.md) | about 1056 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | about 0 rows | UPDATED is kept by the application, but without a primary key deletes could not be found: loaded in full |
| [ADEMPIERE.AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | about 1056 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | about 1137 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | about 406 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | about 809 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | about 24 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_USER](../../source/data-model/ad/ad_user.md) | about 9 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | about 11 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | about 262 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | about 207 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | about 262 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | about 1266 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | about 447 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | about 58 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | about 177 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.A_DEPRECIATION_EXP](../../source/data-model/a/a_depreciation_exp.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.A_DEPRECIATION_WORKFILE](../../source/data-model/a/a_depreciation_workfile.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.A_FUNDINGMODE_ACCT](../../source/data-model/a/a_fundingmode_acct.md) | about 0 rows | UPDATED is kept by the application, but without a primary key deletes could not be found: loaded in full |
| [ADEMPIERE.CREATE$JAVA$LOB$TABLE](../../source/tables/adempiere.create-java-lob-table.md) | about 8 rows |  |
| [ADEMPIERE.C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | about 12 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKACCOUNTDOC](../../source/data-model/c/c_bankaccountdoc.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/data-model/c/c_bankaccount_acct.md) | about 6 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKSTATEMENT](../../source/data-model/c/c_bankstatement.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKSTATEMENTLINE](../../source/data-model/c/c_bankstatementline.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BPARTNER_PRODUCT](../../source/data-model/c/c_bpartner_product.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_CUSTOMER_ACCT](../../source/data-model/c/c_bp_customer_acct.md) | about 36 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_GROUP_ACCT](../../source/data-model/c/c_bp_group_acct.md) | about 6 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_VENDOR_ACCT](../../source/data-model/c/c_bp_vendor_acct.md) | about 36 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_WITHHOLDING](../../source/data-model/c/c_bp_withholding.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASH](../../source/data-model/c/c_cash.md) | about 3 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASHBOOK_ACCT](../../source/data-model/c/c_cashbook_acct.md) | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASHLINE](../../source/data-model/c/c_cashline.md) | about 5 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASHPLAN](../../source/data-model/c/c_cashplan.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CHARGE_ACCT](../../source/data-model/c/c_charge_acct.md) | about 6 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_DEPOSITBATCH](../../source/data-model/c/c_depositbatch.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/data-model/c/c_dunningrunentry.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICE](../../source/data-model/c/c_invoice.md) | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICEBATCH](../../source/data-model/c/c_invoicebatch.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICEBATCHLINE](../../source/data-model/c/c_invoicebatchline.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICELINE](../../source/data-model/c/c_invoiceline.md) | about 24 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICETAX](../../source/data-model/c/c_invoicetax.md) | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ORDER](../../source/data-model/c/c_order.md) | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ORDERLINE](../../source/data-model/c/c_orderline.md) | about 27 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ORDERTAX](../../source/data-model/c/c_ordertax.md) | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PAYMENT](../../source/data-model/c/c_payment.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PAYSELECTION](../../source/data-model/c/c_payselection.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECT](../../source/data-model/c/c_project.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECTPHASE](../../source/data-model/c/c_projectphase.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECTTASK](../../source/data-model/c/c_projecttask.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECT_ACCT](../../source/data-model/c/c_project_acct.md) | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_TAX_ACCT](../../source/data-model/c/c_tax_acct.md) | about 12 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) | about 157 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.DBREPLICASYNCVERIFIER](../../source/data-model/other/dbreplicasyncverifier.md) | about 1 rows |  |
| [ADEMPIERE.DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.FACT_ACCT](../../source/data-model/fact/fact_acct.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | about 0 rows | UPDATED is kept by the application, but without a primary key deletes could not be found: loaded in full |
| [ADEMPIERE.FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.JAVA$CLASS$MD5$TABLE](../../source/tables/adempiere.java-class-md5-table.md) | about 9 rows |  |
| [ADEMPIERE.MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md) | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_COSTELEMENT](../../source/data-model/m/m_costelement.md) | about 9 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_DISTRIBUTIONLIST](../../source/data-model/m/m_distributionlist.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_DISTRIBUTIONLISTLINE](../../source/data-model/m/m_distributionlistline.md) | about 3 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../../source/data-model/m/m_distributionrunline.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_INOUTLINE](../../source/data-model/m/m_inoutline.md) | about 27 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_INVENTORYLINE](../../source/data-model/m/m_inventoryline.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_LOCATOR](../../source/data-model/m/m_locator.md) | about 11 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_MOVEMENT](../../source/data-model/m/m_movement.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT](../../source/data-model/m/m_product.md) | about 55 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT_ACCT](../../source/data-model/m/m_product_acct.md) | about 110 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/data-model/m/m_product_category_acct.md) | about 28 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT_PO](../../source/data-model/m/m_product_po.md) | about 29 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_REPLENISH](../../source/data-model/m/m_replenish.md) | about 19 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_REQUISITION](../../source/data-model/m/m_requisition.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_RMA](../../source/data-model/m/m_rma.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_RMALINE](../../source/data-model/m/m_rmaline.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_STORAGEONHAND](../../source/data-model/m/m_storageonhand.md) | about 20 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_STORAGERESERVATION](../../source/data-model/m/m_storagereservation.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) | about 11 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/data-model/m/m_warehouse_acct.md) | about 22 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.R_STATUS](../../source/data-model/r/r_status.md) | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.TEST](../../source/data-model/other/test.md) | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.TESTUU](../../source/data-model/other/testuu.md) | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.T_REPORT](../../source/tables/adempiere.t_report.md) | about 0 rows |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="adr-007-alternatives" -->
<!-- The options considered and why they were not taken. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="adr-007-rationale" -->
<!-- Why this option: the forces that decided it. -->
<!-- /ekos:manual -->
