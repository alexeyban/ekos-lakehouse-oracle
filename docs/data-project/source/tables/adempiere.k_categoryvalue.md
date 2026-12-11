---
title: "ADEMPIERE.K_CATEGORYVALUE"
order: 690
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f82201
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_CATEGORYVALUE

<!-- ekos:manual id="source-adempiere.k_categoryvalue" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_CATEGORYVALUE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `K_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.K_CATEGORY.K_CATEGORY_ID](../../source/tables/adempiere.k_category.md) |  |  |  |
| 12 | `K_CATEGORYVALUE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.K_CATEGORY](../../source/tables/adempiere.k_category.md) | K_CATEGORY_ID → K_CATEGORY_ID | KCATEGORY_KCATEGORYVALUE |
| ← referenced by | [ADEMPIERE.K_ENTRYCATEGORY](../../source/tables/adempiere.k_entrycategory.md) | K_CATEGORYVALUE_ID → K_CATEGORYVALUE_ID | KCATEGORYVALUE_KENTRYCATEGORY |

```mermaid
erDiagram
  ADEMPIERE_K_CATEGORYVALUE {
    NUMBER K_CATEGORYVALUE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER K_CATEGORY_ID FK
    VARCHAR2 K_CATEGORYVALUE_UU
  }
  ADEMPIERE_K_CATEGORY {
    NUMBER K_CATEGORY_ID PK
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
| Bronze table | `bronze_idem_ADEMPIERE.K_CATEGORYVALUE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_CATEGORYVALUE](../../target/silver/tables/adempiere__k_categoryvalue.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_CATEGORYVALUE_ID` | `ADEMPIERE__K_CATEGORYVALUE.K_CATEGORYVALUE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_CATEGORYVALUE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_CATEGORYVALUE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_CATEGORYVALUE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_CATEGORYVALUE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_CATEGORYVALUE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_CATEGORYVALUE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_CATEGORYVALUE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_CATEGORYVALUE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__K_CATEGORYVALUE.DESCRIPTION` |  |  |
| `K_CATEGORY_ID` | `ADEMPIERE__K_CATEGORYVALUE.K_CATEGORY_ID` |  |  |
| `K_CATEGORYVALUE_UU` | `ADEMPIERE__K_CATEGORYVALUE.K_CATEGORYVALUE_UU` |  |  |
