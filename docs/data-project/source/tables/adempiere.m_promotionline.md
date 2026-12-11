---
title: "ADEMPIERE.M_PROMOTIONLINE"
order: 794
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4b8cf0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PROMOTIONLINE

<!-- ekos:manual id="source-adempiere.m_promotionline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `ISMANDATORYPL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `M_PROMOTIONGROUP_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PROMOTIONGROUP.M_PROMOTIONGROUP_ID](../../source/tables/adempiere.m_promotiongroup.md) |  |  |  |
| 8 | `M_PROMOTIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `M_PROMOTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PROMOTION.M_PROMOTION_ID](../../source/tables/adempiere.m_promotion.md) |  |  |  |
| 10 | `MINIMUMAMT` | `NUMBER` | null |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `M_PROMOTIONLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PROMOTIONGROUP](../../source/tables/adempiere.m_promotiongroup.md) | M_PROMOTIONGROUP_ID → M_PROMOTIONGROUP_ID | MPROMOTIONGROUP_MPROMOTIONLINE |
| → references | [ADEMPIERE.M_PROMOTION](../../source/tables/adempiere.m_promotion.md) | M_PROMOTION_ID → M_PROMOTION_ID | MPROMOTION_MPROMOTIONLINE |
| ← referenced by | [ADEMPIERE.M_PROMOTIONDISTRIBUTION](../../source/tables/adempiere.m_promotiondistribution.md) | M_PROMOTIONLINE_ID → M_PROMOTIONLINE_ID | MPROMOTIONLINE_MPROMOTIONDISTR |

```mermaid
erDiagram
  ADEMPIERE_M_PROMOTIONLINE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISMANDATORYPL
    NUMBER M_PROMOTIONGROUP_ID FK
    NUMBER M_PROMOTIONLINE_ID PK
    NUMBER M_PROMOTION_ID FK
    NUMBER MINIMUMAMT
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 M_PROMOTIONLINE_UU
  }
  ADEMPIERE_M_PROMOTIONGROUP {
    NUMBER M_PROMOTIONGROUP_ID PK
  }
  ADEMPIERE_M_PROMOTION {
    NUMBER M_PROMOTION_ID PK
    NUMBER C_CAMPAIGN_ID FK
  }
  ADEMPIERE_M_PROMOTIONDISTRIBUTION {
    NUMBER M_PROMOTIONDISTRIBUTION_ID PK
    NUMBER M_PROMOTIONLINE_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_PROMOTIONLINE }o--o| ADEMPIERE_M_PROMOTIONGROUP : "M_PROMOTIONGROUP_ID"
  ADEMPIERE_M_PROMOTIONLINE }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
  ADEMPIERE_M_PROMOTIONDISTRIBUTION }o--|| ADEMPIERE_M_PROMOTIONLINE : "M_PROMOTIONLINE_ID"
  ADEMPIERE_M_PROMOTIONDISTRIBUTION }o--|| ADEMPIERE_M_PROMOTION : "M_PROMOTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PROMOTIONLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PROMOTIONLINE](../../target/silver/tables/adempiere__m_promotionline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_PROMOTIONLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PROMOTIONLINE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PROMOTIONLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PROMOTIONLINE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PROMOTIONLINE.ISACTIVE` |  |  |
| `ISMANDATORYPL` | `ADEMPIERE__M_PROMOTIONLINE.ISMANDATORYPL` |  |  |
| `M_PROMOTIONGROUP_ID` | `ADEMPIERE__M_PROMOTIONLINE.M_PROMOTIONGROUP_ID` |  |  |
| `M_PROMOTIONLINE_ID` | `ADEMPIERE__M_PROMOTIONLINE.M_PROMOTIONLINE_ID` |  |  |
| `M_PROMOTION_ID` | `ADEMPIERE__M_PROMOTIONLINE.M_PROMOTION_ID` |  |  |
| `MINIMUMAMT` | `ADEMPIERE__M_PROMOTIONLINE.MINIMUMAMT` |  |  |
| `UPDATED` | `ADEMPIERE__M_PROMOTIONLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PROMOTIONLINE.UPDATEDBY` |  |  |
| `M_PROMOTIONLINE_UU` | `ADEMPIERE__M_PROMOTIONLINE.M_PROMOTIONLINE_UU` |  |  |
