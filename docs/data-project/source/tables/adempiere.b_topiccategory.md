---
title: "ADEMPIERE.B_TOPICCATEGORY"
order: 406
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1548b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.B_TOPICCATEGORY

<!-- ekos:manual id="source-adempiere.b_topiccategory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `B_TOPICCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `B_TOPICTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.B_TOPICTYPE.B_TOPICTYPE_ID](../../source/tables/adempiere.b_topictype.md) |  |  |  |
| 12 | `B_TOPICCATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.B_TOPICTYPE](../../source/tables/adempiere.b_topictype.md) | B_TOPICTYPE_ID → B_TOPICTYPE_ID | BTOPICTYPE_BTOPICCATEGORY |
| ← referenced by | [ADEMPIERE.B_TOPIC](../../source/tables/adempiere.b_topic.md) | B_TOPICCATEGORY_ID → B_TOPICCATEGORY_ID | BTOPICCATEGORY_BTOPIC |

```mermaid
erDiagram
  ADEMPIERE_B_TOPICCATEGORY {
    NUMBER B_TOPICCATEGORY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER B_TOPICTYPE_ID FK
    VARCHAR2 B_TOPICCATEGORY_UU
  }
  ADEMPIERE_B_TOPICTYPE {
    NUMBER B_TOPICTYPE_ID PK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTMEMBER_ID FK
  }
  ADEMPIERE_B_TOPIC {
    NUMBER B_TOPIC_ID PK
    NUMBER B_TOPICTYPE_ID FK
    NUMBER B_TOPICCATEGORY_ID FK
  }
  ADEMPIERE_B_TOPICCATEGORY }o--|| ADEMPIERE_B_TOPICTYPE : "B_TOPICTYPE_ID"
  ADEMPIERE_B_TOPIC }o--|| ADEMPIERE_B_TOPICCATEGORY : "B_TOPICCATEGORY_ID"
  ADEMPIERE_B_TOPIC }o--|| ADEMPIERE_B_TOPICTYPE : "B_TOPICTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.B_TOPICCATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__B_TOPICCATEGORY](../../target/silver/tables/adempiere__b_topiccategory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `B_TOPICCATEGORY_ID` | `ADEMPIERE__B_TOPICCATEGORY.B_TOPICCATEGORY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__B_TOPICCATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__B_TOPICCATEGORY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__B_TOPICCATEGORY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__B_TOPICCATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__B_TOPICCATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__B_TOPICCATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__B_TOPICCATEGORY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__B_TOPICCATEGORY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__B_TOPICCATEGORY.DESCRIPTION` |  |  |
| `B_TOPICTYPE_ID` | `ADEMPIERE__B_TOPICCATEGORY.B_TOPICTYPE_ID` |  |  |
| `B_TOPICCATEGORY_UU` | `ADEMPIERE__B_TOPICCATEGORY.B_TOPICCATEGORY_UU` |  |  |
