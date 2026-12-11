---
title: "ADEMPIERE.AD_POSTIT"
order: 199
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6339a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_POSTIT

<!-- ekos:manual id="source-adempiere.ad_postit" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_POSTIT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `TEXT` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `RECORD_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `AD_POSTIT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADPOSTIT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADPOSTIT |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADPOSTIT |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADPOSTIT |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADPOSTIT |

```mermaid
erDiagram
  ADEMPIERE_AD_POSTIT {
    NUMBER AD_POSTIT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    VARCHAR2 TEXT
    NUMBER RECORD_ID
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 AD_POSTIT_UU
    VARCHAR2 RECORD_UU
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
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_POSTIT }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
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
| Bronze table | `bronze_idem_ADEMPIERE.AD_POSTIT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_POSTIT](../../target/silver/tables/adempiere__ad_postit.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_POSTIT_ID` | `ADEMPIERE__AD_POSTIT.AD_POSTIT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_POSTIT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_POSTIT.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_POSTIT.AD_TABLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_POSTIT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_POSTIT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_POSTIT.ISACTIVE` |  |  |
| `TEXT` | `ADEMPIERE__AD_POSTIT.TEXT` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_POSTIT.RECORD_ID` |  |  |
| `UPDATED` | `ADEMPIERE__AD_POSTIT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_POSTIT.UPDATEDBY` |  |  |
| `AD_POSTIT_UU` | `ADEMPIERE__AD_POSTIT.AD_POSTIT_UU` |  |  |
| `RECORD_UU` | `ADEMPIERE__AD_POSTIT.RECORD_UU` |  |  |
