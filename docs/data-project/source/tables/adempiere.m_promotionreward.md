---
title: "ADEMPIERE.M_PROMOTIONREWARD"
order: 796
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.37fce1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PROMOTIONREWARD

<!-- ekos:manual id="source-adempiere.m_promotionreward" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AMOUNT` | `NUMBER` | null |  |  |  |  |  |  |
| 4 | `C_CHARGE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CHARGE.C_CHARGE_ID](../../source/tables/adempiere.c_charge.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DISTRIBUTIONSORTING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISFORALLDISTRIBUTION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISSAMEDISTRIBUTION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `M_PROMOTIONDISTRIBUTION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.M_PROMOTIONDISTRIBUTION_ID](../../source/tables/adempiere.m_promotiondistribution.md) |  |  |  |
| 12 | `M_PROMOTIONREWARD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 13 | `M_PROMOTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PROMOTION.M_PROMOTION_ID](../../source/tables/adempiere.m_promotion.md) |  |  |  |
| 14 | `M_TARGETDISTRIBUTION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.M_PROMOTIONDISTRIBUTION_ID](../../source/tables/adempiere.m_promotiondistribution.md) |  |  |  |
| 15 | `QTY` | `NUMBER` | null |  |  |  |  |  |  |
| 16 | `REWARDTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 17 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 19 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 20 | `M_PROMOTIONREWARD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_CHARGE_ID → C_CHARGE_ID | CCHARGE_MPROMOTIONREWARD |
| → references | [ADEMPIERE.M_PROMOTIONDISTRIBUTION](../../source/tables/adempiere.m_promotiondistribution.md) | M_PROMOTIONDISTRIBUTION_ID → M_PROMOTIONDISTRIBUTION_ID | MPROMOTIONDISTRIBUTION_MPROMOT |
| → references | [ADEMPIERE.M_PROMOTION](../../source/tables/adempiere.m_promotion.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_MPROMOTIONREWARD |
| → references | [ADEMPIERE.M_PROMOTIONDISTRIBUTION](../../source/tables/adempiere.m_promotiondistribution.md) | M_TARGETDISTRIBUTION_ID → M_PROMOTIONDISTRIBUTION_ID | MTARGETDISTRIBUTION_MPROMOTION |

```mermaid
erDiagram
  ADEMPIERE_M_PROMOTIONREWARD {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AMOUNT
    NUMBER C_CHARGE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR DISTRIBUTIONSORTING
    CHAR ISACTIVE
    CHAR ISFORALLDISTRIBUTION
    CHAR ISSAMEDISTRIBUTION
    NUMBER M_PROMOTIONDISTRIBUTION_ID FK
    NUMBER M_PROMOTIONREWARD_ID PK
    NUMBER M_PROMOTION_ID FK
    NUMBER M_TARGETDISTRIBUTION_ID FK
    NUMBER QTY
    CHAR REWARDTYPE
    NUMBER SEQNO
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 M_PROMOTIONREWARD_UU
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_M_PROMOTIONDISTRIBUTION {
    NUMBER M_PROMOTIONDISTRIBUTION_ID PK
    NUMBER M_PROMOTIONLINE_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_PROMOTION {
    NUMBER M_PROMOTION_ID PK
    NUMBER C_CAMPAIGN_ID FK
  }
  ADEMPIERE_M_PROMOTIONREWARD }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--o| ADEMPIERE_M_PROMOTIONDISTRIBUTION : "M_PROMOTIONDISTRIBUTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--o| ADEMPIERE_M_PROMOTIONDISTRIBUTION : "M_TARGETDISTRIBUTION_ID"
  ADEMPIERE_M_PROMOTIONDISTRIBUTION }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PROMOTIONREWARD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PROMOTIONREWARD](../../target/silver/tables/adempiere__m_promotionreward.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_PROMOTIONREWARD.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PROMOTIONREWARD.AD_ORG_ID` |  |  |
| `AMOUNT` | `ADEMPIERE__M_PROMOTIONREWARD.AMOUNT` |  |  |
| `C_CHARGE_ID` | `ADEMPIERE__M_PROMOTIONREWARD.C_CHARGE_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PROMOTIONREWARD.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PROMOTIONREWARD.CREATEDBY` |  |  |
| `DISTRIBUTIONSORTING` | `ADEMPIERE__M_PROMOTIONREWARD.DISTRIBUTIONSORTING` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PROMOTIONREWARD.ISACTIVE` |  |  |
| `ISFORALLDISTRIBUTION` | `ADEMPIERE__M_PROMOTIONREWARD.ISFORALLDISTRIBUTION` |  |  |
| `ISSAMEDISTRIBUTION` | `ADEMPIERE__M_PROMOTIONREWARD.ISSAMEDISTRIBUTION` |  |  |
| `M_PROMOTIONDISTRIBUTION_ID` | `ADEMPIERE__M_PROMOTIONREWARD.M_PROMOTIONDISTRIBUTION_ID` |  |  |
| `M_PROMOTIONREWARD_ID` | `ADEMPIERE__M_PROMOTIONREWARD.M_PROMOTIONREWARD_ID` |  |  |
| `M_PROMOTION_ID` | `ADEMPIERE__M_PROMOTIONREWARD.M_PROMOTION_ID` |  |  |
| `M_TARGETDISTRIBUTION_ID` | `ADEMPIERE__M_PROMOTIONREWARD.M_TARGETDISTRIBUTION_ID` |  |  |
| `QTY` | `ADEMPIERE__M_PROMOTIONREWARD.QTY` |  |  |
| `REWARDTYPE` | `ADEMPIERE__M_PROMOTIONREWARD.REWARDTYPE` |  |  |
| `SEQNO` | `ADEMPIERE__M_PROMOTIONREWARD.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__M_PROMOTIONREWARD.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PROMOTIONREWARD.UPDATEDBY` |  |  |
| `M_PROMOTIONREWARD_UU` | `ADEMPIERE__M_PROMOTIONREWARD.M_PROMOTIONREWARD_UU` |  |  |
