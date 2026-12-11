---
title: "ADEMPIERE.R_ISSUEUSER"
order: 895
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a2d85c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_ISSUEUSER

<!-- ekos:manual id="source-adempiere.r_issueuser" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_ISSUEUSER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `USERNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `R_ISSUEUSER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_RISSUEUSER |
| ← referenced by | [ADEMPIERE.AD_ISSUE](../../source/tables/adempiere.ad_issue.md) | R_ISSUEUSER_ID → R_ISSUEUSER_ID | RISSUEUSER_ADISSUE |
| ← referenced by | [ADEMPIERE.R_ISSUESOURCE](../../source/tables/adempiere.r_issuesource.md) | R_ISSUEUSER_ID → R_ISSUEUSER_ID | RISSUEUSER_RISSUESOURCE |

```mermaid
erDiagram
  ADEMPIERE_R_ISSUEUSER {
    NUMBER R_ISSUEUSER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 USERNAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_USER_ID FK
    VARCHAR2 R_ISSUEUSER_UU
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
  ADEMPIERE_AD_ISSUE {
    NUMBER AD_ISSUE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER R_REQUEST_ID FK
    NUMBER R_ISSUEKNOWN_ID FK
    NUMBER R_ISSUEPROJECT_ID FK
    NUMBER R_ISSUEUSER_ID FK
    NUMBER R_ISSUESYSTEM_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
  }
  ADEMPIERE_R_ISSUESOURCE {
    NUMBER R_ISSUESOURCE_ID PK
    NUMBER R_ISSUESYSTEM_ID FK
    NUMBER R_ISSUEPROJECT_ID FK
    NUMBER R_ISSUEUSER_ID FK
  }
  ADEMPIERE_R_ISSUEUSER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_ISSUEUSER : "R_ISSUEUSER_ID"
  ADEMPIERE_R_ISSUESOURCE }o--|| ADEMPIERE_R_ISSUEUSER : "R_ISSUEUSER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_ISSUEUSER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_ISSUEUSER](../../target/silver/tables/adempiere__r_issueuser.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_ISSUEUSER_ID` | `ADEMPIERE__R_ISSUEUSER.R_ISSUEUSER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_ISSUEUSER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_ISSUEUSER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_ISSUEUSER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_ISSUEUSER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_ISSUEUSER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_ISSUEUSER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_ISSUEUSER.UPDATEDBY` |  |  |
| `USERNAME` | `ADEMPIERE__R_ISSUEUSER.USERNAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_ISSUEUSER.DESCRIPTION` |  |  |
| `AD_USER_ID` | `ADEMPIERE__R_ISSUEUSER.AD_USER_ID` |  |  |
| `R_ISSUEUSER_UU` | `ADEMPIERE__R_ISSUEUSER.R_ISSUEUSER_UU` |  |  |
