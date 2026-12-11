---
title: "ADEMPIERE.K_CATEGORY"
order: 689
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.919cb1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_CATEGORY

<!-- ekos:manual id="source-adempiere.k_category" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `K_CATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.K_CATEGORYVALUE](../../source/tables/adempiere.k_categoryvalue.md) | K_CATEGORY_ID → K_CATEGORY_ID | KCATEGORY_KCATEGORYVALUE |
| ← referenced by | [ADEMPIERE.K_ENTRYCATEGORY](../../source/tables/adempiere.k_entrycategory.md) | K_CATEGORY_ID → K_CATEGORY_ID | KCATEGORY_KENTRYCATEGORY |

```mermaid
erDiagram
  ADEMPIERE_K_CATEGORY {
    NUMBER K_CATEGORY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 K_CATEGORY_UU
  }
  ADEMPIERE_K_CATEGORYVALUE {
    NUMBER K_CATEGORYVALUE_ID PK
    NUMBER K_CATEGORY_ID FK
  }
  ADEMPIERE_K_ENTRYCATEGORY {
    NUMBER K_CATEGORY_ID PK,FK
    NUMBER K_ENTRY_ID PK,FK
    NUMBER K_CATEGORYVALUE_ID FK
  }
  ADEMPIERE_K_CATEGORYVALUE }o--|| ADEMPIERE_K_CATEGORY : "K_CATEGORY_ID"
  ADEMPIERE_K_ENTRYCATEGORY }o--|| ADEMPIERE_K_CATEGORYVALUE : "K_CATEGORYVALUE_ID"
  ADEMPIERE_K_ENTRYCATEGORY }o--|| ADEMPIERE_K_CATEGORY : "K_CATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_CATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_CATEGORY](../../target/silver/tables/adempiere__k_category.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_CATEGORY_ID` | `ADEMPIERE__K_CATEGORY.K_CATEGORY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_CATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_CATEGORY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_CATEGORY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_CATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_CATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_CATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_CATEGORY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_CATEGORY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__K_CATEGORY.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__K_CATEGORY.HELP` |  |  |
| `K_CATEGORY_UU` | `ADEMPIERE__K_CATEGORY.K_CATEGORY_UU` |  |  |
