---
title: "ADEMPIERE.AD_TABLEPARTITION"
order: 266
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.452462
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TABLEPARTITION

<!-- ekos:manual id="source-adempiere.ad_tablepartition" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 3 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 4 | `AD_TABLEPARTITION_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 5 | `AD_TABLEPARTITION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | null | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 8 | `EXPRESSIONPARTITION` | `VARCHAR2(250 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(63 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | null | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `AD_COLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 14 | `ISPARTITIONATTACHED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `PARENT_TABLEPARTITION_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLEPARTITION.AD_TABLEPARTITION_ID](../../source/tables/adempiere.ad_tablepartition.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADTABLEPARTITION |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADTABLEPARTITION |
| → references | [ADEMPIERE.AD_TABLEPARTITION](../../source/tables/adempiere.ad_tablepartition.md) | PARENT_TABLEPARTITION_ID → AD_TABLEPARTITION_ID | PARENTTABLEPARTITION_ADTABLEPA |
| ← referenced by | [ADEMPIERE.AD_TABLEPARTITION](../../source/tables/adempiere.ad_tablepartition.md) | PARENT_TABLEPARTITION_ID → AD_TABLEPARTITION_ID | PARENTTABLEPARTITION_ADTABLEPA |

```mermaid
erDiagram
  ADEMPIERE_AD_TABLEPARTITION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    NUMBER AD_TABLEPARTITION_ID PK
    VARCHAR2 AD_TABLEPARTITION_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 EXPRESSIONPARTITION
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_COLUMN_ID FK
    CHAR ISPARTITIONATTACHED
    CHAR PROCESSING
    NUMBER PARENT_TABLEPARTITION_ID FK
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
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_TABLEPARTITION }o--|| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_TABLEPARTITION }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TABLEPARTITION }o--o| ADEMPIERE_AD_TABLEPARTITION : "PARENT_TABLEPARTITION_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TABLEPARTITION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TABLEPARTITION](../../target/silver/tables/adempiere__ad_tablepartition.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TABLEPARTITION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TABLEPARTITION.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_TABLEPARTITION.AD_TABLE_ID` |  |  |
| `AD_TABLEPARTITION_ID` | `ADEMPIERE__AD_TABLEPARTITION.AD_TABLEPARTITION_ID` |  |  |
| `AD_TABLEPARTITION_UU` | `ADEMPIERE__AD_TABLEPARTITION.AD_TABLEPARTITION_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_TABLEPARTITION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TABLEPARTITION.CREATEDBY` |  |  |
| `EXPRESSIONPARTITION` | `ADEMPIERE__AD_TABLEPARTITION.EXPRESSIONPARTITION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TABLEPARTITION.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_TABLEPARTITION.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TABLEPARTITION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TABLEPARTITION.UPDATEDBY` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_TABLEPARTITION.AD_COLUMN_ID` |  |  |
| `ISPARTITIONATTACHED` | `ADEMPIERE__AD_TABLEPARTITION.ISPARTITIONATTACHED` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_TABLEPARTITION.PROCESSING` |  |  |
| `PARENT_TABLEPARTITION_ID` | `ADEMPIERE__AD_TABLEPARTITION.PARENT_TABLEPARTITION_ID` |  |  |
