---
title: "ADEMPIERE.R_REQUESTPROCESSOR_ROUTE"
order: 901
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.451f3a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_REQUESTPROCESSOR_ROUTE

<!-- ekos:manual id="source-adempiere.r_requestprocessor_route" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_REQUESTPROCESSOR_ROUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `R_REQUESTPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.R_REQUESTPROCESSOR_ID](../../source/tables/adempiere.r_requestprocessor.md) |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `KEYWORD` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `R_REQUESTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_ID](../../source/tables/adempiere.r_requesttype.md) |  |  |  |
| 14 | `R_REQUESTPROCESSOR_ROUTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_RREQUESTPROCESSORROUTE |
| → references | [ADEMPIERE.R_REQUESTPROCESSOR](../../source/tables/adempiere.r_requestprocessor.md) | R_REQUESTPROCESSOR_ID → R_REQUESTPROCESSOR_ID | RREQUESTPROCESSOR_ROUTE |
| → references | [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md) | R_REQUESTTYPE_ID → R_REQUESTTYPE_ID | RREQUESTTYPE_RPROCESSORRULE |

```mermaid
erDiagram
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE {
    NUMBER R_REQUESTPROCESSOR_ROUTE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER R_REQUESTPROCESSOR_ID FK
    NUMBER SEQNO
    VARCHAR2 KEYWORD
    NUMBER AD_USER_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    VARCHAR2 R_REQUESTPROCESSOR_ROUTE_UU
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
  ADEMPIERE_R_REQUESTPROCESSOR {
    NUMBER R_REQUESTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_R_REQUESTTYPE {
    NUMBER R_REQUESTTYPE_ID PK
    NUMBER R_STATUSCATEGORY_ID FK
  }
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--|| ADEMPIERE_R_REQUESTPROCESSOR : "R_REQUESTPROCESSOR_ID"
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUESTPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_R_REQUESTPROCESSOR }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_REQUESTPROCESSOR_ROUTE](../../target/silver/tables/adempiere__r_requestprocessor_route.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_REQUESTPROCESSOR_ROUTE_ID` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.R_REQUESTPROCESSOR_ROUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.UPDATEDBY` |  |  |
| `R_REQUESTPROCESSOR_ID` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.R_REQUESTPROCESSOR_ID` |  |  |
| `SEQNO` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.SEQNO` |  |  |
| `KEYWORD` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.KEYWORD` |  |  |
| `AD_USER_ID` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.AD_USER_ID` |  |  |
| `R_REQUESTTYPE_ID` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.R_REQUESTTYPE_ID` |  |  |
| `R_REQUESTPROCESSOR_ROUTE_UU` | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.R_REQUESTPROCESSOR_ROUTE_UU` |  |  |
