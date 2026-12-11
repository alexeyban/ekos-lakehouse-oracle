---
title: "ADEMPIERE.AD_USER_SUBSTITUTE"
order: 312
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0567ea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USER_SUBSTITUTE

<!-- ekos:manual id="source-adempiere.ad_user_substitute" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USER_SUBSTITUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `SUBSTITUTE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 14 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 15 | `AD_USER_SUBSTITUTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUBSTITUTE_ID → AD_USER_ID | ADUSERSUB_AD_USERSUB |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERSUB |

```mermaid
erDiagram
  ADEMPIERE_AD_USER_SUBSTITUTE {
    NUMBER AD_USER_SUBSTITUTE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER SUBSTITUTE_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    VARCHAR2 AD_USER_SUBSTITUTE_UU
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
  ADEMPIERE_AD_USER_SUBSTITUTE }o--|| ADEMPIERE_AD_USER : "SUBSTITUTE_ID"
  ADEMPIERE_AD_USER_SUBSTITUTE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USER_SUBSTITUTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USER_SUBSTITUTE](../../target/silver/tables/adempiere__ad_user_substitute.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USER_SUBSTITUTE_ID` | `ADEMPIERE__AD_USER_SUBSTITUTE.AD_USER_SUBSTITUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USER_SUBSTITUTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USER_SUBSTITUTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USER_SUBSTITUTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USER_SUBSTITUTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USER_SUBSTITUTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USER_SUBSTITUTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USER_SUBSTITUTE.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USER_SUBSTITUTE.AD_USER_ID` |  |  |
| `NAME` | `ADEMPIERE__AD_USER_SUBSTITUTE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USER_SUBSTITUTE.DESCRIPTION` |  |  |
| `SUBSTITUTE_ID` | `ADEMPIERE__AD_USER_SUBSTITUTE.SUBSTITUTE_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__AD_USER_SUBSTITUTE.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__AD_USER_SUBSTITUTE.VALIDTO` |  |  |
| `AD_USER_SUBSTITUTE_UU` | `ADEMPIERE__AD_USER_SUBSTITUTE.AD_USER_SUBSTITUTE_UU` |  |  |
