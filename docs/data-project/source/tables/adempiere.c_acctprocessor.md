---
title: "ADEMPIERE.C_ACCTPROCESSOR"
order: 447
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.891f6b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ACCTPROCESSOR

<!-- ekos:manual id="source-adempiere.c_acctprocessor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ACCTPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `FREQUENCYTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 12 | `FREQUENCY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 14 | `DATENEXTRUN` | `DATE` | null |  |  |  |  |  |  |
| 15 | `SUPERVISOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 16 | `KEEPLOGDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 19 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 20 | `C_ACCTPROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `AD_SCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_ID](../../source/tables/adempiere.ad_schedule.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SCHEDULE](../../source/tables/adempiere.ad_schedule.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_CACCTPROCESSOR |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_CACCTPROCESSOR |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_CACCTPROCESSOR |
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CACCTPROCESSOR |

```mermaid
erDiagram
  ADEMPIERE_C_ACCTPROCESSOR {
    NUMBER C_ACCTPROCESSOR_ID PK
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
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 C_ACCTPROCESSOR_UU
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_AD_SCHEDULE {
    NUMBER AD_SCHEDULE_ID PK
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
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_C_ACCTPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_C_ACCTPROCESSOR }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_C_ACCTPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_C_ACCTPROCESSOR }o--o| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ACCTPROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ACCTPROCESSOR](../../target/silver/tables/adempiere__c_acctprocessor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ACCTPROCESSOR_ID` | `ADEMPIERE__C_ACCTPROCESSOR.C_ACCTPROCESSOR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_ACCTPROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ACCTPROCESSOR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ACCTPROCESSOR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_ACCTPROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ACCTPROCESSOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_ACCTPROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ACCTPROCESSOR.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_ACCTPROCESSOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_ACCTPROCESSOR.DESCRIPTION` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__C_ACCTPROCESSOR.FREQUENCYTYPE` |  |  |
| `FREQUENCY` | `ADEMPIERE__C_ACCTPROCESSOR.FREQUENCY` |  |  |
| `DATELASTRUN` | `ADEMPIERE__C_ACCTPROCESSOR.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__C_ACCTPROCESSOR.DATENEXTRUN` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__C_ACCTPROCESSOR.SUPERVISOR_ID` |  |  |
| `KEEPLOGDAYS` | `ADEMPIERE__C_ACCTPROCESSOR.KEEPLOGDAYS` |  |  |
| `PROCESSING` | `ADEMPIERE__C_ACCTPROCESSOR.PROCESSING` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_ACCTPROCESSOR.C_ACCTSCHEMA_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__C_ACCTPROCESSOR.AD_TABLE_ID` |  |  |
| `C_ACCTPROCESSOR_UU` | `ADEMPIERE__C_ACCTPROCESSOR.C_ACCTPROCESSOR_UU` |  |  |
| `AD_SCHEDULE_ID` | `ADEMPIERE__C_ACCTPROCESSOR.AD_SCHEDULE_ID` |  |  |
