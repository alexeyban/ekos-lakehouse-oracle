---
title: "ADEMPIERE.AD_PROCESS_ACCESS"
order: 218
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9796fa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PROCESS_ACCESS

<!-- ekos:manual id="source-adempiere.ad_process_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 2 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISREADWRITE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `AD_PROCESS_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADPROCESSACCESS |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADPROCESSACCESS |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | AD_PROCESSACCESS_CLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | AD_PROCESSTACCESS_ORG |

```mermaid
erDiagram
  ADEMPIERE_AD_PROCESS_ACCESS {
    NUMBER AD_PROCESS_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISREADWRITE
    VARCHAR2 AD_PROCESS_ACCESS_UU
  }
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_PROCESS_ACCESS }o--|| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_PROCESS_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_PROCESS_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PROCESS_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PROCESS_ACCESS` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1297 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PROCESS_ACCESS](../../target/silver/tables/adempiere__ad_process_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PROCESS_ID` | `ADEMPIERE__AD_PROCESS_ACCESS.AD_PROCESS_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_PROCESS_ACCESS.AD_ROLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PROCESS_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PROCESS_ACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PROCESS_ACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PROCESS_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PROCESS_ACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PROCESS_ACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PROCESS_ACCESS.UPDATEDBY` |  |  |
| `ISREADWRITE` | `ADEMPIERE__AD_PROCESS_ACCESS.ISREADWRITE` |  |  |
| `AD_PROCESS_ACCESS_UU` | `ADEMPIERE__AD_PROCESS_ACCESS.AD_PROCESS_ACCESS_UU` |  |  |
