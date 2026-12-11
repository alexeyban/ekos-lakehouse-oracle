---
title: "ADEMPIERE.PA_DOCUMENTSTATUSACCESS"
order: 837
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.05db87
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_DOCUMENTSTATUSACCESS

<!-- ekos:manual id="source-adempiere.pa_documentstatusaccess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_DOCUMENTSTATUSACCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `PA_DOCUMENTSTATUSACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 11 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `PA_DOCUMENTSTATUS_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.PA_DOCUMENTSTATUS.PA_DOCUMENTSTATUS_ID](../../source/tables/adempiere.pa_documentstatus.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_PADOCUMENTSTATUSACCESS |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADOCUMENTSTATUSACCESS |
| → references | [ADEMPIERE.PA_DOCUMENTSTATUS](../../source/tables/adempiere.pa_documentstatus.md) | PA_DOCUMENTSTATUS_ID → PA_DOCUMENTSTATUS_ID | PADOCUMENTSTATUS_PADOCSTATACCS |

```mermaid
erDiagram
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS {
    NUMBER PA_DOCUMENTSTATUSACCESS_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PA_DOCUMENTSTATUSACCESS_UU
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER PA_DOCUMENTSTATUS_ID FK
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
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
  ADEMPIERE_PA_DOCUMENTSTATUS {
    NUMBER PA_DOCUMENTSTATUS_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER NAME_PRINTCOLOR_ID FK
    NUMBER NAME_PRINTFONT_ID FK
    NUMBER NUMBER_PRINTCOLOR_ID FK
    NUMBER NUMBER_PRINTFONT_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS }o--o| ADEMPIERE_PA_DOCUMENTSTATUS : "PA_DOCUMENTSTATUS_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_PA_DOCUMENTSTATUS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DOCUMENTSTATUS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUSACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_DOCUMENTSTATUSACCESS](../../target/silver/tables/adempiere__pa_documentstatusaccess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_DOCUMENTSTATUSACCESS_ID` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.PA_DOCUMENTSTATUSACCESS_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.UPDATEDBY` |  |  |
| `PA_DOCUMENTSTATUSACCESS_UU` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.PA_DOCUMENTSTATUSACCESS_UU` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.AD_ROLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.AD_USER_ID` |  |  |
| `PA_DOCUMENTSTATUS_ID` | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS.PA_DOCUMENTSTATUS_ID` |  |  |
