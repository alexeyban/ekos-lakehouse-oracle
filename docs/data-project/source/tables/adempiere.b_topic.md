---
title: "ADEMPIERE.B_TOPIC"
order: 405
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cf0b2f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.B_TOPIC

<!-- ekos:manual id="source-adempiere.b_topic" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `B_TOPIC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `TOPICSTATUS` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 14 | `TOPICACTION` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 15 | `ISPUBLISHED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `TEXTDETAILS` | `CLOB` | null |  |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `B_TOPICTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.B_TOPICTYPE.B_TOPICTYPE_ID](../../source/tables/adempiere.b_topictype.md) |  |  |  |
| 20 | `B_TOPICCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.B_TOPICCATEGORY.B_TOPICCATEGORY_ID](../../source/tables/adempiere.b_topiccategory.md) |  |  |  |
| 21 | `DECISIONDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 22 | `B_TOPIC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.B_TOPICCATEGORY](../../source/tables/adempiere.b_topiccategory.md) | B_TOPICCATEGORY_ID → B_TOPICCATEGORY_ID | BTOPICCATEGORY_BTOPIC |
| → references | [ADEMPIERE.B_TOPICTYPE](../../source/tables/adempiere.b_topictype.md) | B_TOPICTYPE_ID → B_TOPICTYPE_ID | BTOPICTYPE_BTOPIC |
| ← referenced by | [ADEMPIERE.B_BID](../../source/tables/adempiere.b_bid.md) | B_TOPIC_ID → B_TOPIC_ID | BTOPIC_BBID |
| ← referenced by | [ADEMPIERE.B_BIDCOMMENT](../../source/tables/adempiere.b_bidcomment.md) | B_TOPIC_ID → B_TOPIC_ID | BTOPIC_BBIDCOMMENT |
| ← referenced by | [ADEMPIERE.B_OFFER](../../source/tables/adempiere.b_offer.md) | B_TOPIC_ID → B_TOPIC_ID | BTOPIC_BOFFER |

```mermaid
erDiagram
  ADEMPIERE_B_TOPIC {
    NUMBER B_TOPIC_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DOCUMENTNO
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 TEXTMSG
    CHAR TOPICSTATUS
    CHAR TOPICACTION
    CHAR ISPUBLISHED
    CLOB TEXTDETAILS
    CHAR PROCESSING
    CHAR PROCESSED
    NUMBER B_TOPICTYPE_ID FK
    NUMBER B_TOPICCATEGORY_ID FK
    DATE DECISIONDATE
    VARCHAR2 B_TOPIC_UU
  }
  ADEMPIERE_B_TOPICCATEGORY {
    NUMBER B_TOPICCATEGORY_ID PK
    NUMBER B_TOPICTYPE_ID FK
  }
  ADEMPIERE_B_TOPICTYPE {
    NUMBER B_TOPICTYPE_ID PK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTMEMBER_ID FK
  }
  ADEMPIERE_B_BID {
    NUMBER B_BID_ID PK
    NUMBER B_TOPIC_ID FK
    NUMBER AD_USER_ID FK
    NUMBER B_BUYERFUNDS_ID FK
  }
  ADEMPIERE_B_BIDCOMMENT {
    NUMBER B_TOPIC_ID PK,FK
    NUMBER B_BIDCOMMENT_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_B_OFFER {
    NUMBER B_OFFER_ID PK
    NUMBER B_TOPIC_ID FK
    NUMBER AD_USER_ID FK
    NUMBER B_SELLERFUNDS_ID FK
  }
  ADEMPIERE_B_TOPIC }o--|| ADEMPIERE_B_TOPICCATEGORY : "B_TOPICCATEGORY_ID"
  ADEMPIERE_B_TOPIC }o--|| ADEMPIERE_B_TOPICTYPE : "B_TOPICTYPE_ID"
  ADEMPIERE_B_TOPICCATEGORY }o--|| ADEMPIERE_B_TOPICTYPE : "B_TOPICTYPE_ID"
  ADEMPIERE_B_BID }o--|| ADEMPIERE_B_TOPIC : "B_TOPIC_ID"
  ADEMPIERE_B_BIDCOMMENT }o--|| ADEMPIERE_B_TOPIC : "B_TOPIC_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_TOPIC : "B_TOPIC_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.B_TOPIC` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__B_TOPIC](../../target/silver/tables/adempiere__b_topic.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `B_TOPIC_ID` | `ADEMPIERE__B_TOPIC.B_TOPIC_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__B_TOPIC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__B_TOPIC.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__B_TOPIC.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__B_TOPIC.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__B_TOPIC.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__B_TOPIC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__B_TOPIC.UPDATEDBY` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__B_TOPIC.DOCUMENTNO` |  |  |
| `NAME` | `ADEMPIERE__B_TOPIC.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__B_TOPIC.DESCRIPTION` |  |  |
| `TEXTMSG` | `ADEMPIERE__B_TOPIC.TEXTMSG` |  |  |
| `TOPICSTATUS` | `ADEMPIERE__B_TOPIC.TOPICSTATUS` |  |  |
| `TOPICACTION` | `ADEMPIERE__B_TOPIC.TOPICACTION` |  |  |
| `ISPUBLISHED` | `ADEMPIERE__B_TOPIC.ISPUBLISHED` |  |  |
| `TEXTDETAILS` | `ADEMPIERE__B_TOPIC.TEXTDETAILS` |  |  |
| `PROCESSING` | `ADEMPIERE__B_TOPIC.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__B_TOPIC.PROCESSED` |  |  |
| `B_TOPICTYPE_ID` | `ADEMPIERE__B_TOPIC.B_TOPICTYPE_ID` |  |  |
| `B_TOPICCATEGORY_ID` | `ADEMPIERE__B_TOPIC.B_TOPICCATEGORY_ID` |  |  |
| `DECISIONDATE` | `ADEMPIERE__B_TOPIC.DECISIONDATE` |  |  |
| `B_TOPIC_UU` | `ADEMPIERE__B_TOPIC.B_TOPIC_UU` |  |  |
