---
title: "ADEMPIERE.MFA_REGISTRATION"
order: 703
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4e9014
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.MFA_REGISTRATION

<!-- ekos:manual id="source-adempiere.mfa_registration" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `MFA_REGISTRATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `NAME` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `MFA_REGISTRATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `MFA_METHOD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.MFA_METHOD.MFA_METHOD_ID](../../source/tables/adempiere.mfa_method.md) |  |  |  |
| 13 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 14 | `MFASECRET` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  | credential |  |
| 15 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `MFAVALIDATEDAT` | `DATE` | null | yes |  |  |  |  |  |
| 17 | `MFAUNREGISTEREDAT` | `DATE` | null | yes |  |  |  |  |  |
| 18 | `ISUSERMFAPREFERRED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `EXPIRATION` | `DATE` | null | yes |  |  |  |  |  |
| 20 | `PARAMETERVALUE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `MFALASTSECRET` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  | credential |  |
| 22 | `LASTSUCCESS` | `DATE` | null | yes |  |  |  |  |  |
| 23 | `LASTFAILURE` | `DATE` | null | yes |  |  |  |  |  |
| 24 | `FAILEDLOGINCOUNT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_MFAREGISTRATION |
| → references | [ADEMPIERE.MFA_METHOD](../../source/tables/adempiere.mfa_method.md) | MFA_METHOD_ID → MFA_METHOD_ID | MFAMETHOD_MFAREGISTRATION |

```mermaid
erDiagram
  ADEMPIERE_MFA_REGISTRATION {
    NUMBER MFA_REGISTRATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 NAME
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 MFA_REGISTRATION_UU
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER MFA_METHOD_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 MFASECRET
    CHAR ISVALID
    DATE MFAVALIDATEDAT
    DATE MFAUNREGISTEREDAT
    CHAR ISUSERMFAPREFERRED
    DATE EXPIRATION
    VARCHAR2 PARAMETERVALUE
    VARCHAR2 MFALASTSECRET
    DATE LASTSUCCESS
    DATE LASTFAILURE
    NUMBER FAILEDLOGINCOUNT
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
  ADEMPIERE_MFA_METHOD {
    NUMBER MFA_METHOD_ID PK
    NUMBER R_MAILTEXT_ID FK
    NUMBER MFA_ELEMENTPRM_ID FK
  }
  ADEMPIERE_MFA_REGISTRATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_MFA_REGISTRATION }o--|| ADEMPIERE_MFA_METHOD : "MFA_METHOD_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.MFA_REGISTRATION` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__MFA_REGISTRATION](../../target/silver/tables/adempiere__mfa_registration.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `MFA_REGISTRATION_ID` | `ADEMPIERE__MFA_REGISTRATION.MFA_REGISTRATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__MFA_REGISTRATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__MFA_REGISTRATION.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__MFA_REGISTRATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__MFA_REGISTRATION.CREATEDBY` |  |  |
| `NAME` | `ADEMPIERE__MFA_REGISTRATION.NAME` |  |  |
| `HELP` | `ADEMPIERE__MFA_REGISTRATION.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__MFA_REGISTRATION.ISACTIVE` |  |  |
| `MFA_REGISTRATION_UU` | `ADEMPIERE__MFA_REGISTRATION.MFA_REGISTRATION_UU` |  |  |
| `UPDATED` | `ADEMPIERE__MFA_REGISTRATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__MFA_REGISTRATION.UPDATEDBY` |  |  |
| `MFA_METHOD_ID` | `ADEMPIERE__MFA_REGISTRATION.MFA_METHOD_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__MFA_REGISTRATION.AD_USER_ID` |  |  |
| `MFASECRET` | `ADEMPIERE__MFA_REGISTRATION.MFASECRET` |  |  |
| `ISVALID` | `ADEMPIERE__MFA_REGISTRATION.ISVALID` |  |  |
| `MFAVALIDATEDAT` | `ADEMPIERE__MFA_REGISTRATION.MFAVALIDATEDAT` |  |  |
| `MFAUNREGISTEREDAT` | `ADEMPIERE__MFA_REGISTRATION.MFAUNREGISTEREDAT` |  |  |
| `ISUSERMFAPREFERRED` | `ADEMPIERE__MFA_REGISTRATION.ISUSERMFAPREFERRED` |  |  |
| `EXPIRATION` | `ADEMPIERE__MFA_REGISTRATION.EXPIRATION` |  |  |
| `PARAMETERVALUE` | `ADEMPIERE__MFA_REGISTRATION.PARAMETERVALUE` |  |  |
| `MFALASTSECRET` | `ADEMPIERE__MFA_REGISTRATION.MFALASTSECRET` |  |  |
| `LASTSUCCESS` | `ADEMPIERE__MFA_REGISTRATION.LASTSUCCESS` |  |  |
| `LASTFAILURE` | `ADEMPIERE__MFA_REGISTRATION.LASTFAILURE` |  |  |
| `FAILEDLOGINCOUNT` | `ADEMPIERE__MFA_REGISTRATION.FAILEDLOGINCOUNT` |  |  |
