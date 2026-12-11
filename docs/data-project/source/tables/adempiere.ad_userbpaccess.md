---
title: "ADEMPIERE.AD_USERBPACCESS"
order: 296
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1c3772
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERBPACCESS

<!-- ekos:manual id="source-adempiere.ad_userbpaccess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERBPACCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `BPACCESSTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `R_REQUESTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_ID](../../source/tables/adempiere.r_requesttype.md) |  |  |  |
| 12 | `DOCBASETYPE` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `AD_USERBPACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERBPACCESS |
| → references | [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md) | R_REQUESTTYPE_ID → R_REQUESTTYPE_ID | RREQUESTTYPE_ADUSERBPACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_USERBPACCESS {
    NUMBER AD_USERBPACCESS_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    CHAR BPACCESSTYPE
    NUMBER R_REQUESTTYPE_ID FK
    VARCHAR2 DOCBASETYPE
    VARCHAR2 AD_USERBPACCESS_UU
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
  ADEMPIERE_AD_USERBPACCESS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERBPACCESS }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERBPACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERBPACCESS](../../target/silver/tables/adempiere__ad_userbpaccess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERBPACCESS_ID` | `ADEMPIERE__AD_USERBPACCESS.AD_USERBPACCESS_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERBPACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERBPACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERBPACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERBPACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERBPACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERBPACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERBPACCESS.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERBPACCESS.AD_USER_ID` |  |  |
| `BPACCESSTYPE` | `ADEMPIERE__AD_USERBPACCESS.BPACCESSTYPE` |  |  |
| `R_REQUESTTYPE_ID` | `ADEMPIERE__AD_USERBPACCESS.R_REQUESTTYPE_ID` |  |  |
| `DOCBASETYPE` | `ADEMPIERE__AD_USERBPACCESS.DOCBASETYPE` |  |  |
| `AD_USERBPACCESS_UU` | `ADEMPIERE__AD_USERBPACCESS.AD_USERBPACCESS_UU` |  |  |
