---
title: "ADEMPIERE.C_TAXBASE"
order: 618
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2e5110
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXBASE

<!-- ekos:manual id="source-adempiere.c_taxbase" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `BASE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 4 | `C_TAXBASE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 8 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PERCENTAGE` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `C_TAXBASE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_TAXDEFINITION](../../source/tables/adempiere.c_taxdefinition.md) | C_TAXBASE_ID → C_TAXBASE_ID | CTAXBASE_CTAXDEFINITION |

```mermaid
erDiagram
  ADEMPIERE_C_TAXBASE {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    CHAR BASE
    NUMBER C_TAXBASE_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    NUMBER PERCENTAGE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 C_TAXBASE_UU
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
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_TAXBASE : "C_TAXBASE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXBASE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXBASE](../../target/silver/tables/adempiere__c_taxbase.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__C_TAXBASE.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXBASE.AD_ORG_ID` |  |  |
| `BASE` | `ADEMPIERE__C_TAXBASE.BASE` |  |  |
| `C_TAXBASE_ID` | `ADEMPIERE__C_TAXBASE.C_TAXBASE_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXBASE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXBASE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_TAXBASE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_TAXBASE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXBASE.ISACTIVE` |  |  |
| `PERCENTAGE` | `ADEMPIERE__C_TAXBASE.PERCENTAGE` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXBASE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXBASE.UPDATEDBY` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXBASE.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__C_TAXBASE.VALUE` |  |  |
| `C_TAXBASE_UU` | `ADEMPIERE__C_TAXBASE.C_TAXBASE_UU` |  |  |
