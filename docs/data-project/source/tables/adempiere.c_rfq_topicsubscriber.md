---
title: "ADEMPIERE.C_RFQ_TOPICSUBSCRIBER"
order: 604
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.de7a52
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RFQ_TOPICSUBSCRIBER

<!-- ekos:manual id="source-adempiere.c_rfq_topicsubscriber" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_RFQ_TOPICSUBSCRIBER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_RFQ_TOPIC_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQ_TOPIC.C_RFQ_TOPIC_ID](../../source/tables/adempiere.c_rfq_topic.md) |  |  |  |
| 10 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 11 | `C_BPARTNER_LOCATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_ID](../../source/tables/adempiere.c_bpartner_location.md) |  |  |  |
| 12 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `SUBSCRIBEDATE` | `DATE` | null |  |  |  |  |  |  |
| 14 | `OPTOUTDATE` | `DATE` | null |  |  |  |  |  |  |
| 15 | `C_RFQ_TOPICSUBSCRIBER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ARFQTOPICSUBCR |
| → references | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | C_BPARTNER_LOCATION_ID → C_BPARTNER_LOCATION_ID | CBPARTNERLOC_CRFQTOPICSUBR |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CRFQTOPICSUBR |
| → references | [ADEMPIERE.C_RFQ_TOPIC](../../source/tables/adempiere.c_rfq_topic.md) | C_RFQ_TOPIC_ID → C_RFQ_TOPIC_ID | C_RFQTOPIC_SUBSCRIBER |
| ← referenced by | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY](../../source/tables/adempiere.c_rfq_topicsubscriberonly.md) | C_RFQ_TOPICSUBSCRIBER_ID → C_RFQ_TOPICSUBSCRIBER_ID | CRFQTOPICSUBSCRIBER_ONLY |

```mermaid
erDiagram
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER {
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    DATE SUBSCRIBEDATE
    DATE OPTOUTDATE
    VARCHAR2 C_RFQ_TOPICSUBSCRIBER_UU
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
  ADEMPIERE_C_BPARTNER_LOCATION {
    NUMBER C_BPARTNER_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_C_RFQ_TOPIC {
    NUMBER C_RFQ_TOPIC_ID PK
    NUMBER AD_PRINTFORMAT_ID FK
  }
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY {
    NUMBER C_RFQ_TOPICSUBSCRIBERONLY_ID PK
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
  }
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_RFQ_TOPIC : "C_RFQ_TOPIC_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY }o--|| ADEMPIERE_C_RFQ_TOPICSUBSCRIBER : "C_RFQ_TOPICSUBSCRIBER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RFQ_TOPICSUBSCRIBER](../../target/silver/tables/adempiere__c_rfq_topicsubscriber.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_RFQ_TOPICSUBSCRIBER_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.C_RFQ_TOPICSUBSCRIBER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.UPDATEDBY` |  |  |
| `C_RFQ_TOPIC_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.C_RFQ_TOPIC_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.C_BPARTNER_ID` |  |  |
| `C_BPARTNER_LOCATION_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.C_BPARTNER_LOCATION_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.AD_USER_ID` |  |  |
| `SUBSCRIBEDATE` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.SUBSCRIBEDATE` |  |  |
| `OPTOUTDATE` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.OPTOUTDATE` |  |  |
| `C_RFQ_TOPICSUBSCRIBER_UU` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.C_RFQ_TOPICSUBSCRIBER_UU` |  |  |
