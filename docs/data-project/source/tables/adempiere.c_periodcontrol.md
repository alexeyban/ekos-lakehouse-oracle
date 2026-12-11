---
title: "ADEMPIERE.C_PERIODCONTROL"
order: 572
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2701c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PERIODCONTROL

<!-- ekos:manual id="source-adempiere.c_periodcontrol" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PERIODCONTROL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_PERIOD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../source/tables/adempiere.c_period.md) |  |  |  |
| 10 | `DOCBASETYPE` | `CHAR(3)` | NOT NULL |  |  |  |  |  | C_Reference_ID=183 |
| 11 | `PERIODSTATUS` | `CHAR(1)` | null |  |  |  |  |  |  |
| 12 | `PERIODACTION` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `C_PERIODCONTROL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_PERIOD_ID → C_PERIOD_ID | C_PERIOD_PERIODCONTROL |

```mermaid
erDiagram
  ADEMPIERE_C_PERIODCONTROL {
    NUMBER C_PERIODCONTROL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_PERIOD_ID FK
    CHAR DOCBASETYPE "C_Reference_ID=183"
    CHAR PERIODSTATUS
    CHAR PERIODACTION
    CHAR PROCESSING
    VARCHAR2 C_PERIODCONTROL_UU
  }
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_C_PERIODCONTROL }o--|| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PERIODCONTROL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_PERIODCONTROL](../../target/silver/tables/adempiere__c_periodcontrol.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PERIODCONTROL_ID` | `ADEMPIERE__C_PERIODCONTROL.C_PERIODCONTROL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PERIODCONTROL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PERIODCONTROL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PERIODCONTROL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PERIODCONTROL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PERIODCONTROL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PERIODCONTROL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PERIODCONTROL.UPDATEDBY` |  |  |
| `C_PERIOD_ID` | `ADEMPIERE__C_PERIODCONTROL.C_PERIOD_ID` |  |  |
| `DOCBASETYPE` | `ADEMPIERE__C_PERIODCONTROL.DOCBASETYPE` |  |  |
| `PERIODSTATUS` | `ADEMPIERE__C_PERIODCONTROL.PERIODSTATUS` |  |  |
| `PERIODACTION` | `ADEMPIERE__C_PERIODCONTROL.PERIODACTION` |  |  |
| `PROCESSING` | `ADEMPIERE__C_PERIODCONTROL.PROCESSING` |  |  |
| `C_PERIODCONTROL_UU` | `ADEMPIERE__C_PERIODCONTROL.C_PERIODCONTROL_UU` |  |  |
