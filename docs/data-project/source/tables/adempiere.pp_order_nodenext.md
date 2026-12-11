---
title: "ADEMPIERE.PP_ORDER_NODENEXT"
order: 868
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4b4d2a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_ORDER_NODENEXT

<!-- ekos:manual id="source-adempiere.pp_order_nodenext" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_WF_NEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 4 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 8 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISSTDUSERWORKFLOW` | `CHAR(1)` | null |  |  |  |  |  |  |
| 11 | `PP_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER.PP_ORDER_ID](../../source/tables/adempiere.pp_order.md) |  |  |  |
| 12 | `PP_ORDER_NEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_ID](../../source/tables/adempiere.pp_order_node.md) |  |  |  |
| 13 | `PP_ORDER_NODENEXT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 14 | `PP_ORDER_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_ID](../../source/tables/adempiere.pp_order_node.md) |  |  |  |
| 15 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `TRANSITIONCODE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 18 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 19 | `PP_ORDER_NODENEXT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NEXT_ID → AD_WF_NODE_ID | ADWFNEXT_PPORDERNODENEXT |
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | ADWFNODE_PPORDERNODENEXT |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_PPORDERNODENEXT |
| → references | [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md) | PP_ORDER_NEXT_ID → PP_ORDER_NODE_ID | PPORDERNEXT_PPORDERNODENEXT |
| → references | [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md) | PP_ORDER_NODE_ID → PP_ORDER_NODE_ID | PPORDERNODE_PPORDERNODENEXT |
| → references | [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md) | PP_ORDER_ID → PP_ORDER_ID | PPORDER_PPORDERNODENEXT |

```mermaid
erDiagram
  ADEMPIERE_PP_ORDER_NODENEXT {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_WF_NEXT_ID FK
    NUMBER AD_WF_NODE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 ENTITYTYPE FK
    CHAR ISACTIVE
    CHAR ISSTDUSERWORKFLOW
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NEXT_ID FK
    NUMBER PP_ORDER_NODENEXT_ID PK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER SEQNO
    VARCHAR2 TRANSITIONCODE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PP_ORDER_NODENEXT_UU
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_PP_ORDER_NODE {
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_BPARTNER_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID PK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER WORKFLOW_ID FK
  }
  ADEMPIERE_PP_ORDER {
    NUMBER S_RESOURCE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER PP_ORDER_ID PK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER PLANNER_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_WORKFLOW_ID FK
  }
  ADEMPIERE_PP_ORDER_NODENEXT }o--o| ADEMPIERE_AD_WF_NODE : "AD_WF_NEXT_ID"
  ADEMPIERE_PP_ORDER_NODENEXT }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_PP_ORDER_NODENEXT }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_PP_ORDER_NODENEXT }o--o| ADEMPIERE_PP_ORDER_NODE : "PP_ORDER_NEXT_ID"
  ADEMPIERE_PP_ORDER_NODENEXT }o--|| ADEMPIERE_PP_ORDER_NODE : "PP_ORDER_NODE_ID"
  ADEMPIERE_PP_ORDER_NODENEXT }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_ORDER_NODENEXT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_ORDER_NODENEXT](../../target/silver/tables/adempiere__pp_order_nodenext.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.AD_ORG_ID` |  |  |
| `AD_WF_NEXT_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.AD_WF_NEXT_ID` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.AD_WF_NODE_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_ORDER_NODENEXT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_ORDER_NODENEXT.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PP_ORDER_NODENEXT.DESCRIPTION` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__PP_ORDER_NODENEXT.ENTITYTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_ORDER_NODENEXT.ISACTIVE` |  |  |
| `ISSTDUSERWORKFLOW` | `ADEMPIERE__PP_ORDER_NODENEXT.ISSTDUSERWORKFLOW` |  |  |
| `PP_ORDER_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.PP_ORDER_ID` |  |  |
| `PP_ORDER_NEXT_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.PP_ORDER_NEXT_ID` |  |  |
| `PP_ORDER_NODENEXT_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.PP_ORDER_NODENEXT_ID` |  |  |
| `PP_ORDER_NODE_ID` | `ADEMPIERE__PP_ORDER_NODENEXT.PP_ORDER_NODE_ID` |  |  |
| `SEQNO` | `ADEMPIERE__PP_ORDER_NODENEXT.SEQNO` |  |  |
| `TRANSITIONCODE` | `ADEMPIERE__PP_ORDER_NODENEXT.TRANSITIONCODE` |  |  |
| `UPDATED` | `ADEMPIERE__PP_ORDER_NODENEXT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_ORDER_NODENEXT.UPDATEDBY` |  |  |
| `PP_ORDER_NODENEXT_UU` | `ADEMPIERE__PP_ORDER_NODENEXT.PP_ORDER_NODENEXT_UU` |  |  |
