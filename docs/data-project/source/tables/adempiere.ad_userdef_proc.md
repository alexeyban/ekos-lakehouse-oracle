---
title: "ADEMPIERE.AD_USERDEF_PROC"
order: 301
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2d8d8e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERDEF_PROC

<!-- ekos:manual id="source-adempiere.ad_userdef_proc" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERDEF_PROC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_USERDEF_PROC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 11 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | null | yes |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 16 | `ISUSERUPDATEABLE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `AD_PROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADUSERDEFPROC |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADUSERDEFPROC |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADUSERDEFPROC |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFPROC |
| ← referenced by | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER](../../source/tables/adempiere.ad_userdef_proc_parameter.md) | AD_USERDEF_PROC_ID → AD_USERDEF_PROC_ID | ADUSERDEFPROC_ADUSERDEFPROCPAR |

```mermaid
erDiagram
  ADEMPIERE_AD_USERDEF_PROC {
    NUMBER AD_USERDEF_PROC_ID PK
    VARCHAR2 AD_USERDEF_PROC_UU
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 AD_LANGUAGE FK
    CHAR ISUSERUPDATEABLE
    NUMBER AD_PROCESS_ID FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_AD_USERDEF_PROC_PARAMETER {
    NUMBER AD_USERDEF_PROC_PARAMETER_ID PK
    NUMBER AD_USERDEF_PROC_ID FK
    NUMBER AD_PROCESS_PARA_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDGROUP_ID FK
  }
  ADEMPIERE_AD_USERDEF_PROC }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_USERDEF_PROC }o--|| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_USERDEF_PROC }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_PROC }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_USERDEF_PROC_PARAMETER }o--|| ADEMPIERE_AD_USERDEF_PROC : "AD_USERDEF_PROC_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERDEF_PROC` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERDEF_PROC](../../target/silver/tables/adempiere__ad_userdef_proc.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERDEF_PROC_ID` | `ADEMPIERE__AD_USERDEF_PROC.AD_USERDEF_PROC_ID` |  |  |
| `AD_USERDEF_PROC_UU` | `ADEMPIERE__AD_USERDEF_PROC.AD_USERDEF_PROC_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERDEF_PROC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERDEF_PROC.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERDEF_PROC.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERDEF_PROC.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERDEF_PROC.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERDEF_PROC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERDEF_PROC.UPDATEDBY` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_USERDEF_PROC.AD_ROLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERDEF_PROC.AD_USER_ID` |  |  |
| `NAME` | `ADEMPIERE__AD_USERDEF_PROC.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERDEF_PROC.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_USERDEF_PROC.HELP` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_USERDEF_PROC.AD_LANGUAGE` |  |  |
| `ISUSERUPDATEABLE` | `ADEMPIERE__AD_USERDEF_PROC.ISUSERUPDATEABLE` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_USERDEF_PROC.AD_PROCESS_ID` |  |  |
