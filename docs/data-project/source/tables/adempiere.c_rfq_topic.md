---
title: "ADEMPIERE.C_RFQ_TOPIC"
order: 603
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e834de
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RFQ_TOPIC

<!-- ekos:manual id="source-adempiere.c_rfq_topic" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_RFQ_TOPIC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | Was entered and/or can be edited by user via Self Service |
| 12 | `AD_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 13 | `C_RFQ_TOPIC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_ARFQTOPIC |
| ← referenced by | [ADEMPIERE.C_RFQ](../../source/tables/adempiere.c_rfq.md) | C_RFQ_TOPIC_ID → C_RFQ_TOPIC_ID | CRFQTOPIC_CRFQ |
| ← referenced by | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER](../../source/tables/adempiere.c_rfq_topicsubscriber.md) | C_RFQ_TOPIC_ID → C_RFQ_TOPIC_ID | C_RFQTOPIC_SUBSCRIBER |

```mermaid
erDiagram
  ADEMPIERE_C_RFQ_TOPIC {
    NUMBER C_RFQ_TOPIC_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISSELFSERVICE "Was entered and/or can be edited by user via Self Service"
    NUMBER AD_PRINTFORMAT_ID FK
    VARCHAR2 C_RFQ_TOPIC_UU
  }
  ADEMPIERE_AD_PRINTFORMAT {
    NUMBER AD_PRINTFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PRINTPAPER_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTTABLEFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PRINTHEADERFOOTER_ID FK
  }
  ADEMPIERE_C_RFQ {
    NUMBER C_RFQ_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER {
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_C_RFQ_TOPIC }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_C_RFQ }o--|| ADEMPIERE_C_RFQ_TOPIC : "C_RFQ_TOPIC_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_RFQ_TOPIC : "C_RFQ_TOPIC_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RFQ_TOPIC` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RFQ_TOPIC](../../target/silver/tables/adempiere__c_rfq_topic.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_RFQ_TOPIC_ID` | `ADEMPIERE__C_RFQ_TOPIC.C_RFQ_TOPIC_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_RFQ_TOPIC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RFQ_TOPIC.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RFQ_TOPIC.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_RFQ_TOPIC.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RFQ_TOPIC.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_RFQ_TOPIC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RFQ_TOPIC.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_RFQ_TOPIC.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_RFQ_TOPIC.DESCRIPTION` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__C_RFQ_TOPIC.ISSELFSERVICE` |  |  |
| `AD_PRINTFORMAT_ID` | `ADEMPIERE__C_RFQ_TOPIC.AD_PRINTFORMAT_ID` |  |  |
| `C_RFQ_TOPIC_UU` | `ADEMPIERE__C_RFQ_TOPIC.C_RFQ_TOPIC_UU` |  |  |
