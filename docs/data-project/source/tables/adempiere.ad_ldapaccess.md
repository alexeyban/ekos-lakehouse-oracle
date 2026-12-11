---
title: "ADEMPIERE.AD_LDAPACCESS"
order: 172
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8309ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LDAPACCESS

<!-- ekos:manual id="source-adempiere.ad_ldapaccess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LDAPACCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_LDAPPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_LDAPPROCESSOR.AD_LDAPPROCESSOR_ID](../../source/tables/adempiere.ad_ldapprocessor.md) |  |  |  |
| 10 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `R_INTERESTAREA_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_INTERESTAREA.R_INTERESTAREA_ID](../../source/tables/adempiere.r_interestarea.md) |  |  |  |
| 12 | `ISERROR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `SUMMARY` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `AD_LDAPACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LDAPPROCESSOR](../../source/tables/adempiere.ad_ldapprocessor.md) | AD_LDAPPROCESSOR_ID → AD_LDAPPROCESSOR_ID | ADLDAPPROCESSOR_ADLDAPACCESS |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADLDAPACCESS |
| → references | [ADEMPIERE.R_INTERESTAREA](../../source/tables/adempiere.r_interestarea.md) | R_INTERESTAREA_ID → R_INTERESTAREA_ID | RINTERESTAREA_ADLDAPACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_LDAPACCESS {
    NUMBER AD_LDAPACCESS_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_LDAPPROCESSOR_ID FK
    NUMBER AD_USER_ID FK
    NUMBER R_INTERESTAREA_ID FK
    CHAR ISERROR
    VARCHAR2 SUMMARY
    VARCHAR2 DESCRIPTION
    VARCHAR2 AD_LDAPACCESS_UU
  }
  ADEMPIERE_AD_LDAPPROCESSOR {
    NUMBER AD_LDAPPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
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
  ADEMPIERE_AD_LDAPACCESS }o--|| ADEMPIERE_AD_LDAPPROCESSOR : "AD_LDAPPROCESSOR_ID"
  ADEMPIERE_AD_LDAPACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_LDAPACCESS }o--o| ADEMPIERE_R_INTERESTAREA : "R_INTERESTAREA_ID"
  ADEMPIERE_AD_LDAPPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LDAPACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LDAPACCESS](../../target/silver/tables/adempiere__ad_ldapaccess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LDAPACCESS_ID` | `ADEMPIERE__AD_LDAPACCESS.AD_LDAPACCESS_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LDAPACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LDAPACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LDAPACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_LDAPACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LDAPACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LDAPACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LDAPACCESS.UPDATEDBY` |  |  |
| `AD_LDAPPROCESSOR_ID` | `ADEMPIERE__AD_LDAPACCESS.AD_LDAPPROCESSOR_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_LDAPACCESS.AD_USER_ID` |  |  |
| `R_INTERESTAREA_ID` | `ADEMPIERE__AD_LDAPACCESS.R_INTERESTAREA_ID` |  |  |
| `ISERROR` | `ADEMPIERE__AD_LDAPACCESS.ISERROR` |  |  |
| `SUMMARY` | `ADEMPIERE__AD_LDAPACCESS.SUMMARY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LDAPACCESS.DESCRIPTION` |  |  |
| `AD_LDAPACCESS_UU` | `ADEMPIERE__AD_LDAPACCESS.AD_LDAPACCESS_UU` |  |  |
