---
title: "ADEMPIERE.CM_CSTAGETTABLE"
order: 430
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2f5224
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CSTAGETTABLE

<!-- ekos:manual id="source-adempiere.cm_cstagettable" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CSTAGETTABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `CM_CSTAGE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_CSTAGE.CM_CSTAGE_ID](../../source/tables/adempiere.cm_cstage.md) |  |  |  |
| 12 | `CM_TEMPLATETABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_TEMPLATETABLE.CM_TEMPLATETABLE_ID](../../source/tables/adempiere.cm_templatetable.md) |  |  |  |
| 13 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `OTHERCLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `CM_CSTAGETTABLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CSTAGE](../../source/tables/adempiere.cm_cstage.md) | CM_CSTAGE_ID → CM_CSTAGE_ID | CMSTAGE_CMCSTAGETTABLE |
| → references | [ADEMPIERE.CM_TEMPLATETABLE](../../source/tables/adempiere.cm_templatetable.md) | CM_TEMPLATETABLE_ID → CM_TEMPLATETABLE_ID | CMTTABLE_CMSTAGETTABLE |

```mermaid
erDiagram
  ADEMPIERE_CM_CSTAGETTABLE {
    NUMBER CM_CSTAGETTABLE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER CM_CSTAGE_ID FK
    NUMBER CM_TEMPLATETABLE_ID FK
    NUMBER RECORD_ID
    VARCHAR2 WHERECLAUSE
    VARCHAR2 OTHERCLAUSE
    VARCHAR2 CM_CSTAGETTABLE_UU
  }
  ADEMPIERE_CM_CSTAGE {
    NUMBER CM_CSTAGE_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CSTAGELINK_ID FK
  }
  ADEMPIERE_CM_TEMPLATETABLE {
    NUMBER CM_TEMPLATETABLE_ID PK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_CM_CSTAGETTABLE }o--|| ADEMPIERE_CM_CSTAGE : "CM_CSTAGE_ID"
  ADEMPIERE_CM_CSTAGETTABLE }o--|| ADEMPIERE_CM_TEMPLATETABLE : "CM_TEMPLATETABLE_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_CSTAGE : "CM_CSTAGELINK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CSTAGETTABLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CSTAGETTABLE](../../target/silver/tables/adempiere__cm_cstagettable.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CSTAGETTABLE_ID` | `ADEMPIERE__CM_CSTAGETTABLE.CM_CSTAGETTABLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CSTAGETTABLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CSTAGETTABLE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CSTAGETTABLE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CSTAGETTABLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CSTAGETTABLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CSTAGETTABLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CSTAGETTABLE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_CSTAGETTABLE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CSTAGETTABLE.DESCRIPTION` |  |  |
| `CM_CSTAGE_ID` | `ADEMPIERE__CM_CSTAGETTABLE.CM_CSTAGE_ID` |  |  |
| `CM_TEMPLATETABLE_ID` | `ADEMPIERE__CM_CSTAGETTABLE.CM_TEMPLATETABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__CM_CSTAGETTABLE.RECORD_ID` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__CM_CSTAGETTABLE.WHERECLAUSE` |  |  |
| `OTHERCLAUSE` | `ADEMPIERE__CM_CSTAGETTABLE.OTHERCLAUSE` |  |  |
| `CM_CSTAGETTABLE_UU` | `ADEMPIERE__CM_CSTAGETTABLE.CM_CSTAGETTABLE_UU` |  |  |
