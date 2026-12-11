---
title: "ADEMPIERE.AD_LDAPPROCESSOR"
order: 173
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a80a7f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LDAPPROCESSOR

<!-- ekos:manual id="source-adempiere.ad_ldapprocessor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LDAPPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `LDAPPORT` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 13 | `DATENEXTRUN` | `DATE` | null |  |  |  |  |  |  |
| 14 | `SUPERVISOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 15 | `KEEPLOGDAYS` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `AD_LDAPPROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADLDAPPROCESSOR |
| ← referenced by | [ADEMPIERE.AD_LDAPACCESS](../../source/tables/adempiere.ad_ldapaccess.md) | AD_LDAPPROCESSOR_ID → AD_LDAPPROCESSOR_ID | ADLDAPPROCESSOR_ADLDAPACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_LDAPPROCESSOR {
    NUMBER AD_LDAPPROCESSOR_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER LDAPPORT
    DATE DATELASTRUN
    DATE DATENEXTRUN
    NUMBER SUPERVISOR_ID FK
    NUMBER KEEPLOGDAYS
    CHAR PROCESSING
    VARCHAR2 AD_LDAPPROCESSOR_UU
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
  ADEMPIERE_AD_LDAPACCESS {
    NUMBER AD_LDAPACCESS_ID PK
    NUMBER AD_LDAPPROCESSOR_ID FK
    NUMBER AD_USER_ID FK
    NUMBER R_INTERESTAREA_ID FK
  }
  ADEMPIERE_AD_LDAPPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_LDAPACCESS }o--|| ADEMPIERE_AD_LDAPPROCESSOR : "AD_LDAPPROCESSOR_ID"
  ADEMPIERE_AD_LDAPACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LDAPPROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LDAPPROCESSOR](../../target/silver/tables/adempiere__ad_ldapprocessor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LDAPPROCESSOR_ID` | `ADEMPIERE__AD_LDAPPROCESSOR.AD_LDAPPROCESSOR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LDAPPROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LDAPPROCESSOR.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_LDAPPROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LDAPPROCESSOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LDAPPROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LDAPPROCESSOR.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LDAPPROCESSOR.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_LDAPPROCESSOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LDAPPROCESSOR.DESCRIPTION` |  |  |
| `LDAPPORT` | `ADEMPIERE__AD_LDAPPROCESSOR.LDAPPORT` |  |  |
| `DATELASTRUN` | `ADEMPIERE__AD_LDAPPROCESSOR.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__AD_LDAPPROCESSOR.DATENEXTRUN` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__AD_LDAPPROCESSOR.SUPERVISOR_ID` |  |  |
| `KEEPLOGDAYS` | `ADEMPIERE__AD_LDAPPROCESSOR.KEEPLOGDAYS` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_LDAPPROCESSOR.PROCESSING` |  |  |
| `AD_LDAPPROCESSOR_UU` | `ADEMPIERE__AD_LDAPPROCESSOR.AD_LDAPPROCESSOR_UU` |  |  |
