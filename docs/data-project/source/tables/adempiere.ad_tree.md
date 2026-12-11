---
title: "ADEMPIERE.AD_TREE"
order: 279
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e15917
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TREE

<!-- ekos:manual id="source-adempiere.ad_tree" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_TREE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `TREETYPE` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISALLNODES` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `AD_TREE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `ISTREEDRIVENBYVALUE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 18 | `ISLOADALLNODESIMMEDIATELY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `ISVALUEDISPLAYED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `PARENT_COLUMN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADTREE |
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | PARENT_COLUMN_ID → AD_COLUMN_ID | PARENTCOLUMN_ADTREE |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_ACTIVITY_ID → AD_TREE_ID | ADTREEACTIVITY_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_BPARTNER_ID → AD_TREE_ID | ADTREEBPARTNER_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_CAMPAIGN_ID → AD_TREE_ID | ADTREECAMPAIGN_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_MENU_ID → AD_TREE_ID | ADTREEMENU_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_ORG_ID → AD_TREE_ID | ADTREEORG_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_PRODUCT_ID → AD_TREE_ID | ADTREEPRODUCT_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_PROJECT_ID → AD_TREE_ID | ADTREEPROJECT_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_TREE_SALESREGION_ID → AD_TREE_ID | ADTREESALESREG_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_TREE_ORG_ID → AD_TREE_ID | ADTREEORG_ADROLE |
| ← referenced by | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_TREE_MENU_ID → AD_TREE_ID | ADTREE_ADROLE |
| ← referenced by | [ADEMPIERE.AD_TREEBAR](../../source/tables/adempiere.ad_treebar.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREEBAR |
| ← referenced by | [ADEMPIERE.AD_TREENODE](../../source/tables/adempiere.ad_treenode.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODE |
| ← referenced by | [ADEMPIERE.AD_TREENODEBP](../../source/tables/adempiere.ad_treenodebp.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEBP |
| ← referenced by | [ADEMPIERE.AD_TREENODECMC](../../source/tables/adempiere.ad_treenodecmc.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODECMC |
| ← referenced by | [ADEMPIERE.AD_TREENODECMM](../../source/tables/adempiere.ad_treenodecmm.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODECMM |
| ← referenced by | [ADEMPIERE.AD_TREENODECMS](../../source/tables/adempiere.ad_treenodecms.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODECMS |
| ← referenced by | [ADEMPIERE.AD_TREENODECMT](../../source/tables/adempiere.ad_treenodecmt.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODECMT |
| ← referenced by | [ADEMPIERE.AD_TREENODEMM](../../source/tables/adempiere.ad_treenodemm.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEMM |
| ← referenced by | [ADEMPIERE.AD_TREENODEPR](../../source/tables/adempiere.ad_treenodepr.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEPR |
| ← referenced by | [ADEMPIERE.AD_TREENODEU1](../../source/tables/adempiere.ad_treenodeu1.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEU1 |
| ← referenced by | [ADEMPIERE.AD_TREENODEU2](../../source/tables/adempiere.ad_treenodeu2.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEU2 |
| ← referenced by | [ADEMPIERE.AD_TREENODEU3](../../source/tables/adempiere.ad_treenodeu3.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEU3 |
| ← referenced by | [ADEMPIERE.AD_TREENODEU4](../../source/tables/adempiere.ad_treenodeu4.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEU4 |
| ← referenced by | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | AD_TREECMC_ID → AD_TREE_ID | ADTREECMC_CMWEBPROJECT |
| ← referenced by | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | AD_TREECMM_ID → AD_TREE_ID | ADTREECMM_CMWEBPROJECT |
| ← referenced by | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | AD_TREECMS_ID → AD_TREE_ID | ADTREECMS_CMWEBPROJECT |
| ← referenced by | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | AD_TREECMT_ID → AD_TREE_ID | ADTREECMT_CMWEBPROJECT |
| ← referenced by | [ADEMPIERE.C_ELEMENT](../../source/tables/adempiere.c_element.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_CELEMENT |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_ACCOUNT_ID → AD_TREE_ID | ADTREEACCOUNT_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_ACTIVITY_ID → AD_TREE_ID | ADTREEACTIVITY_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_BPARTNER_ID → AD_TREE_ID | ADTREEBPARTNER_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_CAMPAIGN_ID → AD_TREE_ID | ADTREECAMPAIGN_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_ORG_ID → AD_TREE_ID | ADTREEORG_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_PRODUCT_ID → AD_TREE_ID | ADTREEPRODUCT_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_PROJECT_ID → AD_TREE_ID | ADTREEPROJECT_PAHIERARCHY |
| ← referenced by | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | AD_TREE_SALESREGION_ID → AD_TREE_ID | ADTREESR_PAHIERARCHY |

```mermaid
erDiagram
  ADEMPIERE_AD_TREE {
    NUMBER AD_TREE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR TREETYPE
    CHAR ISALLNODES
    CHAR PROCESSING
    CHAR ISDEFAULT
    VARCHAR2 AD_TREE_UU
    CHAR ISTREEDRIVENBYVALUE
    NUMBER AD_TABLE_ID FK
    CHAR ISLOADALLNODESIMMEDIATELY
    CHAR ISVALUEDISPLAYED
    NUMBER PARENT_COLUMN_ID FK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_CLIENTINFO {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_ACCTSCHEMA1_ID FK
    NUMBER C_UOM_VOLUME_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_TIME_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER M_PRODUCTFREIGHT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER LOGO_ID FK
    NUMBER LOGOREPORT_ID FK
    NUMBER LOGOWEB_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
    NUMBER STORAGEARCHIVE_ID FK
    NUMBER C_CHARGEFREIGHT_ID FK
    NUMBER STORAGEIMAGE_ID FK
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
  }
  ADEMPIERE_AD_TREEBAR {
    NUMBER AD_TREE_ID PK,FK
    NUMBER AD_USER_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODE {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODEBP {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODECMC {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODECMM {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODECMS {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODECMT {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODEMM {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODEPR {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODEU1 {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODEU2 {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODEU3 {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREENODEU4 {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_C_ELEMENT {
    NUMBER C_ELEMENT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TREE_ID FK
  }
  ADEMPIERE_PA_HIERARCHY {
    NUMBER PA_HIERARCHY_ID PK
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_ACCOUNT_ID FK
  }
  ADEMPIERE_AD_TREE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TREE }o--o| ADEMPIERE_AD_COLUMN : "PARENT_COLUMN_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_ACTIVITY_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_BPARTNER_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_CAMPAIGN_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_MENU_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_ORG_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_PRODUCT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_PROJECT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_TREE : "AD_TREE_SALESREGION_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_TREE : "AD_TREE_ORG_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_TREE : "AD_TREE_MENU_ID"
  ADEMPIERE_AD_TREEBAR }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODE }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODEBP }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODECMC }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODECMM }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODECMS }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODECMT }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODEMM }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODEPR }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODEU1 }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODEU2 }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODEU3 }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREENODEU4 }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMC_ID"
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMM_ID"
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMS_ID"
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMT_ID"
  ADEMPIERE_C_ELEMENT }o--o| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ACCOUNT_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ACTIVITY_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_BPARTNER_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_CAMPAIGN_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ORG_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_PRODUCT_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_PROJECT_ID"
  ADEMPIERE_PA_HIERARCHY }o--|| ADEMPIERE_AD_TREE : "AD_TREE_SALESREGION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TREE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TREE](../../target/silver/tables/adempiere__ad_tree.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_TREE_ID` | `ADEMPIERE__AD_TREE.AD_TREE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TREE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TREE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_TREE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TREE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TREE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TREE.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TREE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_TREE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_TREE.DESCRIPTION` |  |  |
| `TREETYPE` | `ADEMPIERE__AD_TREE.TREETYPE` |  |  |
| `ISALLNODES` | `ADEMPIERE__AD_TREE.ISALLNODES` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_TREE.PROCESSING` |  |  |
| `ISDEFAULT` | `ADEMPIERE__AD_TREE.ISDEFAULT` |  |  |
| `AD_TREE_UU` | `ADEMPIERE__AD_TREE.AD_TREE_UU` |  |  |
| `ISTREEDRIVENBYVALUE` | `ADEMPIERE__AD_TREE.ISTREEDRIVENBYVALUE` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_TREE.AD_TABLE_ID` |  |  |
| `ISLOADALLNODESIMMEDIATELY` | `ADEMPIERE__AD_TREE.ISLOADALLNODESIMMEDIATELY` |  |  |
| `ISVALUEDISPLAYED` | `ADEMPIERE__AD_TREE.ISVALUEDISPLAYED` |  |  |
| `PARENT_COLUMN_ID` | `ADEMPIERE__AD_TREE.PARENT_COLUMN_ID` |  |  |
