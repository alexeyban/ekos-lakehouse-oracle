---
title: "ADEMPIERE.B_OFFER"
order: 402
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3d8d14
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.B_OFFER

<!-- ekos:manual id="source-adempiere.b_offer" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `B_OFFER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `B_TOPIC_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.B_TOPIC.B_TOPIC_ID](../../source/tables/adempiere.b_topic.md) |  |  |  |
| 11 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `ISWILLINGTOCOMMIT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `B_SELLERFUNDS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.B_SELLERFUNDS.B_SELLERFUNDS_ID](../../source/tables/adempiere.b_sellerfunds.md) |  |  |  |
| 14 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PRIVATENOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `B_OFFER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_BOFFER |
| → references | [ADEMPIERE.B_SELLERFUNDS](../../source/tables/adempiere.b_sellerfunds.md) | B_SELLERFUNDS_ID → B_SELLERFUNDS_ID | BSELLERFUNDS_BOFFER |
| → references | [ADEMPIERE.B_SELLER](../../source/tables/adempiere.b_seller.md) | AD_USER_ID → AD_USER_ID | BSELLER_BOFFER |
| → references | [ADEMPIERE.B_TOPIC](../../source/tables/adempiere.b_topic.md) | B_TOPIC_ID → B_TOPIC_ID | BTOPIC_BOFFER |

```mermaid
erDiagram
  ADEMPIERE_B_OFFER {
    NUMBER B_OFFER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER B_TOPIC_ID FK
    NUMBER AD_USER_ID FK
    CHAR ISWILLINGTOCOMMIT
    NUMBER B_SELLERFUNDS_ID FK
    VARCHAR2 TEXTMSG
    VARCHAR2 PRIVATENOTE
    VARCHAR2 B_OFFER_UU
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
  ADEMPIERE_B_SELLERFUNDS {
    NUMBER B_SELLERFUNDS_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
  }
  ADEMPIERE_B_SELLER {
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_B_TOPIC {
    NUMBER B_TOPIC_ID PK
    NUMBER B_TOPICTYPE_ID FK
    NUMBER B_TOPICCATEGORY_ID FK
  }
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_SELLERFUNDS : "B_SELLERFUNDS_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_SELLER : "AD_USER_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_TOPIC : "B_TOPIC_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_B_SELLERFUNDS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_SELLERFUNDS }o--|| ADEMPIERE_B_SELLER : "AD_USER_ID"
  ADEMPIERE_B_SELLER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.B_OFFER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__B_OFFER](../../target/silver/tables/adempiere__b_offer.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `B_OFFER_ID` | `ADEMPIERE__B_OFFER.B_OFFER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__B_OFFER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__B_OFFER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__B_OFFER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__B_OFFER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__B_OFFER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__B_OFFER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__B_OFFER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__B_OFFER.NAME` |  |  |
| `B_TOPIC_ID` | `ADEMPIERE__B_OFFER.B_TOPIC_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__B_OFFER.AD_USER_ID` |  |  |
| `ISWILLINGTOCOMMIT` | `ADEMPIERE__B_OFFER.ISWILLINGTOCOMMIT` |  |  |
| `B_SELLERFUNDS_ID` | `ADEMPIERE__B_OFFER.B_SELLERFUNDS_ID` |  |  |
| `TEXTMSG` | `ADEMPIERE__B_OFFER.TEXTMSG` |  |  |
| `PRIVATENOTE` | `ADEMPIERE__B_OFFER.PRIVATENOTE` |  |  |
| `B_OFFER_UU` | `ADEMPIERE__B_OFFER.B_OFFER_UU` |  |  |
