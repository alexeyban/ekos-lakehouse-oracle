---
title: "ADEMPIERE.MFA_REGISTEREDDEVICE"
order: 702
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.669fbe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.MFA_REGISTEREDDEVICE

<!-- ekos:manual id="source-adempiere.mfa_registereddevice" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `MFA_REGISTEREDDEVICE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `MFA_REGISTEREDDEVICE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `MFADEVICEIDENTIFIER` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `EXPIRATION` | `DATE` | null | yes |  |  |  |  |  |
| 13 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_MFAREGISTEREDDEVICE |

```mermaid
erDiagram
  ADEMPIERE_MFA_REGISTEREDDEVICE {
    NUMBER MFA_REGISTEREDDEVICE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    VARCHAR2 MFA_REGISTEREDDEVICE_UU
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    VARCHAR2 MFADEVICEIDENTIFIER
    DATE EXPIRATION
    VARCHAR2 HELP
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
  ADEMPIERE_MFA_REGISTEREDDEVICE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.MFA_REGISTEREDDEVICE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__MFA_REGISTEREDDEVICE](../../target/silver/tables/adempiere__mfa_registereddevice.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `MFA_REGISTEREDDEVICE_ID` | `ADEMPIERE__MFA_REGISTEREDDEVICE.MFA_REGISTEREDDEVICE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__MFA_REGISTEREDDEVICE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__MFA_REGISTEREDDEVICE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__MFA_REGISTEREDDEVICE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__MFA_REGISTEREDDEVICE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__MFA_REGISTEREDDEVICE.ISACTIVE` |  |  |
| `MFA_REGISTEREDDEVICE_UU` | `ADEMPIERE__MFA_REGISTEREDDEVICE.MFA_REGISTEREDDEVICE_UU` |  |  |
| `UPDATED` | `ADEMPIERE__MFA_REGISTEREDDEVICE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__MFA_REGISTEREDDEVICE.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__MFA_REGISTEREDDEVICE.AD_USER_ID` |  |  |
| `MFADEVICEIDENTIFIER` | `ADEMPIERE__MFA_REGISTEREDDEVICE.MFADEVICEIDENTIFIER` |  |  |
| `EXPIRATION` | `ADEMPIERE__MFA_REGISTEREDDEVICE.EXPIRATION` |  |  |
| `HELP` | `ADEMPIERE__MFA_REGISTEREDDEVICE.HELP` |  |  |
