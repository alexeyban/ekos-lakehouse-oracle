---
title: "ADEMPIERE.C_1099BOX"
order: 446
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e75b18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_1099BOX

<!-- ekos:manual id="source-adempiere.c_1099box" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_1099BOX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `C_1099BOX_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `BUCKET` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | DEFAULT1099BOX_ID → C_1099BOX_ID | DEFAULT1099BOX_CBPARTNER |
| ← referenced by | [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md) | C_1099BOX_ID → C_1099BOX_ID | C1099BOX_CINVOICELINE |

```mermaid
erDiagram
  ADEMPIERE_C_1099BOX {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_1099BOX_ID PK
    VARCHAR2 C_1099BOX_UU
    NUMBER BUCKET
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_C_INVOICELINE {
    NUMBER C_INVOICELINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INVOICELINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER C_1099BOX_ID FK
  }
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_1099BOX : "DEFAULT1099BOX_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_1099BOX : "C_1099BOX_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_INVOICELINE : "REF_INVOICELINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_1099BOX` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_1099BOX](../../target/silver/tables/adempiere__c_1099box.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_1099BOX.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_1099BOX.AD_ORG_ID` |  |  |
| `C_1099BOX_ID` | `ADEMPIERE__C_1099BOX.C_1099BOX_ID` |  |  |
| `C_1099BOX_UU` | `ADEMPIERE__C_1099BOX.C_1099BOX_UU` |  |  |
| `BUCKET` | `ADEMPIERE__C_1099BOX.BUCKET` |  |  |
| `CREATED` | `ADEMPIERE__C_1099BOX.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_1099BOX.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_1099BOX.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_1099BOX.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_1099BOX.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__C_1099BOX.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__C_1099BOX.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_1099BOX.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__C_1099BOX.VALUE` |  |  |
