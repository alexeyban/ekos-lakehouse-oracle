---
title: "ADEMPIERE.AD_ZOOMCONDITION"
order: 342
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ff97ed
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ZOOMCONDITION

<!-- ekos:manual id="source-adempiere.ad_zoomcondition" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 4 | `AD_WINDOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 5 | `AD_ZOOMCONDITION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `AD_ZOOMCONDITION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `ZOOMLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADZOOMCONDITION |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADZOOMCONDITION |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADZOOMCONDITION |

```mermaid
erDiagram
  ADEMPIERE_AD_ZOOMCONDITION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_ZOOMCONDITION_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER SEQNO
    VARCHAR2 WHERECLAUSE
    VARCHAR2 NAME
    VARCHAR2 AD_ZOOMCONDITION_UU
    VARCHAR2 ZOOMLOGIC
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
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_ZOOMCONDITION }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_ZOOMCONDITION }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_ZOOMCONDITION }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WINDOW }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ZOOMCONDITION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ZOOMCONDITION](../../target/silver/tables/adempiere__ad_zoomcondition.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ZOOMCONDITION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ZOOMCONDITION.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_ZOOMCONDITION.AD_TABLE_ID` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_ZOOMCONDITION.AD_WINDOW_ID` |  |  |
| `AD_ZOOMCONDITION_ID` | `ADEMPIERE__AD_ZOOMCONDITION.AD_ZOOMCONDITION_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_ZOOMCONDITION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ZOOMCONDITION.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ZOOMCONDITION.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ZOOMCONDITION.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ZOOMCONDITION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ZOOMCONDITION.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__AD_ZOOMCONDITION.SEQNO` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__AD_ZOOMCONDITION.WHERECLAUSE` |  |  |
| `NAME` | `ADEMPIERE__AD_ZOOMCONDITION.NAME` |  |  |
| `AD_ZOOMCONDITION_UU` | `ADEMPIERE__AD_ZOOMCONDITION.AD_ZOOMCONDITION_UU` |  |  |
| `ZOOMLOGIC` | `ADEMPIERE__AD_ZOOMCONDITION.ZOOMLOGIC` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_ZOOMCONDITION.ENTITYTYPE` |  |  |
