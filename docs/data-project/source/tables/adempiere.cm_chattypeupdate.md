---
title: "ADEMPIERE.CM_CHATTYPEUPDATE"
order: 421
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a777e4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CHATTYPEUPDATE

<!-- ekos:manual id="source-adempiere.cm_chattypeupdate" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CHATTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_CHATTYPE.CM_CHATTYPE_ID](../../source/tables/adempiere.cm_chattype.md) |  |  |  |
| 2 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | Was entered and/or can be edited by user via Self Service |
| 11 | `CM_CHATTYPEUPDATE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_CMCHATTYPEUPDATE |
| → references | [ADEMPIERE.CM_CHATTYPE](../../source/tables/adempiere.cm_chattype.md) | CM_CHATTYPE_ID → CM_CHATTYPE_ID | CMCHATTYPE_CMCHATTYPEUPDATE |

```mermaid
erDiagram
  ADEMPIERE_CM_CHATTYPEUPDATE {
    NUMBER CM_CHATTYPE_ID PK,FK
    NUMBER AD_USER_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISSELFSERVICE "Was entered and/or can be edited by user via Self Service"
    VARCHAR2 CM_CHATTYPEUPDATE_UU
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
  ADEMPIERE_CM_CHATTYPE {
    NUMBER CM_CHATTYPE_ID PK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_CM_CHATTYPEUPDATE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_CM_CHATTYPEUPDATE }o--|| ADEMPIERE_CM_CHATTYPE : "CM_CHATTYPE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CHATTYPEUPDATE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CHATTYPEUPDATE](../../target/silver/tables/adempiere__cm_chattypeupdate.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CHATTYPE_ID` | `ADEMPIERE__CM_CHATTYPEUPDATE.CM_CHATTYPE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__CM_CHATTYPEUPDATE.AD_USER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CHATTYPEUPDATE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CHATTYPEUPDATE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CHATTYPEUPDATE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CHATTYPEUPDATE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CHATTYPEUPDATE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CHATTYPEUPDATE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CHATTYPEUPDATE.UPDATEDBY` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__CM_CHATTYPEUPDATE.ISSELFSERVICE` |  |  |
| `CM_CHATTYPEUPDATE_UU` | `ADEMPIERE__CM_CHATTYPEUPDATE.CM_CHATTYPEUPDATE_UU` |  |  |
