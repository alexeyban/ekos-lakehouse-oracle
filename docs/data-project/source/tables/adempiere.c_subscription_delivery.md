---
title: "ADEMPIERE.C_SUBSCRIPTION_DELIVERY"
order: 615
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.59dc68
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_SUBSCRIPTION_DELIVERY

<!-- ekos:manual id="source-adempiere.c_subscription_delivery" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_SUBSCRIPTION_DELIVERY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_SUBSCRIPTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_SUBSCRIPTION.C_SUBSCRIPTION_ID](../../source/tables/adempiere.c_subscription.md) |  |  |  |
| 10 | `C_SUBSCRIPTION_DELIVERY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_SUBSCRIPTION](../../source/tables/adempiere.c_subscription.md) | C_SUBSCRIPTION_ID → C_SUBSCRIPTION_ID | CSUBCRIPTION_CSUBSCRDELIVERY |

```mermaid
erDiagram
  ADEMPIERE_C_SUBSCRIPTION_DELIVERY {
    NUMBER C_SUBSCRIPTION_DELIVERY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_SUBSCRIPTION_ID FK
    VARCHAR2 C_SUBSCRIPTION_DELIVERY_UU
  }
  ADEMPIERE_C_SUBSCRIPTION {
    NUMBER C_SUBSCRIPTION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
  }
  ADEMPIERE_C_SUBSCRIPTION_DELIVERY }o--|| ADEMPIERE_C_SUBSCRIPTION : "C_SUBSCRIPTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_SUBSCRIPTION_DELIVERY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_SUBSCRIPTION_DELIVERY](../../target/silver/tables/adempiere__c_subscription_delivery.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_SUBSCRIPTION_DELIVERY_ID` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.C_SUBSCRIPTION_DELIVERY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.UPDATEDBY` |  |  |
| `C_SUBSCRIPTION_ID` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.C_SUBSCRIPTION_ID` |  |  |
| `C_SUBSCRIPTION_DELIVERY_UU` | `ADEMPIERE__C_SUBSCRIPTION_DELIVERY.C_SUBSCRIPTION_DELIVERY_UU` |  |  |
