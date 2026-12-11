---
title: "ADEMPIERE.C_TAXGROUP"
order: 625
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.581186
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXGROUP

<!-- ekos:manual id="source-adempiere.c_taxgroup" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `C_TAXGROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `C_TAXGROUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_TAXGROUP_ID → C_TAXGROUP_ID | CTAXGROUP_CBPARTNER |
| ← referenced by | [ADEMPIERE.C_TAXDEFINITION](../../source/tables/adempiere.c_taxdefinition.md) | C_TAXGROUP_ID → C_TAXGROUP_ID | CTAXGROUP_CTAXDEFINITION |

```mermaid
erDiagram
  ADEMPIERE_C_TAXGROUP {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    NUMBER C_TAXGROUP_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 C_TAXGROUP_UU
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
  ADEMPIERE_C_TAXDEFINITION {
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_TAXBASE_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_TAXDEFINITION_ID PK
    NUMBER C_TAXGROUP_ID FK
    NUMBER C_TAXTYPE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTYPE_ID FK
  }
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_TAXGROUP : "C_TAXGROUP_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_TAXGROUP : "C_TAXGROUP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXGROUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXGROUP](../../target/silver/tables/adempiere__c_taxgroup.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__C_TAXGROUP.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXGROUP.AD_ORG_ID` |  |  |
| `C_TAXGROUP_ID` | `ADEMPIERE__C_TAXGROUP.C_TAXGROUP_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXGROUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXGROUP.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_TAXGROUP.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_TAXGROUP.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXGROUP.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXGROUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXGROUP.UPDATEDBY` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXGROUP.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__C_TAXGROUP.VALUE` |  |  |
| `C_TAXGROUP_UU` | `ADEMPIERE__C_TAXGROUP.C_TAXGROUP_UU` |  |  |
