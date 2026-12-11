---
title: "ADEMPIERE.R_REQUESTPROCESSOR"
order: 900
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.da79ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_REQUESTPROCESSOR

<!-- ekos:manual id="source-adempiere.r_requestprocessor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_REQUESTPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `FREQUENCY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 12 | `FREQUENCYTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 14 | `DATENEXTRUN` | `DATE` | null |  |  |  |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `OVERDUEALERTDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `OVERDUEASSIGNDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `SUPERVISOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 19 | `KEEPLOGDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 20 | `REMINDDAYS` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `INACTIVITYALERTDAYS` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `R_REQUESTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_ID](../../source/tables/adempiere.r_requesttype.md) |  |  |  |
| 23 | `R_REQUESTPROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 24 | `AD_SCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_ID](../../source/tables/adempiere.ad_schedule.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SCHEDULE](../../source/tables/adempiere.ad_schedule.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_RREQUESTPROCESSOR |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_RREQUESTPROCESSOR |
| → references | [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md) | R_REQUESTTYPE_ID → R_REQUESTTYPE_ID | RREQUESTTYPE_RREQUESTPROCESSOR |
| ← referenced by | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE](../../source/tables/adempiere.r_requestprocessor_route.md) | R_REQUESTPROCESSOR_ID → R_REQUESTPROCESSOR_ID | RREQUESTPROCESSOR_ROUTE |

```mermaid
erDiagram
  ADEMPIERE_R_REQUESTPROCESSOR {
    NUMBER R_REQUESTPROCESSOR_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER FREQUENCY
    CHAR FREQUENCYTYPE
    DATE DATELASTRUN
    DATE DATENEXTRUN
    CHAR PROCESSING
    NUMBER OVERDUEALERTDAYS
    NUMBER OVERDUEASSIGNDAYS
    NUMBER SUPERVISOR_ID FK
    NUMBER KEEPLOGDAYS
    NUMBER REMINDDAYS
    NUMBER INACTIVITYALERTDAYS
    NUMBER R_REQUESTTYPE_ID FK
    VARCHAR2 R_REQUESTPROCESSOR_UU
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
  ADEMPIERE_R_REQUESTTYPE {
    NUMBER R_REQUESTTYPE_ID PK
    NUMBER R_STATUSCATEGORY_ID FK
  }
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE {
    NUMBER R_REQUESTPROCESSOR_ROUTE_ID PK
    NUMBER R_REQUESTPROCESSOR_ID FK
    NUMBER AD_USER_ID FK
    NUMBER R_REQUESTTYPE_ID FK
  }
  ADEMPIERE_R_REQUESTPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_R_REQUESTPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_R_REQUESTPROCESSOR }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--|| ADEMPIERE_R_REQUESTPROCESSOR : "R_REQUESTPROCESSOR_ID"
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_REQUESTPROCESSOR](../../target/silver/tables/adempiere__r_requestprocessor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_REQUESTPROCESSOR_ID` | `ADEMPIERE__R_REQUESTPROCESSOR.R_REQUESTPROCESSOR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_REQUESTPROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_REQUESTPROCESSOR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_REQUESTPROCESSOR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_REQUESTPROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_REQUESTPROCESSOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_REQUESTPROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_REQUESTPROCESSOR.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_REQUESTPROCESSOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_REQUESTPROCESSOR.DESCRIPTION` |  |  |
| `FREQUENCY` | `ADEMPIERE__R_REQUESTPROCESSOR.FREQUENCY` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__R_REQUESTPROCESSOR.FREQUENCYTYPE` |  |  |
| `DATELASTRUN` | `ADEMPIERE__R_REQUESTPROCESSOR.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__R_REQUESTPROCESSOR.DATENEXTRUN` |  |  |
| `PROCESSING` | `ADEMPIERE__R_REQUESTPROCESSOR.PROCESSING` |  |  |
| `OVERDUEALERTDAYS` | `ADEMPIERE__R_REQUESTPROCESSOR.OVERDUEALERTDAYS` |  |  |
| `OVERDUEASSIGNDAYS` | `ADEMPIERE__R_REQUESTPROCESSOR.OVERDUEASSIGNDAYS` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__R_REQUESTPROCESSOR.SUPERVISOR_ID` |  |  |
| `KEEPLOGDAYS` | `ADEMPIERE__R_REQUESTPROCESSOR.KEEPLOGDAYS` |  |  |
| `REMINDDAYS` | `ADEMPIERE__R_REQUESTPROCESSOR.REMINDDAYS` |  |  |
| `INACTIVITYALERTDAYS` | `ADEMPIERE__R_REQUESTPROCESSOR.INACTIVITYALERTDAYS` |  |  |
| `R_REQUESTTYPE_ID` | `ADEMPIERE__R_REQUESTPROCESSOR.R_REQUESTTYPE_ID` |  |  |
| `R_REQUESTPROCESSOR_UU` | `ADEMPIERE__R_REQUESTPROCESSOR.R_REQUESTPROCESSOR_UU` |  |  |
| `AD_SCHEDULE_ID` | `ADEMPIERE__R_REQUESTPROCESSOR.AD_SCHEDULE_ID` |  |  |
