---
title: "ADEMPIERE.W_CLICK"
order: 941
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.60b93d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_CLICK

<!-- ekos:manual id="source-adempiere.w_click" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_CLICK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `TARGETURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 10 | `REFERRER` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 11 | `REMOTE_HOST` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 12 | `REMOTE_ADDR` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `USERAGENT` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `ACCEPTLANGUAGE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `W_CLICKCOUNT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.W_CLICKCOUNT.W_CLICKCOUNT_ID](../../source/tables/adempiere.w_clickcount.md) |  |  |  |
| 17 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 18 | `EMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 19 | `W_CLICK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_WCLICK |
| → references | [ADEMPIERE.W_CLICKCOUNT](../../source/tables/adempiere.w_clickcount.md) | W_CLICKCOUNT_ID → W_CLICKCOUNT_ID | WCLICKCOUNT_WCLICK |

```mermaid
erDiagram
  ADEMPIERE_W_CLICK {
    NUMBER W_CLICK_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 TARGETURL
    VARCHAR2 REFERRER
    VARCHAR2 REMOTE_HOST
    VARCHAR2 REMOTE_ADDR
    VARCHAR2 USERAGENT
    VARCHAR2 ACCEPTLANGUAGE
    CHAR PROCESSED
    NUMBER W_CLICKCOUNT_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 EMAIL
    VARCHAR2 W_CLICK_UU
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
  ADEMPIERE_W_CLICKCOUNT {
    NUMBER W_CLICKCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_W_CLICK }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_CLICK }o--o| ADEMPIERE_W_CLICKCOUNT : "W_CLICKCOUNT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_CLICK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_CLICK](../../target/silver/tables/adempiere__w_click.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_CLICK_ID` | `ADEMPIERE__W_CLICK.W_CLICK_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_CLICK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_CLICK.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_CLICK.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_CLICK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_CLICK.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_CLICK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_CLICK.UPDATEDBY` |  |  |
| `TARGETURL` | `ADEMPIERE__W_CLICK.TARGETURL` |  |  |
| `REFERRER` | `ADEMPIERE__W_CLICK.REFERRER` |  |  |
| `REMOTE_HOST` | `ADEMPIERE__W_CLICK.REMOTE_HOST` |  |  |
| `REMOTE_ADDR` | `ADEMPIERE__W_CLICK.REMOTE_ADDR` |  |  |
| `USERAGENT` | `ADEMPIERE__W_CLICK.USERAGENT` |  |  |
| `ACCEPTLANGUAGE` | `ADEMPIERE__W_CLICK.ACCEPTLANGUAGE` |  |  |
| `PROCESSED` | `ADEMPIERE__W_CLICK.PROCESSED` |  |  |
| `W_CLICKCOUNT_ID` | `ADEMPIERE__W_CLICK.W_CLICKCOUNT_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__W_CLICK.AD_USER_ID` |  |  |
| `EMAIL` | `ADEMPIERE__W_CLICK.EMAIL` |  |  |
| `W_CLICK_UU` | `ADEMPIERE__W_CLICK.W_CLICK_UU` |  |  |
