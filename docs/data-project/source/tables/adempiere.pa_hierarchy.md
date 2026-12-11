---
title: "ADEMPIERE.PA_HIERARCHY"
order: 841
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.55e9f0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_HIERARCHY

<!-- ekos:manual id="source-adempiere.pa_hierarchy" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_HIERARCHY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_TREE_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 13 | `AD_TREE_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 14 | `AD_TREE_PROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 15 | `AD_TREE_SALESREGION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 16 | `AD_TREE_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 17 | `AD_TREE_CAMPAIGN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 18 | `AD_TREE_ACTIVITY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 19 | `AD_TREE_ACCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 20 | `PA_HIERARCHY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_ACCOUNT_ID → AD_TREE_ID | ADTREEACCOUNT_PAHIERARCHY |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_ACTIVITY_ID → AD_TREE_ID | ADTREEACTIVITY_PAHIERARCHY |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_BPARTNER_ID → AD_TREE_ID | ADTREEBPARTNER_PAHIERARCHY |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_CAMPAIGN_ID → AD_TREE_ID | ADTREECAMPAIGN_PAHIERARCHY |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_ORG_ID → AD_TREE_ID | ADTREEORG_PAHIERARCHY |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_PRODUCT_ID → AD_TREE_ID | ADTREEPRODUCT_PAHIERARCHY |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_PROJECT_ID → AD_TREE_ID | ADTREEPROJECT_PAHIERARCHY |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_SALESREGION_ID → AD_TREE_ID | ADTREESR_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md) | PA_HIERARCHY_ID → PA_HIERARCHY_ID | PAHIERARCHY_PAMEASURE |

```mermaid
erDiagram
  ADEMPIERE_PA_HIERARCHY {
    NUMBER PA_HIERARCHY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_ACCOUNT_ID FK
    VARCHAR2 PA_HIERARCHY_UU
  }
  ADEMPIERE_AD_TREE {
    NUMBER AD_TREE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER PARENT_COLUMN_ID FK
  }
  ADEMPIERE_PA_MEASURE {
    NUMBER PA_MEASURE_ID PK
    NUMBER PA_MEASURECALC_ID FK
    NUMBER PA_BENCHMARK_ID FK
    NUMBER PA_RATIO_ID FK
    NUMBER PA_HIERARCHY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_PROJECTTYPE_ID FK
  }
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ACCOUNT_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ACTIVITY_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_BPARTNER_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_CAMPAIGN_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ORG_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_PRODUCT_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_PROJECT_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_SALESREGION_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_HIERARCHY : "PA_HIERARCHY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_HIERARCHY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_HIERARCHY](../../target/silver/tables/adempiere__pa_hierarchy.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_HIERARCHY_ID` | `ADEMPIERE__PA_HIERARCHY.PA_HIERARCHY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_HIERARCHY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_HIERARCHY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_HIERARCHY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_HIERARCHY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_HIERARCHY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_HIERARCHY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_HIERARCHY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_HIERARCHY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_HIERARCHY.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__PA_HIERARCHY.HELP` |  |  |
| `AD_TREE_ORG_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_ORG_ID` |  |  |
| `AD_TREE_BPARTNER_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_BPARTNER_ID` |  |  |
| `AD_TREE_PROJECT_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_PROJECT_ID` |  |  |
| `AD_TREE_SALESREGION_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_SALESREGION_ID` |  |  |
| `AD_TREE_PRODUCT_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_PRODUCT_ID` |  |  |
| `AD_TREE_CAMPAIGN_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_CAMPAIGN_ID` |  |  |
| `AD_TREE_ACTIVITY_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_ACTIVITY_ID` |  |  |
| `AD_TREE_ACCOUNT_ID` | `ADEMPIERE__PA_HIERARCHY.AD_TREE_ACCOUNT_ID` |  |  |
| `PA_HIERARCHY_UU` | `ADEMPIERE__PA_HIERARCHY.PA_HIERARCHY_UU` |  |  |
