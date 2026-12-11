---
title: "ADEMPIERE.AD_REPORTVIEW_COLUMN"
order: 241
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5e310b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REPORTVIEW_COLUMN

<!-- ekos:manual id="source-adempiere.ad_reportview_column" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_COLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `AD_REPORTVIEW_COLUMN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `AD_REPORTVIEW_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_REPORTVIEW.AD_REPORTVIEW_ID](../../source/tables/adempiere.ad_reportview.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADREPORTVIEWCOLUMN |
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADREPORTVIEWCOLUMN |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADREPORTVIEWCOLUMN |
| → references | [ADEMPIERE.AD_REPORTVIEW](../../source/tables/adempiere.ad_reportview.md) | AD_REPORTVIEW_ID → AD_REPORTVIEW_ID | ADREPORTVIEW_ADREPORTVIEWCOLUM |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADREPORTVIEWCOLUMN |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADREPORTVIEWCOLUMN |

```mermaid
erDiagram
  ADEMPIERE_AD_REPORTVIEW_COLUMN {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_COLUMN_ID PK,FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_REPORTVIEW_COLUMN_UU
    NUMBER AD_REPORTVIEW_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_AD_REPORTVIEW {
    NUMBER AD_REPORTVIEW_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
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
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_REPORTVIEW : "AD_REPORTVIEW_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REPORTVIEW_COLUMN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REPORTVIEW_COLUMN](../../target/silver/tables/adempiere__ad_reportview_column.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.AD_CLIENT_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.AD_COLUMN_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.AD_ORG_ID` |  |  |
| `AD_REPORTVIEW_COLUMN_UU` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.AD_REPORTVIEW_COLUMN_UU` |  |  |
| `AD_REPORTVIEW_ID` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.AD_REPORTVIEW_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REPORTVIEW_COLUMN.UPDATEDBY` |  |  |
