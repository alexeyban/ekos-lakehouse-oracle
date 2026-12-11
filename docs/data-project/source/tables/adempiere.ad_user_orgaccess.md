---
title: "ADEMPIERE.AD_USER_ORGACCESS"
order: 310
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cda5e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USER_ORGACCESS

<!-- ekos:manual id="source-adempiere.ad_user_orgaccess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISREADONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `AD_USER_ORGACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADUSERORGACCESS |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERORGACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_USER_ORGACCESS {
    NUMBER AD_USER_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER AD_CLIENT_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISREADONLY
    VARCHAR2 AD_USER_ORGACCESS_UU
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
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
  ADEMPIERE_AD_USER_ORGACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER_ORGACCESS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USER_ORGACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USER_ORGACCESS](../../target/silver/tables/adempiere__ad_user_orgaccess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USER_ID` | `ADEMPIERE__AD_USER_ORGACCESS.AD_USER_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USER_ORGACCESS.AD_ORG_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USER_ORGACCESS.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USER_ORGACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USER_ORGACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USER_ORGACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USER_ORGACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USER_ORGACCESS.UPDATEDBY` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_USER_ORGACCESS.ISREADONLY` |  |  |
| `AD_USER_ORGACCESS_UU` | `ADEMPIERE__AD_USER_ORGACCESS.AD_USER_ORGACCESS_UU` |  |  |
