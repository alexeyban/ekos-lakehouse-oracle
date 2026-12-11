---
title: "ADEMPIERE.AD_INFOPROCESS"
order: 157
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7188e0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_INFOPROCESS

<!-- ekos:manual id="source-adempiere.ad_infoprocess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_INFOPROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_INFOPROCESS_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `IMAGEURL` | `VARCHAR2(120 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_PROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 13 | `AD_INFOWINDOW_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_ID](../../source/tables/adempiere.ad_infowindow.md) |  |  |  |
| 14 | `LAYOUTTYPE` | `VARCHAR2(10 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `AD_INFOCOLUMN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOCOLUMN_ID](../../source/tables/adempiere.ad_infocolumn.md) |  |  |  |
| 17 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md) | AD_INFOCOLUMN_ID → AD_INFOCOLUMN_ID | ADINFOCOLUMN_ADINFOPROCESS |
| → references | [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md) | AD_INFOWINDOW_ID → AD_INFOWINDOW_ID | ADINFOWINDOW_ADINFOPROCESS |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADINFOPROCESS |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADINFOPROCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_INFOPROCESS {
    NUMBER AD_INFOPROCESS_ID PK
    VARCHAR2 AD_INFOPROCESS_UU
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 IMAGEURL
    NUMBER SEQNO
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 LAYOUTTYPE
    VARCHAR2 DISPLAYLOGIC
    NUMBER AD_INFOCOLUMN_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_INFOCOLUMN {
    NUMBER AD_INFOCOLUMN_ID PK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
  }
  ADEMPIERE_AD_INFOWINDOW {
    NUMBER AD_INFOWINDOW_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_INFOPROCESS }o--o| ADEMPIERE_AD_INFOCOLUMN : "AD_INFOCOLUMN_ID"
  ADEMPIERE_AD_INFOPROCESS }o--o| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_INFOPROCESS }o--|| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_INFOPROCESS }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_INFOCOLUMN }o--|| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_INFOWINDOW }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_PROCESS }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_INFOPROCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_INFOPROCESS](../../target/silver/tables/adempiere__ad_infoprocess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_INFOPROCESS_ID` | `ADEMPIERE__AD_INFOPROCESS.AD_INFOPROCESS_ID` |  |  |
| `AD_INFOPROCESS_UU` | `ADEMPIERE__AD_INFOPROCESS.AD_INFOPROCESS_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_INFOPROCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_INFOPROCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_INFOPROCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_INFOPROCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_INFOPROCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_INFOPROCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_INFOPROCESS.UPDATEDBY` |  |  |
| `IMAGEURL` | `ADEMPIERE__AD_INFOPROCESS.IMAGEURL` |  |  |
| `SEQNO` | `ADEMPIERE__AD_INFOPROCESS.SEQNO` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_INFOPROCESS.AD_PROCESS_ID` |  |  |
| `AD_INFOWINDOW_ID` | `ADEMPIERE__AD_INFOPROCESS.AD_INFOWINDOW_ID` |  |  |
| `LAYOUTTYPE` | `ADEMPIERE__AD_INFOPROCESS.LAYOUTTYPE` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_INFOPROCESS.DISPLAYLOGIC` |  |  |
| `AD_INFOCOLUMN_ID` | `ADEMPIERE__AD_INFOPROCESS.AD_INFOCOLUMN_ID` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_INFOPROCESS.ENTITYTYPE` |  |  |
