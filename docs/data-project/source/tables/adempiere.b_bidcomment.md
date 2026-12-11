---
title: "ADEMPIERE.B_BIDCOMMENT"
order: 399
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.15ffb1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.B_BIDCOMMENT

<!-- ekos:manual id="source-adempiere.b_bidcomment" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `B_TOPIC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.B_TOPIC.B_TOPIC_ID](../../source/tables/adempiere.b_topic.md) |  |  |  |
| 2 | `B_BIDCOMMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `B_BIDCOMMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_BIDCOMMENT |
| → references | [ADEMPIERE.B_TOPIC](../../source/tables/adempiere.b_topic.md) | B_TOPIC_ID → B_TOPIC_ID | BTOPIC_BBIDCOMMENT |

```mermaid
erDiagram
  ADEMPIERE_B_BIDCOMMENT {
    NUMBER B_TOPIC_ID PK,FK
    NUMBER B_BIDCOMMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    VARCHAR2 TEXTMSG
    VARCHAR2 B_BIDCOMMENT_UU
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
  ADEMPIERE_B_TOPIC {
    NUMBER B_TOPIC_ID PK
    NUMBER B_TOPICTYPE_ID FK
    NUMBER B_TOPICCATEGORY_ID FK
  }
  ADEMPIERE_B_BIDCOMMENT }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_BIDCOMMENT }o--|| ADEMPIERE_B_TOPIC : "B_TOPIC_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.B_BIDCOMMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__B_BIDCOMMENT](../../target/silver/tables/adempiere__b_bidcomment.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `B_TOPIC_ID` | `ADEMPIERE__B_BIDCOMMENT.B_TOPIC_ID` |  |  |
| `B_BIDCOMMENT_ID` | `ADEMPIERE__B_BIDCOMMENT.B_BIDCOMMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__B_BIDCOMMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__B_BIDCOMMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__B_BIDCOMMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__B_BIDCOMMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__B_BIDCOMMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__B_BIDCOMMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__B_BIDCOMMENT.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__B_BIDCOMMENT.AD_USER_ID` |  |  |
| `TEXTMSG` | `ADEMPIERE__B_BIDCOMMENT.TEXTMSG` |  |  |
| `B_BIDCOMMENT_UU` | `ADEMPIERE__B_BIDCOMMENT.B_BIDCOMMENT_UU` |  |  |
