---
title: "ADEMPIERE.M_PROMOTION"
order: 790
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b2720d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PROMOTION

<!-- ekos:manual id="source-adempiere.m_promotion" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `M_PROMOTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `PROMOTIONPRIORITY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_CAMPAIGN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_CAMPAIGN.C_CAMPAIGN_ID](../../source/tables/adempiere.c_campaign.md) |  |  |  |
| 13 | `M_PROMOTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CAMPAIGN](../../source/tables/adempiere.c_campaign.md) | C_CAMPAIGN_ID → C_CAMPAIGN_ID | CCAMPAIGN_MPROMOTION |
| ← referenced by | [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_CORDERLINE |
| ← referenced by | [ADEMPIERE.M_PROMOTIONDISTRIBUTION](../../source/tables/adempiere.m_promotiondistribution.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_MPROMOTIONDISTRIBUT |
| ← referenced by | [ADEMPIERE.M_PROMOTIONLINE](../../source/tables/adempiere.m_promotionline.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_MPROMOTIONLINE |
| ← referenced by | [ADEMPIERE.M_PROMOTIONPRECONDITION](../../source/tables/adempiere.m_promotionprecondition.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_MPROMOTIONPRECONDIT |
| ← referenced by | [ADEMPIERE.M_PROMOTIONREWARD](../../source/tables/adempiere.m_promotionreward.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_MPROMOTIONREWARD |

```mermaid
erDiagram
  ADEMPIERE_M_PROMOTION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    NUMBER M_PROMOTION_ID PK
    VARCHAR2 NAME
    NUMBER PROMOTIONPRIORITY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_CAMPAIGN_ID FK
    VARCHAR2 M_PROMOTION_UU
  }
  ADEMPIERE_C_CAMPAIGN {
    NUMBER C_CAMPAIGN_ID PK
    NUMBER C_CHANNEL_ID FK
  }
  ADEMPIERE_C_ORDERLINE {
    NUMBER C_ORDERLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER REF_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER LINK_ORDERLINE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_PROMOTIONDISTRIBUTION {
    NUMBER M_PROMOTIONDISTRIBUTION_ID PK
    NUMBER M_PROMOTIONLINE_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_PROMOTIONLINE {
    NUMBER M_PROMOTIONGROUP_ID FK
    NUMBER M_PROMOTIONLINE_ID PK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_PROMOTIONPRECONDITION {
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_PROMOTIONPRECONDITION_ID PK
    NUMBER M_PROMOTION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_M_PROMOTIONREWARD {
    NUMBER C_CHARGE_ID FK
    NUMBER M_PROMOTIONDISTRIBUTION_ID FK
    NUMBER M_PROMOTIONREWARD_ID PK
    NUMBER M_PROMOTION_ID FK
    NUMBER M_TARGETDISTRIBUTION_ID FK
  }
  ADEMPIERE_M_PROMOTION }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "REF_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "LINK_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONDISTRIBUTION }o--|| ADEMPIERE_M_PROMOTIONLINE : "M_PROMOTIONLINE_ID"
  ADEMPIERE_M_PROMOTIONDISTRIBUTION }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONLINE }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONPRECONDITION }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--o| ADEMPIERE_M_PROMOTIONDISTRIBUTION : "M_PROMOTIONDISTRIBUTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--o| ADEMPIERE_M_PROMOTIONDISTRIBUTION : "M_TARGETDISTRIBUTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PROMOTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PROMOTION](../../target/silver/tables/adempiere__m_promotion.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_PROMOTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PROMOTION.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PROMOTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PROMOTION.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PROMOTION.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PROMOTION.ISACTIVE` |  |  |
| `M_PROMOTION_ID` | `ADEMPIERE__M_PROMOTION.M_PROMOTION_ID` |  |  |
| `NAME` | `ADEMPIERE__M_PROMOTION.NAME` |  |  |
| `PROMOTIONPRIORITY` | `ADEMPIERE__M_PROMOTION.PROMOTIONPRIORITY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PROMOTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PROMOTION.UPDATEDBY` |  |  |
| `C_CAMPAIGN_ID` | `ADEMPIERE__M_PROMOTION.C_CAMPAIGN_ID` |  |  |
| `M_PROMOTION_UU` | `ADEMPIERE__M_PROMOTION.M_PROMOTION_UU` |  |  |
