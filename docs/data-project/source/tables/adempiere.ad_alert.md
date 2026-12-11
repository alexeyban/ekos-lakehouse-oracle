---
title: "ADEMPIERE.AD_ALERT"
order: 100
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e53524
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ALERT

<!-- ekos:manual id="source-adempiere.ad_alert" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ALERT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ALERTMESSAGE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ENFORCECLIENTSECURITY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ENFORCEROLESECURITY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `AD_ALERTPROCESSOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ALERTPROCESSOR.AD_ALERTPROCESSOR_ID](../../source/tables/adempiere.ad_alertprocessor.md) |  |  |  |
| 16 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `AD_ALERT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `ALERTSUBJECT` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ALERTPROCESSOR](../../source/tables/adempiere.ad_alertprocessor.md) | AD_ALERTPROCESSOR_ID → AD_ALERTPROCESSOR_ID | CALERTPROCESSOR_ADALERT |
| ← referenced by | [ADEMPIERE.AD_ALERTRECIPIENT](../../source/tables/adempiere.ad_alertrecipient.md) | AD_ALERT_ID → AD_ALERT_ID | ADALERT_ADALERTRECIPIENT |
| ← referenced by | [ADEMPIERE.AD_ALERTRULE](../../source/tables/adempiere.ad_alertrule.md) | AD_ALERT_ID → AD_ALERT_ID | ADALTERT_ARALERTRULE |

```mermaid
erDiagram
  ADEMPIERE_AD_ALERT {
    NUMBER AD_ALERT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 ALERTMESSAGE
    CHAR ENFORCECLIENTSECURITY
    CHAR ENFORCEROLESECURITY
    NUMBER AD_ALERTPROCESSOR_ID FK
    CHAR ISVALID
    VARCHAR2 AD_ALERT_UU
    VARCHAR2 ALERTSUBJECT
  }
  ADEMPIERE_AD_ALERTPROCESSOR {
    NUMBER AD_ALERTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_AD_ALERTRECIPIENT {
    NUMBER AD_ALERTRECIPIENT_ID PK
    NUMBER AD_ALERT_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
  }
  ADEMPIERE_AD_ALERTRULE {
    NUMBER AD_ALERTRULE_ID PK
    NUMBER AD_ALERT_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_ALERT }o--o| ADEMPIERE_AD_ALERTPROCESSOR : "AD_ALERTPROCESSOR_ID"
  ADEMPIERE_AD_ALERTRECIPIENT }o--|| ADEMPIERE_AD_ALERT : "AD_ALERT_ID"
  ADEMPIERE_AD_ALERTRULE }o--|| ADEMPIERE_AD_ALERT : "AD_ALERT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ALERT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_ALERT](../../target/silver/tables/adempiere__ad_alert.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ALERT_ID` | `ADEMPIERE__AD_ALERT.AD_ALERT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ALERT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ALERT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ALERT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ALERT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ALERT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ALERT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ALERT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ALERT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ALERT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_ALERT.HELP` |  |  |
| `ALERTMESSAGE` | `ADEMPIERE__AD_ALERT.ALERTMESSAGE` |  |  |
| `ENFORCECLIENTSECURITY` | `ADEMPIERE__AD_ALERT.ENFORCECLIENTSECURITY` |  |  |
| `ENFORCEROLESECURITY` | `ADEMPIERE__AD_ALERT.ENFORCEROLESECURITY` |  |  |
| `AD_ALERTPROCESSOR_ID` | `ADEMPIERE__AD_ALERT.AD_ALERTPROCESSOR_ID` |  |  |
| `ISVALID` | `ADEMPIERE__AD_ALERT.ISVALID` |  |  |
| `AD_ALERT_UU` | `ADEMPIERE__AD_ALERT.AD_ALERT_UU` |  |  |
| `ALERTSUBJECT` | `ADEMPIERE__AD_ALERT.ALERTSUBJECT` |  |  |
