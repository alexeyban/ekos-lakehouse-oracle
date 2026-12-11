---
title: "ADEMPIERE.M_PROMOTIONDISTRIBUTION"
order: 791
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f02953
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PROMOTIONDISTRIBUTION

<!-- ekos:manual id="source-adempiere.m_promotiondistribution" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DISTRIBUTIONSORTING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 6 | `DISTRIBUTIONTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `M_PROMOTIONDISTRIBUTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `M_PROMOTIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PROMOTIONLINE.M_PROMOTIONLINE_ID](../../source/tables/adempiere.m_promotionline.md) |  |  |  |
| 10 | `M_PROMOTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PROMOTION.M_PROMOTION_ID](../../source/tables/adempiere.m_promotion.md) |  |  |  |
| 11 | `OPERATION` | `VARCHAR2(2 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `M_PROMOTIONDISTRIBUTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PROMOTIONLINE](../../source/tables/adempiere.m_promotionline.md) | M_PROMOTIONLINE_ID → M_PROMOTIONLINE_ID | MPROMOTIONLINE_MPROMOTIONDISTR |
| → references | [ADEMPIERE.M_PROMOTION](../../source/tables/adempiere.m_promotion.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_MPROMOTIONDISTRIBUT |
| ← referenced by | [ADEMPIERE.M_PROMOTIONREWARD](../../source/tables/adempiere.m_promotionreward.md) | M_PROMOTIONDISTRIBUTION_ID → M_PROMOTIONDISTRIBUTION_ID | MPROMOTIONDISTRIBUTION_MPROMOT |
| ← referenced by | [ADEMPIERE.M_PROMOTIONREWARD](../../source/tables/adempiere.m_promotionreward.md) | M_TARGETDISTRIBUTION_ID → M_PROMOTIONDISTRIBUTION_ID | MTARGETDISTRIBUTION_MPROMOTION |

```mermaid
erDiagram
  ADEMPIERE_M_PROMOTIONDISTRIBUTION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR DISTRIBUTIONSORTING
    CHAR DISTRIBUTIONTYPE
    CHAR ISACTIVE
    NUMBER M_PROMOTIONDISTRIBUTION_ID PK
    NUMBER M_PROMOTIONLINE_ID FK
    NUMBER M_PROMOTION_ID FK
    VARCHAR2 OPERATION
    NUMBER QTY
    NUMBER SEQNO
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 M_PROMOTIONDISTRIBUTION_UU
  }
  ADEMPIERE_M_PROMOTIONLINE {
    NUMBER M_PROMOTIONGROUP_ID FK
    NUMBER M_PROMOTIONLINE_ID PK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_PROMOTION {
    NUMBER M_PROMOTION_ID PK
    NUMBER C_CAMPAIGN_ID FK
  }
  ADEMPIERE_M_PROMOTIONREWARD {
    NUMBER C_CHARGE_ID FK
    NUMBER M_PROMOTIONDISTRIBUTION_ID FK
    NUMBER M_PROMOTIONREWARD_ID PK
    NUMBER M_PROMOTION_ID FK
    NUMBER M_TARGETDISTRIBUTION_ID FK
  }
  ADEMPIERE_M_PROMOTIONDISTRIBUTION }o--|| ADEMPIERE_M_PROMOTIONLINE : "M_PROMOTIONLINE_ID"
  ADEMPIERE_M_PROMOTIONDISTRIBUTION }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONLINE }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--o| ADEMPIERE_M_PROMOTIONDISTRIBUTION : "M_PROMOTIONDISTRIBUTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONREWARD }o--o| ADEMPIERE_M_PROMOTIONDISTRIBUTION : "M_TARGETDISTRIBUTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PROMOTIONDISTRIBUTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PROMOTIONDISTRIBUTION](../../target/silver/tables/adempiere__m_promotiondistribution.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.CREATEDBY` |  |  |
| `DISTRIBUTIONSORTING` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.DISTRIBUTIONSORTING` |  |  |
| `DISTRIBUTIONTYPE` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.DISTRIBUTIONTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.ISACTIVE` |  |  |
| `M_PROMOTIONDISTRIBUTION_ID` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.M_PROMOTIONDISTRIBUTION_ID` |  |  |
| `M_PROMOTIONLINE_ID` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.M_PROMOTIONLINE_ID` |  |  |
| `M_PROMOTION_ID` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.M_PROMOTION_ID` |  |  |
| `OPERATION` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.OPERATION` |  |  |
| `QTY` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.QTY` |  |  |
| `SEQNO` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.UPDATEDBY` |  |  |
| `M_PROMOTIONDISTRIBUTION_UU` | `ADEMPIERE__M_PROMOTIONDISTRIBUTION.M_PROMOTIONDISTRIBUTION_UU` |  |  |
