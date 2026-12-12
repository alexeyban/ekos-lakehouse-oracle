---
title: "Data dictionary — FACT"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.b3e860
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — FACT

Every column of area **FACT**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `fact_acct_id` | numeric(10,0) | no | identifier | Accounting Fact | Accounting Fact |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `account_id` | numeric(10,0) | no | identifier | Account | Account used | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `datetrx` | timestamp without time zone | no | timestamp | Transaction Date | Transaction Date |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `dateacct` | timestamp without time zone | no | timestamp | Account Date | Accounting Date |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_period_id` | numeric(10,0) | yes | identifier | Period | Period of the Calendar | → [C_PERIOD](../../source/data-model/c/c_period.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `line_id` | numeric(10,0) | yes | identifier | Line ID | Transaction line ID (internal) |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `gl_category_id` | numeric(10,0) | yes | identifier | GL Category | General Ledger Category | → [GL_CATEGORY](../../source/data-model/gl/gl_category.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `gl_budget_id` | numeric(10,0) | yes | identifier | Budget | General Ledger Budget | → [GL_BUDGET](../../source/data-model/gl/gl_budget.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_tax_id` | numeric(10,0) | yes | identifier | Tax | Tax identifier | → [C_TAX](../../source/data-model/c/c_tax.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `m_locator_id` | numeric(10,0) | yes | identifier | Locator | Warehouse Locator | → [M_LOCATOR](../../source/data-model/m/m_locator.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `postingtype` | character(1) | no | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_currency_id` | numeric(10,0) | no | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `amtsourcedr` | numeric | no | amount | Source Debit | Source Debit Amount |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `amtsourcecr` | numeric | no | amount | Source Credit | Source Credit Amount |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `amtacctdr` | numeric | no | amount | Accounted Debit | Accounted Debit Amount |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `amtacctcr` | numeric | no | amount | Accounted Credit | Accounted Credit Amount |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_uom_id` | numeric(10,0) | yes | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_locfrom_id` | numeric(10,0) | yes | identifier | Location From | Location that inventory was moved from | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_locto_id` | numeric(10,0) | yes | identifier | Location To | Location that inventory was moved to | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region | Sales coverage region | → [C_SALESREGION](../../source/data-model/c/c_salesregion.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `a_asset_id` | numeric(10,0) | yes | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_subacct_id` | numeric(10,0) | yes | identifier | Sub Account | Sub account for Element Value | → [C_SUBACCT](../../source/data-model/c/c_subacct.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `userelement1_id` | numeric(10,0) | yes | identifier | User Column 1 | User defined accounting Element |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `userelement2_id` | numeric(10,0) | yes | identifier | User Column 2 | User defined accounting Element |  |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_projectphase_id` | numeric(10,0) | yes | identifier | Project Phase | Phase of a Project | → [C_PROJECTPHASE](../../source/data-model/c/c_projectphase.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `c_projecttask_id` | numeric(10,0) | yes | identifier | Project Task | Actual Project Task in a Phase | → [C_PROJECTTASK](../../source/data-model/c/c_projecttask.md) |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `fact_acct_uu` | character varying(36) | yes | text | Fact_Acct_UU | Fact_Acct_UU |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `account_id` | numeric(10,0) | no | identifier | Account | Account used | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `amtacctcr` | numeric | no | amount | Accounted Credit | Accounted Credit Amount |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `amtacctdr` | numeric | no | amount | Accounted Debit | Accounted Debit Amount |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_locfrom_id` | numeric(10,0) | yes | identifier | Location From | Location that inventory was moved from | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_locto_id` | numeric(10,0) | yes | identifier | Location To | Location that inventory was moved to | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_period_id` | numeric(10,0) | no | identifier | Period | Period of the Calendar | → [C_PERIOD](../../source/data-model/c/c_period.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_projectphase_id` | numeric(10,0) | yes | identifier | Project Phase | Phase of a Project | → [C_PROJECTPHASE](../../source/data-model/c/c_projectphase.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_projecttask_id` | numeric(10,0) | yes | identifier | Project Task | Actual Project Task in a Phase | → [C_PROJECTTASK](../../source/data-model/c/c_projecttask.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region | Sales coverage region | → [C_SALESREGION](../../source/data-model/c/c_salesregion.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `c_subacct_id` | numeric(10,0) | yes | identifier | Sub Account | Sub account for Element Value | → [C_SUBACCT](../../source/data-model/c/c_subacct.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `gl_budget_id` | numeric(10,0) | yes | identifier | Budget | General Ledger Budget | → [GL_BUDGET](../../source/data-model/gl/gl_budget.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `pa_reportcube_id` | numeric(10,0) | no | identifier | Report Cube | Define reporting cube for pre-calculation of summary accounting data. | → [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `postingtype` | character(1) | no | flag | Posting Type | The type of posted amount for the transaction | `Y`, `N` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `qty` | numeric | no | quantity | Quantity | Quantity |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `userelement1_id` | numeric(10,0) | yes | identifier | User Column 1 | User defined accounting Element |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `userelement2_id` | numeric(10,0) | yes | identifier | User Column 2 | User defined accounting Element |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `dateacct` | timestamp without time zone | yes | timestamp | Account Date | Accounting Date |  |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `fact_acct_summary_uu` | character varying(36) | yes | text | Fact_Acct_Summary_UU | Fact_Acct_Summary_UU |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `matchcode` | character varying(60) | yes | text | Match Code | String identifying related accounting facts |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `fact_acct_id` | numeric(10,0) | no | identifier | Accounting Fact | Accounting Fact | → [FACT_ACCT](../../source/data-model/fact/fact_acct.md) |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `fact_reconciliation_id` | numeric(10,0) | no | identifier | Accounting Fact Reconciliation | Accounting Fact Reconciliation |  |
| [FACT_RECONCILIATION](../../source/data-model/fact/fact_reconciliation.md) | `fact_reconciliation_uu` | character varying(36) | yes | text | Fact_Reconciliation_UU | Fact_Reconciliation_UU |  |
