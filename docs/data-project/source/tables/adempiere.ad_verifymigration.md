---
title: "ADEMPIERE.AD_VERIFYMIGRATION"
order: 314
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5dd185
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_VERIFYMIGRATION

<!-- ekos:manual id="source-adempiere.ad_verifymigration" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_VERIFYMIGRATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `AD_VERIFYMIGRATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `AD_PINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PINSTANCE.AD_PINSTANCE_ID](../../source/tables/adempiere.ad_pinstance.md) |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 13 | `RECORD_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 15 | `MANUALNOTE` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `EXPECTEDVALUE` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `CURRENTVALUE` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `PRIORITYRULE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 19 | `ISIGNORE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 21 | `AD_CHANGELOG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADVERIFYMIGRATION |
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADVERIFYMIGRATION |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADVERIFYMIGRATION |
| → references | [ADEMPIERE.AD_PINSTANCE](../../source/tables/adempiere.ad_pinstance.md) | AD_PINSTANCE_ID → AD_PINSTANCE_ID | ADPINSTANCE_ADVERIFYMIGRATION |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADVERIFYMIGRATION |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADVERIFYMIGRATION |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADVERIFYMIGRATION |

```mermaid
erDiagram
  ADEMPIERE_AD_VERIFYMIGRATION {
    NUMBER AD_VERIFYMIGRATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    DATE UPDATED
    NUMBER UPDATEDBY FK
    CHAR ISACTIVE
    VARCHAR2 AD_VERIFYMIGRATION_UU
    VARCHAR2 HELP
    NUMBER AD_PINSTANCE_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    NUMBER SEQNO
    VARCHAR2 MANUALNOTE
    VARCHAR2 EXPECTEDVALUE
    VARCHAR2 CURRENTVALUE
    CHAR PRIORITYRULE
    CHAR ISIGNORE
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_CHANGELOG_ID
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_PINSTANCE {
    NUMBER AD_PINSTANCE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_LANGUAGE_ID FK
    NUMBER AD_SESSION_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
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
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_PINSTANCE : "AD_PINSTANCE_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_VERIFYMIGRATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_VERIFYMIGRATION](../../target/silver/tables/adempiere__ad_verifymigration.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_VERIFYMIGRATION_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_VERIFYMIGRATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_VERIFYMIGRATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_VERIFYMIGRATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_VERIFYMIGRATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_VERIFYMIGRATION.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_VERIFYMIGRATION.ISACTIVE` |  |  |
| `AD_VERIFYMIGRATION_UU` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_VERIFYMIGRATION_UU` |  |  |
| `HELP` | `ADEMPIERE__AD_VERIFYMIGRATION.HELP` |  |  |
| `AD_PINSTANCE_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_PINSTANCE_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.RECORD_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_VERIFYMIGRATION.SEQNO` |  |  |
| `MANUALNOTE` | `ADEMPIERE__AD_VERIFYMIGRATION.MANUALNOTE` |  |  |
| `EXPECTEDVALUE` | `ADEMPIERE__AD_VERIFYMIGRATION.EXPECTEDVALUE` |  |  |
| `CURRENTVALUE` | `ADEMPIERE__AD_VERIFYMIGRATION.CURRENTVALUE` |  |  |
| `PRIORITYRULE` | `ADEMPIERE__AD_VERIFYMIGRATION.PRIORITYRULE` |  |  |
| `ISIGNORE` | `ADEMPIERE__AD_VERIFYMIGRATION.ISIGNORE` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_COLUMN_ID` |  |  |
| `AD_CHANGELOG_ID` | `ADEMPIERE__AD_VERIFYMIGRATION.AD_CHANGELOG_ID` |  |  |
