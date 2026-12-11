---
title: "ADEMPIERE.W_COUNTER"
order: 943
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3e50fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_COUNTER

<!-- ekos:manual id="source-adempiere.w_counter" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_COUNTER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `PAGEURL` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `REFERRER` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 11 | `REMOTE_HOST` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 12 | `REMOTE_ADDR` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `USERAGENT` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `ACCEPTLANGUAGE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `W_COUNTERCOUNT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.W_COUNTERCOUNT.W_COUNTERCOUNT_ID](../../source/tables/adempiere.w_countercount.md) |  |  |  |
| 17 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 18 | `EMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 19 | `W_COUNTER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_WCOUNTER |
| → references | [ADEMPIERE.W_COUNTERCOUNT](../../source/tables/adempiere.w_countercount.md) | W_COUNTERCOUNT_ID → W_COUNTERCOUNT_ID | WCOUNTERCOUNT_WCOUNTER |

```mermaid
erDiagram
  ADEMPIERE_W_COUNTER {
    NUMBER W_COUNTER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PAGEURL
    VARCHAR2 REFERRER
    VARCHAR2 REMOTE_HOST
    VARCHAR2 REMOTE_ADDR
    VARCHAR2 USERAGENT
    VARCHAR2 ACCEPTLANGUAGE
    CHAR PROCESSED
    NUMBER W_COUNTERCOUNT_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 EMAIL
    VARCHAR2 W_COUNTER_UU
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
  ADEMPIERE_W_COUNTERCOUNT {
    NUMBER W_COUNTERCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_W_COUNTER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_COUNTER }o--o| ADEMPIERE_W_COUNTERCOUNT : "W_COUNTERCOUNT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_COUNTER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_COUNTER](../../target/silver/tables/adempiere__w_counter.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_COUNTER_ID` | `ADEMPIERE__W_COUNTER.W_COUNTER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_COUNTER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_COUNTER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_COUNTER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_COUNTER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_COUNTER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_COUNTER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_COUNTER.UPDATEDBY` |  |  |
| `PAGEURL` | `ADEMPIERE__W_COUNTER.PAGEURL` |  |  |
| `REFERRER` | `ADEMPIERE__W_COUNTER.REFERRER` |  |  |
| `REMOTE_HOST` | `ADEMPIERE__W_COUNTER.REMOTE_HOST` |  |  |
| `REMOTE_ADDR` | `ADEMPIERE__W_COUNTER.REMOTE_ADDR` |  |  |
| `USERAGENT` | `ADEMPIERE__W_COUNTER.USERAGENT` |  |  |
| `ACCEPTLANGUAGE` | `ADEMPIERE__W_COUNTER.ACCEPTLANGUAGE` |  |  |
| `PROCESSED` | `ADEMPIERE__W_COUNTER.PROCESSED` |  |  |
| `W_COUNTERCOUNT_ID` | `ADEMPIERE__W_COUNTER.W_COUNTERCOUNT_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__W_COUNTER.AD_USER_ID` |  |  |
| `EMAIL` | `ADEMPIERE__W_COUNTER.EMAIL` |  |  |
| `W_COUNTER_UU` | `ADEMPIERE__W_COUNTER.W_COUNTER_UU` |  |  |
