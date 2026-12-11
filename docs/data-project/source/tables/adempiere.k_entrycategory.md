---
title: "ADEMPIERE.K_ENTRYCATEGORY"
order: 693
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0a27d7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_ENTRYCATEGORY

<!-- ekos:manual id="source-adempiere.k_entrycategory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.K_CATEGORY.K_CATEGORY_ID](../../source/tables/adempiere.k_category.md) |  |  |  |
| 2 | `K_ENTRY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.K_ENTRY.K_ENTRY_ID](../../source/tables/adempiere.k_entry.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `K_CATEGORYVALUE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.K_CATEGORYVALUE.K_CATEGORYVALUE_ID](../../source/tables/adempiere.k_categoryvalue.md) |  |  |  |
| 11 | `K_ENTRYCATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.K_CATEGORYVALUE](../../source/tables/adempiere.k_categoryvalue.md) | K_CATEGORYVALUE_ID → K_CATEGORYVALUE_ID | KCATEGORYVALUE_KENTRYCATEGORY |
| → references | [ADEMPIERE.K_CATEGORY](../../source/tables/adempiere.k_category.md) | K_CATEGORY_ID → K_CATEGORY_ID | KCATEGORY_KENTRYCATEGORY |
| → references | [ADEMPIERE.K_ENTRY](../../source/tables/adempiere.k_entry.md) | K_ENTRY_ID → K_ENTRY_ID | KENTRY_KENTRYCATALOG |

```mermaid
erDiagram
  ADEMPIERE_K_ENTRYCATEGORY {
    NUMBER K_CATEGORY_ID PK,FK
    NUMBER K_ENTRY_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER K_CATEGORYVALUE_ID FK
    VARCHAR2 K_ENTRYCATEGORY_UU
  }
  ADEMPIERE_K_CATEGORYVALUE {
    NUMBER K_CATEGORYVALUE_ID PK
    NUMBER K_CATEGORY_ID FK
  }
  ADEMPIERE_K_CATEGORY {
    NUMBER K_CATEGORY_ID PK
  }
  ADEMPIERE_K_ENTRY {
    NUMBER K_ENTRY_ID PK
    NUMBER K_TOPIC_ID FK
    NUMBER K_SOURCE_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_K_ENTRYCATEGORY }o--|| ADEMPIERE_K_CATEGORYVALUE : "K_CATEGORYVALUE_ID"
  ADEMPIERE_K_ENTRYCATEGORY }o--|| ADEMPIERE_K_CATEGORY : "K_CATEGORY_ID"
  ADEMPIERE_K_ENTRYCATEGORY }o--|| ADEMPIERE_K_ENTRY : "K_ENTRY_ID"
  ADEMPIERE_K_CATEGORYVALUE }o--|| ADEMPIERE_K_CATEGORY : "K_CATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_ENTRYCATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_ENTRYCATEGORY](../../target/silver/tables/adempiere__k_entrycategory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_CATEGORY_ID` | `ADEMPIERE__K_ENTRYCATEGORY.K_CATEGORY_ID` |  |  |
| `K_ENTRY_ID` | `ADEMPIERE__K_ENTRYCATEGORY.K_ENTRY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_ENTRYCATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_ENTRYCATEGORY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_ENTRYCATEGORY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_ENTRYCATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_ENTRYCATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_ENTRYCATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_ENTRYCATEGORY.UPDATEDBY` |  |  |
| `K_CATEGORYVALUE_ID` | `ADEMPIERE__K_ENTRYCATEGORY.K_CATEGORYVALUE_ID` |  |  |
| `K_ENTRYCATEGORY_UU` | `ADEMPIERE__K_ENTRYCATEGORY.K_ENTRYCATEGORY_UU` |  |  |
