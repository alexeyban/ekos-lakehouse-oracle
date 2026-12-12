---
title: "Logical model — FACT"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.e9409c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — FACT

Entities of area **FACT** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  FACT_ACCT {
    identifier fact_acct_id PK "Accounting Fact"
    identifier c_acctschema_id FK "Accounting Schema"
    identifier account_id FK "Account"
    timestamp datetrx "Transaction Date"
    timestamp dateacct "Account Date"
    identifier c_period_id FK "Period"
    identifier ad_table_id FK "Table"
    identifier record_id "Record ID"
    identifier line_id "Line ID"
    identifier gl_category_id FK "GL Category"
    identifier gl_budget_id FK "Budget"
    identifier c_tax_id FK "Tax"
    identifier m_locator_id FK "Locator"
    code postingtype "Posting Type"
    identifier c_currency_id FK "Currency"
    amount amtsourcedr "Source Debit"
    amount amtsourcecr "Source Credit"
    amount amtacctdr "Accounted Debit"
    amount amtacctcr "Accounted Credit"
    identifier c_uom_id FK "UOM"
    quantity qty "Quantity"
    identifier m_product_id FK "Product"
    identifier c_bpartner_id FK "Business Partner"
    identifier ad_orgtrx_id "Trx Organization"
    identifier c_locfrom_id FK "Location From"
    identifier c_locto_id "Location To"
    identifier c_salesregion_id FK "Sales Region"
    identifier c_project_id FK "Project"
    identifier c_campaign_id FK "Campaign"
    identifier c_activity_id FK "Activity"
    identifier user1_id "User Element List 1"
    identifier user2_id "User Element List 2"
    identifier a_asset_id FK "Asset"
    identifier c_subacct_id FK "Sub Account"
    identifier userelement1_id "User Column 1"
    identifier userelement2_id "User Column 2"
    identifier c_projectphase_id FK "Project Phase"
    identifier c_projecttask_id FK "Project Task"
    text fact_acct_uu "Fact_Acct_UU"
  }
  FACT_ACCT_SUMMARY {
    identifier ad_orgtrx_id FK "Trx Organization"
    identifier account_id FK "Account"
    amount amtacctcr "Accounted Credit"
    amount amtacctdr "Accounted Debit"
    identifier c_acctschema_id FK "Accounting Schema"
    identifier c_activity_id FK "Activity"
    identifier c_bpartner_id FK "Business Partner"
    identifier c_campaign_id FK "Campaign"
    identifier c_locfrom_id FK "Location From"
    identifier c_locto_id "Location To"
    identifier c_period_id FK "Period"
    identifier c_projectphase_id FK "Project Phase"
    identifier c_projecttask_id FK "Project Task"
    identifier c_project_id FK "Project"
    identifier c_salesregion_id FK "Sales Region"
    identifier c_subacct_id FK "Sub Account"
    identifier gl_budget_id FK "Budget"
    identifier m_product_id FK "Product"
    identifier pa_reportcube_id FK "Report Cube"
    flag postingtype "Posting Type"
    quantity qty "Quantity"
    identifier user1_id "User Element List 1"
    identifier user2_id "User Element List 2"
    identifier userelement1_id "User Column 1"
    identifier userelement2_id "User Column 2"
    timestamp dateacct "Account Date"
    text fact_acct_summary_uu "Fact_Acct_Summary_UU"
  }
  FACT_RECONCILIATION {
    text matchcode "Match Code"
    identifier fact_acct_id FK "Accounting Fact"
    identifier fact_reconciliation_id PK "Accounting Fact Reconciliation"
    text fact_reconciliation_uu "Fact_Reconciliation_UU"
  }
  FACT_ACCT ||--o{ FACT_RECONCILIATION : "Accounting Fact"
```

**Coded columns** (their values and meanings are on the table page): [FACT_ACCT.postingtype](../../source/data-model/fact/fact_acct.md#codes).
