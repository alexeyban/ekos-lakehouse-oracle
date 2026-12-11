---
title: "ADEMPIERE.AD_FIND"
order: 144
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.719f77
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_FIND

Search Window

<!-- ekos:manual id="source-adempiere.ad_find" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_FIND_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `FIND_ID` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ANDOR` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `AD_COLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 12 | `OPERATION` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 13 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `VALUE2` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 15 | `AD_FIND_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADFIND |

```mermaid
erDiagram
  ADEMPIERE_AD_FIND {
    NUMBER AD_FIND_ID PK
    NUMBER FIND_ID
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ANDOR
    NUMBER AD_COLUMN_ID FK
    CHAR OPERATION
    VARCHAR2 VALUE
    VARCHAR2 VALUE2
    VARCHAR2 AD_FIND_UU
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
  ADEMPIERE_AD_FIND }o--|| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_FIND` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, purged) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_FIND](../../target/silver/tables/adempiere__ad_find.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_FIND_ID` | `ADEMPIERE__AD_FIND.AD_FIND_ID` |  |  |
| `FIND_ID` | `ADEMPIERE__AD_FIND.FIND_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_FIND.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_FIND.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_FIND.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_FIND.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_FIND.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_FIND.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_FIND.UPDATEDBY` |  |  |
| `ANDOR` | `ADEMPIERE__AD_FIND.ANDOR` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_FIND.AD_COLUMN_ID` |  |  |
| `OPERATION` | `ADEMPIERE__AD_FIND.OPERATION` |  |  |
| `VALUE` | `ADEMPIERE__AD_FIND.VALUE` |  |  |
| `VALUE2` | `ADEMPIERE__AD_FIND.VALUE2` |  |  |
| `AD_FIND_UU` | `ADEMPIERE__AD_FIND.AD_FIND_UU` |  |  |
