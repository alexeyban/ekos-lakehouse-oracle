---
title: "ADEMPIERE.HR_LISTLINE"
order: 676
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.35084f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_LISTLINE

<!-- ekos:manual id="source-adempiere.hr_listline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `COL_1` | `NUMBER` | null |  |  |  |  |  |  |
| 4 | `COL_2` | `NUMBER` | null |  |  |  |  |  |  |
| 5 | `COL_3` | `NUMBER` | null |  |  |  |  |  |  |
| 6 | `COL_4` | `NUMBER` | null |  |  |  |  |  |  |
| 7 | `COL_5` | `NUMBER` | null |  |  |  |  |  |  |
| 8 | `COL_6` | `NUMBER` | null |  |  |  |  |  |  |
| 9 | `COL_7` | `NUMBER` | null |  |  |  |  |  |  |
| 10 | `COL_8` | `NUMBER` | null |  |  |  |  |  |  |
| 11 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `HR_LISTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 14 | `HR_LISTVERSION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_LISTVERSION.HR_LISTVERSION_ID](../../source/tables/adempiere.hr_listversion.md) |  |  |  |
| 15 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 16 | `MAXVALUE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 17 | `MINVALUE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 18 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 19 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 20 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 21 | `HR_LISTLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.HR_LISTVERSION](../../source/tables/adempiere.hr_listversion.md) | HR_LISTVERSION_ID → HR_LISTVERSION_ID | HRLISTVERSION_HRLISTLINE |

```mermaid
erDiagram
  ADEMPIERE_HR_LISTLINE {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    NUMBER COL_1
    NUMBER COL_2
    NUMBER COL_3
    NUMBER COL_4
    NUMBER COL_5
    NUMBER COL_6
    NUMBER COL_7
    NUMBER COL_8
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER HR_LISTLINE_ID PK
    NUMBER HR_LISTVERSION_ID FK
    CHAR ISACTIVE
    NUMBER MAXVALUE
    NUMBER MINVALUE
    DATE UPDATED
    NUMBER AD_CLIENT_ID
    NUMBER UPDATEDBY
    VARCHAR2 HR_LISTLINE_UU
  }
  ADEMPIERE_HR_LISTVERSION {
    NUMBER HR_LISTBASE_ID FK
    NUMBER HR_LISTVERSION_ID PK
    NUMBER HR_LIST_ID FK
  }
  ADEMPIERE_HR_LISTLINE }o--o| ADEMPIERE_HR_LISTVERSION : "HR_LISTVERSION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_LISTLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_LISTLINE](../../target/silver/tables/adempiere__hr_listline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_LISTLINE.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_LISTLINE.AD_ORG_ID` |  |  |
| `COL_1` | `ADEMPIERE__HR_LISTLINE.COL_1` |  |  |
| `COL_2` | `ADEMPIERE__HR_LISTLINE.COL_2` |  |  |
| `COL_3` | `ADEMPIERE__HR_LISTLINE.COL_3` |  |  |
| `COL_4` | `ADEMPIERE__HR_LISTLINE.COL_4` |  |  |
| `COL_5` | `ADEMPIERE__HR_LISTLINE.COL_5` |  |  |
| `COL_6` | `ADEMPIERE__HR_LISTLINE.COL_6` |  |  |
| `COL_7` | `ADEMPIERE__HR_LISTLINE.COL_7` |  |  |
| `COL_8` | `ADEMPIERE__HR_LISTLINE.COL_8` |  |  |
| `CREATED` | `ADEMPIERE__HR_LISTLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_LISTLINE.CREATEDBY` |  |  |
| `HR_LISTLINE_ID` | `ADEMPIERE__HR_LISTLINE.HR_LISTLINE_ID` |  |  |
| `HR_LISTVERSION_ID` | `ADEMPIERE__HR_LISTLINE.HR_LISTVERSION_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_LISTLINE.ISACTIVE` |  |  |
| `MAXVALUE` | `ADEMPIERE__HR_LISTLINE.MAXVALUE` |  |  |
| `MINVALUE` | `ADEMPIERE__HR_LISTLINE.MINVALUE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_LISTLINE.UPDATED` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_LISTLINE.AD_CLIENT_ID` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_LISTLINE.UPDATEDBY` |  |  |
| `HR_LISTLINE_UU` | `ADEMPIERE__HR_LISTLINE.HR_LISTLINE_UU` |  |  |
