---
title: "ADR-007 — Load pattern: full load, no delete detection"
order: 37
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 1.358eaa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADR-007 — Load pattern: full load, no delete detection

- **Status:** Accepted
- **Kind:** load pattern

## Context

Each source table gets the cheapest load mode its catalog facts prove safe.

## Decision

134 tables load this way; the generator recorded the evidence for each.

## Alternatives

<!-- ekos:manual id="adr-007-alternatives" -->
_The options considered and why they were not taken._
<!-- /ekos:manual -->

## Rationale

<!-- ekos:manual id="adr-007-rationale" -->
_Why this option: the forces that decided it._
<!-- /ekos:manual -->

## Consequences

A table changes pattern when its evidence changes (a trigger appears or disappears); the plan records it.

## Evidence

| Table | Watermark | Evidence | Notes |
|---|---|---|---|
| [ADEMPIERE.AD_ALERT](../../source/tables/adempiere.ad_alert.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_ATTRIBUTE_VALUE](../../source/tables/adempiere.ad_attribute_value.md) |  | about 0 rows |  |
| [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../../source/tables/adempiere.ad_authorizationaccount.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) |  | about 26006 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_COLUMN_TRL](../../source/tables/adempiere.ad_column_trl.md) |  | about 26006 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_CTXHELPMSG_TRL](../../source/tables/adempiere.ad_ctxhelpmsg_trl.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS](../../source/tables/adempiere.ad_document_action_access.md) |  | about 2156 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_ELEMENT_TRL](../../source/tables/adempiere.ad_element_trl.md) |  | about 5923 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_FIELD](../../source/tables/adempiere.ad_field.md) |  | about 20951 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_FIELD_TRL](../../source/tables/adempiere.ad_field_trl.md) |  | about 20951 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_FORM_ACCESS](../../source/tables/adempiere.ad_form_access.md) |  | about 134 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md) |  | about 198 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_INFOWINDOW_ACCESS](../../source/tables/adempiere.ad_infowindow_access.md) |  | about 76 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_MENU](../../source/tables/adempiere.ad_menu.md) |  | about 808 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_MENU_TRL](../../source/tables/adempiere.ad_menu_trl.md) |  | about 808 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_MESSAGE](../../source/tables/adempiere.ad_message.md) |  | operator (ops-test: small dictionary table) changed: load in full | the proposal said: update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212); the proposal said: an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it; the proposal said: deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| [ADEMPIERE.AD_MIGRATIONSCRIPT](../../source/tables/adempiere.ad_migrationscript.md) |  | about 1211 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_NOTE](../../source/tables/adempiere.ad_note.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md) |  | about 10 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PACKAGE_IMP](../../source/tables/adempiere.ad_package_imp.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PACKAGE_UUID_MAP](../../source/tables/adempiere.ad_package_uuid_map.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PINSTANCE](../../source/tables/adempiere.ad_pinstance.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PREFERENCE](../../source/tables/adempiere.ad_preference.md) |  | about 17 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) |  | about 92 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) |  | about 2737 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMATITEM_TRL](../../source/tables/adempiere.ad_printformatitem_trl.md) |  | about 2737 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PRINTFORMAT_TRL](../../source/tables/adempiere.ad_printformat_trl.md) |  | about 92 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) |  | about 472 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS_ACCESS](../../source/tables/adempiere.ad_process_access.md) |  | about 1297 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md) |  | about 1187 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_PROCESS_PARA_TRL](../../source/tables/adempiere.ad_process_para_trl.md) |  | about 1187 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_SEQUENCE](../../source/tables/adempiere.ad_sequence.md) |  | about 1438 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_SESSION](../../source/tables/adempiere.ad_session.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_SYSTEM](../../source/tables/adempiere.ad_system.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) |  | about 1056 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TABLEVALRULE](../../source/tables/adempiere.ad_tablevalrule.md) |  | about 0 rows | UPDATED is kept by the application, but without a primary key deletes could not be found: loaded in full |
| [ADEMPIERE.AD_TABLE_TRL](../../source/tables/adempiere.ad_table_trl.md) |  | about 1056 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TAB_TRL](../../source/tables/adempiere.ad_tab_trl.md) |  | about 1137 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TREENODE](../../source/tables/adempiere.ad_treenode.md) |  | about 406 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TREENODEMM](../../source/tables/adempiere.ad_treenodemm.md) |  | about 809 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_TREE_FAVORITE_NODE](../../source/tables/adempiere.ad_tree_favorite_node.md) |  | about 24 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) |  | about 9 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_USER_ROLES](../../source/tables/adempiere.ad_user_roles.md) |  | about 11 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NEXTCONDITION](../../source/tables/adempiere.ad_wf_nextcondition.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) |  | about 262 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODENEXT](../../source/tables/adempiere.ad_wf_nodenext.md) |  | about 207 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODE_PARA](../../source/tables/adempiere.ad_wf_node_para.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WF_NODE_TRL](../../source/tables/adempiere.ad_wf_node_trl.md) |  | about 262 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WINDOW_ACCESS](../../source/tables/adempiere.ad_window_access.md) |  | about 1266 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WINDOW_TRL](../../source/tables/adempiere.ad_window_trl.md) |  | about 447 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) |  | about 58 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.AD_WORKFLOW_ACCESS](../../source/tables/adempiere.ad_workflow_access.md) |  | about 177 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.A_DEPRECIATION_EXP](../../source/tables/adempiere.a_depreciation_exp.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.A_DEPRECIATION_WORKFILE](../../source/tables/adempiere.a_depreciation_workfile.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.A_FUNDINGMODE_ACCT](../../source/tables/adempiere.a_fundingmode_acct.md) |  | about 0 rows | UPDATED is kept by the application, but without a primary key deletes could not be found: loaded in full |
| [ADEMPIERE.CREATE$JAVA$LOB$TABLE](../../source/tables/adempiere.create-java-lob-table.md) |  | about 8 rows |  |
| [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/tables/adempiere.c_acctschema_element.md) |  | about 12 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ALLOCATIONHDR](../../source/tables/adempiere.c_allocationhdr.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKACCOUNTDOC](../../source/tables/adempiere.c_bankaccountdoc.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) |  | about 6 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKSTATEMENT](../../source/tables/adempiere.c_bankstatement.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BANKSTATEMENTLINE](../../source/tables/adempiere.c_bankstatementline.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BPARTNER_PRODUCT](../../source/tables/adempiere.c_bpartner_product.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_CUSTOMER_ACCT](../../source/tables/adempiere.c_bp_customer_acct.md) |  | about 36 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) |  | about 6 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_VENDOR_ACCT](../../source/tables/adempiere.c_bp_vendor_acct.md) |  | about 36 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_BP_WITHHOLDING](../../source/tables/adempiere.c_bp_withholding.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASH](../../source/tables/adempiere.c_cash.md) |  | about 3 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASHBOOK_ACCT](../../source/tables/adempiere.c_cashbook_acct.md) |  | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASHLINE](../../source/tables/adempiere.c_cashline.md) |  | about 5 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CASHPLAN](../../source/tables/adempiere.c_cashplan.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_CHARGE_ACCT](../../source/tables/adempiere.c_charge_acct.md) |  | about 6 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_DEPOSITBATCH](../../source/tables/adempiere.c_depositbatch.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/tables/adempiere.c_dunningrunentry.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) |  | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICEBATCH](../../source/tables/adempiere.c_invoicebatch.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICEBATCHLINE](../../source/tables/adempiere.c_invoicebatchline.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md) |  | about 24 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_INVOICETAX](../../source/tables/adempiere.c_invoicetax.md) |  | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) |  | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) |  | about 27 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_ORDERTAX](../../source/tables/adempiere.c_ordertax.md) |  | about 8 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PAYSELECTION](../../source/tables/adempiere.c_payselection.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECTPHASE](../../source/tables/adempiere.c_projectphase.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECTTASK](../../source/tables/adempiere.c_projecttask.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_PROJECT_ACCT](../../source/tables/adempiere.c_project_acct.md) |  | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_TAX_ACCT](../../source/tables/adempiere.c_tax_acct.md) |  | about 12 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) |  | about 157 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.DBREPLICASYNCVERIFIER](../../source/tables/adempiere.dbreplicasyncverifier.md) |  | about 1 rows |  |
| [ADEMPIERE.DD_ORDERLINE](../../source/tables/adempiere.dd_orderline.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/tables/adempiere.fact_acct_summary.md) |  | about 0 rows | UPDATED is kept by the application, but without a primary key deletes could not be found: loaded in full |
| [ADEMPIERE.FACT_RECONCILIATION](../../source/tables/adempiere.fact_reconciliation.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.GL_JOURNAL](../../source/tables/adempiere.gl_journal.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.GL_JOURNALBATCH](../../source/tables/adempiere.gl_journalbatch.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md) |  | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.JAVA$CLASS$MD5$TABLE](../../source/tables/adempiere.java-class-md5-table.md) |  | about 9 rows |  |
| [ADEMPIERE.MFA_REGISTRATION](../../source/tables/adempiere.mfa_registration.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md) |  | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) |  | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_COSTELEMENT](../../source/tables/adempiere.m_costelement.md) |  | about 9 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_DISTRIBUTIONLIST](../../source/tables/adempiere.m_distributionlist.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_DISTRIBUTIONLISTLINE](../../source/tables/adempiere.m_distributionlistline.md) |  | about 3 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../../source/tables/adempiere.m_distributionrunline.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) |  | about 27 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_INVENTORYLINE](../../source/tables/adempiere.m_inventoryline.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_LOCATOR](../../source/tables/adempiere.m_locator.md) |  | about 11 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_MOVEMENTLINE](../../source/tables/adempiere.m_movementline.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) |  | about 55 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) |  | about 110 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) |  | about 28 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_PRODUCT_PO](../../source/tables/adempiere.m_product_po.md) |  | about 29 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_REPLENISH](../../source/tables/adempiere.m_replenish.md) |  | about 19 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_REQUISITION](../../source/tables/adempiere.m_requisition.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_RMA](../../source/tables/adempiere.m_rma.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_RMALINE](../../source/tables/adempiere.m_rmaline.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_STORAGEONHAND](../../source/tables/adempiere.m_storageonhand.md) |  | about 20 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_STORAGERESERVATION](../../source/tables/adempiere.m_storagereservation.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) |  | about 11 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/tables/adempiere.m_warehouse_acct.md) |  | about 22 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.PA_REPORTCUBE](../../source/tables/adempiere.pa_reportcube.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.R_CONTACTINTEREST](../../source/tables/adempiere.r_contactinterest.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.R_STATUS](../../source/tables/adempiere.r_status.md) |  | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.S_TIMEEXPENSE](../../source/tables/adempiere.s_timeexpense.md) |  | about 1 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.S_TIMEEXPENSELINE](../../source/tables/adempiere.s_timeexpenseline.md) |  | about 4 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.TEST](../../source/tables/adempiere.test.md) |  | about 0 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.TESTUU](../../source/tables/adempiere.testuu.md) |  | about 2 rows | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |
| [ADEMPIERE.T_REPORT](../../source/tables/adempiere.t_report.md) |  | about 0 rows |  |
