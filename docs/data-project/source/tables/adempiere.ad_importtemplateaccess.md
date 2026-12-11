---
title: "ADEMPIERE.AD_IMPORTTEMPLATEACCESS"
order: 153
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e76e6c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_IMPORTTEMPLATEACCESS

<!-- ekos:manual id="source-adempiere.ad_importtemplateaccess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_IMPORTTEMPLATEACCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_IMPORTTEMPLATEACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 4 | `AD_IMPORTTEMPLATE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_IMPORTTEMPLATE.AD_IMPORTTEMPLATE_ID](../../source/tables/adempiere.ad_importtemplate.md) |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 6 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `ISALLOWINSERT` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 11 | `ISALLOWMERGE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 12 | `ISALLOWUPDATE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADIMPORTTEMPLATEACCES |
| → references | [ADEMPIERE.AD_IMPORTTEMPLATE](../../source/tables/adempiere.ad_importtemplate.md) | AD_IMPORTTEMPLATE_ID → AD_IMPORTTEMPLATE_ID | ADIMPORTTEMPLATE_ADIMPORTTEMPL |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADIMPORTTEMPLATEACCESS |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADIMPORTTEMPLATEACCESS |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADIMPORTTEMPLATEACCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADIMPORTTEMPLATEACCE |

```mermaid
erDiagram
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_IMPORTTEMPLATEACCESS_ID PK
    VARCHAR2 AD_IMPORTTEMPLATEACCESS_UU
    NUMBER AD_IMPORTTEMPLATE_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ROLE_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    CHAR ISALLOWINSERT
    CHAR ISALLOWMERGE
    CHAR ISALLOWUPDATE
    DATE UPDATED
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_IMPORTTEMPLATE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_IMPORTTEMPLATE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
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
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_IMPORTTEMPLATE : "AD_IMPORTTEMPLATE_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_IMPORTTEMPLATEACCESS](../../target/silver/tables/adempiere__ad_importtemplateaccess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.AD_CLIENT_ID` |  |  |
| `AD_IMPORTTEMPLATEACCESS_ID` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.AD_IMPORTTEMPLATEACCESS_ID` |  |  |
| `AD_IMPORTTEMPLATEACCESS_UU` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.AD_IMPORTTEMPLATEACCESS_UU` |  |  |
| `AD_IMPORTTEMPLATE_ID` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.AD_IMPORTTEMPLATE_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.AD_ROLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.ISACTIVE` |  |  |
| `ISALLOWINSERT` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.ISALLOWINSERT` |  |  |
| `ISALLOWMERGE` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.ISALLOWMERGE` |  |  |
| `ISALLOWUPDATE` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.ISALLOWUPDATE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS.UPDATEDBY` |  |  |
