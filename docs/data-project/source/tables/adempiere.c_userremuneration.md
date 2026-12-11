---
title: "ADEMPIERE.C_USERREMUNERATION"
order: 635
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c5eb1d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_USERREMUNERATION

<!-- ekos:manual id="source-adempiere.c_userremuneration" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_USERREMUNERATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `C_REMUNERATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_REMUNERATION.C_REMUNERATION_ID](../../source/tables/adempiere.c_remuneration.md) |  |  |  |
| 11 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 13 | `GROSSRAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `GROSSRCOST` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `OVERTIMEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `OVERTIMECOST` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 17 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 18 | `C_USERREMUNERATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_CUSERREMUNERATION |
| → references | [ADEMPIERE.C_REMUNERATION](../../source/tables/adempiere.c_remuneration.md) | C_REMUNERATION_ID → C_REMUNERATION_ID | CREMUNERATION_CUSERREM |

```mermaid
erDiagram
  ADEMPIERE_C_USERREMUNERATION {
    NUMBER C_USERREMUNERATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    NUMBER C_REMUNERATION_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    NUMBER GROSSRAMT
    NUMBER GROSSRCOST
    NUMBER OVERTIMEAMT
    NUMBER OVERTIMECOST
    VARCHAR2 DESCRIPTION
    VARCHAR2 C_USERREMUNERATION_UU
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
  ADEMPIERE_C_REMUNERATION {
    NUMBER C_REMUNERATION_ID PK
  }
  ADEMPIERE_C_USERREMUNERATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_USERREMUNERATION }o--|| ADEMPIERE_C_REMUNERATION : "C_REMUNERATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_USERREMUNERATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_USERREMUNERATION](../../target/silver/tables/adempiere__c_userremuneration.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_USERREMUNERATION_ID` | `ADEMPIERE__C_USERREMUNERATION.C_USERREMUNERATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_USERREMUNERATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_USERREMUNERATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_USERREMUNERATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_USERREMUNERATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_USERREMUNERATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_USERREMUNERATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_USERREMUNERATION.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__C_USERREMUNERATION.AD_USER_ID` |  |  |
| `C_REMUNERATION_ID` | `ADEMPIERE__C_USERREMUNERATION.C_REMUNERATION_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__C_USERREMUNERATION.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__C_USERREMUNERATION.VALIDTO` |  |  |
| `GROSSRAMT` | `ADEMPIERE__C_USERREMUNERATION.GROSSRAMT` |  |  |
| `GROSSRCOST` | `ADEMPIERE__C_USERREMUNERATION.GROSSRCOST` |  |  |
| `OVERTIMEAMT` | `ADEMPIERE__C_USERREMUNERATION.OVERTIMEAMT` |  |  |
| `OVERTIMECOST` | `ADEMPIERE__C_USERREMUNERATION.OVERTIMECOST` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_USERREMUNERATION.DESCRIPTION` |  |  |
| `C_USERREMUNERATION_UU` | `ADEMPIERE__C_USERREMUNERATION.C_USERREMUNERATION_UU` |  |  |
