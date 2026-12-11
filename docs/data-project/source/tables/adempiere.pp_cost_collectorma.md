---
title: "ADEMPIERE.PP_COST_COLLECTORMA"
order: 859
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5b4d96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_COST_COLLECTORMA

<!-- ekos:manual id="source-adempiere.pp_cost_collectorma" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 6 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 7 | `MOVEMENTQTY` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 8 | `PP_COST_COLLECTORMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `PP_COST_COLLECTOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_COST_COLLECTOR.PP_COST_COLLECTOR_ID](../../source/tables/adempiere.pp_cost_collector.md) |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `PP_COST_COLLECTORMA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRIBUTESETINSTANCE_PPCOSTMA |
| → references | [ADEMPIERE.PP_COST_COLLECTOR](../../source/tables/adempiere.pp_cost_collector.md) | PP_COST_COLLECTOR_ID → PP_COST_COLLECTOR_ID | PPCOSTCOLLECTOR_PPCCMA |

```mermaid
erDiagram
  ADEMPIERE_PP_COST_COLLECTORMA {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER MOVEMENTQTY
    NUMBER PP_COST_COLLECTORMA_ID PK
    NUMBER PP_COST_COLLECTOR_ID FK
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PP_COST_COLLECTORMA_UU
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_PP_COST_COLLECTOR {
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_COST_COLLECTOR_ID PK
    NUMBER PP_ORDER_BOMLINE_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_PP_COST_COLLECTORMA }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_COST_COLLECTORMA }o--|| ADEMPIERE_PP_COST_COLLECTOR : "PP_COST_COLLECTOR_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_PP_COST_COLLECTOR : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_COST_COLLECTORMA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_COST_COLLECTORMA](../../target/silver/tables/adempiere__pp_cost_collectorma.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PP_COST_COLLECTORMA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_COST_COLLECTORMA.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_COST_COLLECTORMA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_COST_COLLECTORMA.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_COST_COLLECTORMA.ISACTIVE` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__PP_COST_COLLECTORMA.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `MOVEMENTQTY` | `ADEMPIERE__PP_COST_COLLECTORMA.MOVEMENTQTY` |  |  |
| `PP_COST_COLLECTORMA_ID` | `ADEMPIERE__PP_COST_COLLECTORMA.PP_COST_COLLECTORMA_ID` |  |  |
| `PP_COST_COLLECTOR_ID` | `ADEMPIERE__PP_COST_COLLECTORMA.PP_COST_COLLECTOR_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PP_COST_COLLECTORMA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_COST_COLLECTORMA.UPDATEDBY` |  |  |
| `PP_COST_COLLECTORMA_UU` | `ADEMPIERE__PP_COST_COLLECTORMA.PP_COST_COLLECTORMA_UU` |  |  |
