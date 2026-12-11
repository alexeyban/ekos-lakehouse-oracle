---
title: "ADEMPIERE.AD_ALERTPROCESSOR"
order: 101
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.83b375
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ALERTPROCESSOR

<!-- ekos:manual id="source-adempiere.ad_alertprocessor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ALERTPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `FREQUENCYTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 12 | `FREQUENCY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 14 | `DATENEXTRUN` | `DATE` | null |  |  |  |  |  |  |
| 15 | `SUPERVISOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 16 | `KEEPLOGDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `AD_ALERTPROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `AD_SCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_ID](../../source/tables/adempiere.ad_schedule.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SCHEDULE](../../source/tables/adempiere.ad_schedule.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_ADALERTPROCESSOR |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_CALERTPROCESSOR |
| ← referenced by | [ADEMPIERE.AD_ALERT](../../source/tables/adempiere.ad_alert.md) | AD_ALERTPROCESSOR_ID → AD_ALERTPROCESSOR_ID | CALERTPROCESSOR_ADALERT |

```mermaid
erDiagram
  ADEMPIERE_AD_ALERTPROCESSOR {
    NUMBER AD_ALERTPROCESSOR_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR FREQUENCYTYPE
    NUMBER FREQUENCY
    DATE DATELASTRUN
    DATE DATENEXTRUN
    NUMBER SUPERVISOR_ID FK
    NUMBER KEEPLOGDAYS
    CHAR PROCESSING
    VARCHAR2 AD_ALERTPROCESSOR_UU
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_AD_SCHEDULE {
    NUMBER AD_SCHEDULE_ID PK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_ALERT {
    NUMBER AD_ALERT_ID PK
    NUMBER AD_ALERTPROCESSOR_ID FK
  }
  ADEMPIERE_AD_ALERTPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_AD_ALERTPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_ALERT }o--o| ADEMPIERE_AD_ALERTPROCESSOR : "AD_ALERTPROCESSOR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ALERTPROCESSOR](../../target/silver/tables/adempiere__ad_alertprocessor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ALERTPROCESSOR_ID` | `ADEMPIERE__AD_ALERTPROCESSOR.AD_ALERTPROCESSOR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ALERTPROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ALERTPROCESSOR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ALERTPROCESSOR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ALERTPROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ALERTPROCESSOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ALERTPROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ALERTPROCESSOR.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ALERTPROCESSOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ALERTPROCESSOR.DESCRIPTION` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__AD_ALERTPROCESSOR.FREQUENCYTYPE` |  |  |
| `FREQUENCY` | `ADEMPIERE__AD_ALERTPROCESSOR.FREQUENCY` |  |  |
| `DATELASTRUN` | `ADEMPIERE__AD_ALERTPROCESSOR.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__AD_ALERTPROCESSOR.DATENEXTRUN` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__AD_ALERTPROCESSOR.SUPERVISOR_ID` |  |  |
| `KEEPLOGDAYS` | `ADEMPIERE__AD_ALERTPROCESSOR.KEEPLOGDAYS` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_ALERTPROCESSOR.PROCESSING` |  |  |
| `AD_ALERTPROCESSOR_UU` | `ADEMPIERE__AD_ALERTPROCESSOR.AD_ALERTPROCESSOR_UU` |  |  |
| `AD_SCHEDULE_ID` | `ADEMPIERE__AD_ALERTPROCESSOR.AD_SCHEDULE_ID` |  |  |
