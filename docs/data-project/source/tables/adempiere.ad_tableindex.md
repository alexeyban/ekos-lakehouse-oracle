---
title: "ADEMPIERE.AD_TABLEINDEX"
order: 265
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f2e0bd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TABLEINDEX

<!-- ekos:manual id="source-adempiere.ad_tableindex" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 4 | `AD_TABLEINDEX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_TABLEINDEX_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 10 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISCREATECONSTRAINT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISUNIQUE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `NAME` | `VARCHAR2(63 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `AD_MESSAGE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_MESSAGE.AD_MESSAGE_ID](../../source/tables/adempiere.ad_message.md) |  |  |  |
| 19 | `TABLEINDEXDROP` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 20 | `ISKEY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_MESSAGE](../../source/tables/adempiere.ad_message.md) | AD_MESSAGE_ID → AD_MESSAGE_ID | ADMESSAGE_ADTABLEINDEX |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADTABLEINDEX |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADTABLEINDEX |
| ← referenced by | [ADEMPIERE.AD_INDEXCOLUMN](../../source/tables/adempiere.ad_indexcolumn.md) | AD_TABLEINDEX_ID → AD_TABLEINDEX_ID | ADTABLEINDEX_ADINDEXCOLUMN |

```mermaid
erDiagram
  ADEMPIERE_AD_TABLEINDEX {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    NUMBER AD_TABLEINDEX_ID PK
    VARCHAR2 AD_TABLEINDEX_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISCREATECONSTRAINT
    CHAR ISUNIQUE
    VARCHAR2 NAME
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_MESSAGE_ID FK
    CHAR TABLEINDEXDROP
    CHAR ISKEY
  }
  ADEMPIERE_AD_MESSAGE {
    NUMBER AD_MESSAGE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_INDEXCOLUMN {
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_INDEXCOLUMN_ID PK
    NUMBER AD_TABLEINDEX_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_TABLEINDEX }o--o| ADEMPIERE_AD_MESSAGE : "AD_MESSAGE_ID"
  ADEMPIERE_AD_TABLEINDEX }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TABLEINDEX }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_MESSAGE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_INDEXCOLUMN }o--|| ADEMPIERE_AD_TABLEINDEX : "AD_TABLEINDEX_ID"
  ADEMPIERE_AD_INDEXCOLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TABLEINDEX` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TABLEINDEX](../../target/silver/tables/adempiere__ad_tableindex.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TABLEINDEX.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TABLEINDEX.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_TABLEINDEX.AD_TABLE_ID` |  |  |
| `AD_TABLEINDEX_ID` | `ADEMPIERE__AD_TABLEINDEX.AD_TABLEINDEX_ID` |  |  |
| `AD_TABLEINDEX_UU` | `ADEMPIERE__AD_TABLEINDEX.AD_TABLEINDEX_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_TABLEINDEX.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TABLEINDEX.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_TABLEINDEX.DESCRIPTION` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_TABLEINDEX.ENTITYTYPE` |  |  |
| `HELP` | `ADEMPIERE__AD_TABLEINDEX.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TABLEINDEX.ISACTIVE` |  |  |
| `ISCREATECONSTRAINT` | `ADEMPIERE__AD_TABLEINDEX.ISCREATECONSTRAINT` |  |  |
| `ISUNIQUE` | `ADEMPIERE__AD_TABLEINDEX.ISUNIQUE` |  |  |
| `NAME` | `ADEMPIERE__AD_TABLEINDEX.NAME` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_TABLEINDEX.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TABLEINDEX.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TABLEINDEX.UPDATEDBY` |  |  |
| `AD_MESSAGE_ID` | `ADEMPIERE__AD_TABLEINDEX.AD_MESSAGE_ID` |  |  |
| `TABLEINDEXDROP` | `ADEMPIERE__AD_TABLEINDEX.TABLEINDEXDROP` |  |  |
| `ISKEY` | `ADEMPIERE__AD_TABLEINDEX.ISKEY` |  |  |
