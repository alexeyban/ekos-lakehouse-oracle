---
title: "ADEMPIERE.PP_WF_NODE_ASSET"
order: 879
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c103b7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_WF_NODE_ASSET

<!-- ekos:manual id="source-adempiere.pp_wf_node_asset" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PP_WF_NODE_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 10 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `PP_WF_NODE_ASSET_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_PPWFNODEASSET |
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | ADWFNODE_PPWFNODEASSET |

```mermaid
erDiagram
  ADEMPIERE_PP_WF_NODE_ASSET {
    NUMBER PP_WF_NODE_ASSET_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    NUMBER AD_WF_NODE_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER SEQNO
    VARCHAR2 PP_WF_NODE_ASSET_UU
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_AD_WF_NODE {
    NUMBER AD_WF_NODE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER WORKFLOW_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_PP_WF_NODE_ASSET }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_PP_WF_NODE_ASSET }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_WF_NODE_ASSET` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_WF_NODE_ASSET](../../target/silver/tables/adempiere__pp_wf_node_asset.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PP_WF_NODE_ASSET_ID` | `ADEMPIERE__PP_WF_NODE_ASSET.PP_WF_NODE_ASSET_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PP_WF_NODE_ASSET.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_WF_NODE_ASSET.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_WF_NODE_ASSET.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_WF_NODE_ASSET.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PP_WF_NODE_ASSET.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_WF_NODE_ASSET.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_WF_NODE_ASSET.ISACTIVE` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__PP_WF_NODE_ASSET.AD_WF_NODE_ID` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__PP_WF_NODE_ASSET.A_ASSET_ID` |  |  |
| `SEQNO` | `ADEMPIERE__PP_WF_NODE_ASSET.SEQNO` |  |  |
| `PP_WF_NODE_ASSET_UU` | `ADEMPIERE__PP_WF_NODE_ASSET.PP_WF_NODE_ASSET_UU` |  |  |
