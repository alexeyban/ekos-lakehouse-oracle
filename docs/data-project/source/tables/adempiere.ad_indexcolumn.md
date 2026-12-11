---
title: "ADEMPIERE.AD_INDEXCOLUMN"
order: 154
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.faa359
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_INDEXCOLUMN

<!-- ekos:manual id="source-adempiere.ad_indexcolumn" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 3 | `AD_INDEXCOLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_INDEXCOLUMN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `AD_TABLEINDEX_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLEINDEX.AD_TABLEINDEX_ID](../../source/tables/adempiere.ad_tableindex.md) |  |  |  |
| 7 | `COLUMNSQL` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADINDEXCOLUMN |
| → references | [ADEMPIERE.AD_TABLEINDEX](../../source/tables/adempiere.ad_tableindex.md) | AD_TABLEINDEX_ID → AD_TABLEINDEX_ID | ADTABLEINDEX_ADINDEXCOLUMN |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADINDEXCOLUMN |

```mermaid
erDiagram
  ADEMPIERE_AD_INDEXCOLUMN {
    NUMBER AD_CLIENT_ID
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_INDEXCOLUMN_ID PK
    VARCHAR2 AD_INDEXCOLUMN_UU
    NUMBER AD_ORG_ID
    NUMBER AD_TABLEINDEX_ID FK
    VARCHAR2 COLUMNSQL
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 ENTITYTYPE FK
    CHAR ISACTIVE
    NUMBER SEQNO
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_TABLEINDEX {
    NUMBER AD_TABLE_ID FK
    NUMBER AD_TABLEINDEX_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_MESSAGE_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_INDEXCOLUMN }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_INDEXCOLUMN }o--|| ADEMPIERE_AD_TABLEINDEX : "AD_TABLEINDEX_ID"
  ADEMPIERE_AD_INDEXCOLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLEINDEX }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_INDEXCOLUMN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_INDEXCOLUMN](../../target/silver/tables/adempiere__ad_indexcolumn.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_INDEXCOLUMN.AD_CLIENT_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_INDEXCOLUMN.AD_COLUMN_ID` |  |  |
| `AD_INDEXCOLUMN_ID` | `ADEMPIERE__AD_INDEXCOLUMN.AD_INDEXCOLUMN_ID` |  |  |
| `AD_INDEXCOLUMN_UU` | `ADEMPIERE__AD_INDEXCOLUMN.AD_INDEXCOLUMN_UU` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_INDEXCOLUMN.AD_ORG_ID` |  |  |
| `AD_TABLEINDEX_ID` | `ADEMPIERE__AD_INDEXCOLUMN.AD_TABLEINDEX_ID` |  |  |
| `COLUMNSQL` | `ADEMPIERE__AD_INDEXCOLUMN.COLUMNSQL` |  |  |
| `CREATED` | `ADEMPIERE__AD_INDEXCOLUMN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_INDEXCOLUMN.CREATEDBY` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_INDEXCOLUMN.ENTITYTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_INDEXCOLUMN.ISACTIVE` |  |  |
| `SEQNO` | `ADEMPIERE__AD_INDEXCOLUMN.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__AD_INDEXCOLUMN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_INDEXCOLUMN.UPDATEDBY` |  |  |
