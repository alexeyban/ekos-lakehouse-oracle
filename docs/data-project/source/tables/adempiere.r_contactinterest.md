---
title: "ADEMPIERE.R_CONTACTINTEREST"
order: 885
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0c6805
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_CONTACTINTEREST

<!-- ekos:manual id="source-adempiere.r_contactinterest" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_INTERESTAREA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.R_INTERESTAREA.R_INTERESTAREA_ID](../../source/tables/adempiere.r_interestarea.md) |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `SUBSCRIBEDATE` | `DATE` | null |  |  |  |  |  |  |
| 10 | `OPTOUTDATE` | `DATE` | null |  |  |  |  |  |  |
| 11 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `R_CONTACTINTEREST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_RCONTACTINTEREST |
| → references | [ADEMPIERE.R_INTERESTAREA](../../source/tables/adempiere.r_interestarea.md) | R_INTERESTAREA_ID → R_INTERESTAREA_ID | RINTERESTAREA_RCONTACTINTEREST |

```mermaid
erDiagram
  ADEMPIERE_R_CONTACTINTEREST {
    NUMBER R_INTERESTAREA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE SUBSCRIBEDATE
    DATE OPTOUTDATE
    NUMBER AD_USER_ID PK,FK
    VARCHAR2 R_CONTACTINTEREST_UU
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
  ADEMPIERE_R_INTERESTAREA {
    NUMBER R_INTERESTAREA_ID PK
  }
  ADEMPIERE_R_CONTACTINTEREST }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_CONTACTINTEREST }o--|| ADEMPIERE_R_INTERESTAREA : "R_INTERESTAREA_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_CONTACTINTEREST` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__R_CONTACTINTEREST](../../target/silver/tables/adempiere__r_contactinterest.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_INTERESTAREA_ID` | `ADEMPIERE__R_CONTACTINTEREST.R_INTERESTAREA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_CONTACTINTEREST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_CONTACTINTEREST.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_CONTACTINTEREST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_CONTACTINTEREST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_CONTACTINTEREST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_CONTACTINTEREST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_CONTACTINTEREST.UPDATEDBY` |  |  |
| `SUBSCRIBEDATE` | `ADEMPIERE__R_CONTACTINTEREST.SUBSCRIBEDATE` |  |  |
| `OPTOUTDATE` | `ADEMPIERE__R_CONTACTINTEREST.OPTOUTDATE` |  |  |
| `AD_USER_ID` | `ADEMPIERE__R_CONTACTINTEREST.AD_USER_ID` |  |  |
| `R_CONTACTINTEREST_UU` | `ADEMPIERE__R_CONTACTINTEREST.R_CONTACTINTEREST_UU` |  |  |
