---
title: "ADEMPIERE.CM_WEBPROJECT"
order: 442
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.50669d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_WEBPROJECT

<!-- ekos:manual id="source-adempiere.cm_webproject" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `META_COPYRIGHT` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `META_PUBLISHER` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `META_ROBOTSTAG` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `META_AUTHOR` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `META_CONTENT` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 17 | `AD_TREECMC_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 18 | `AD_TREECMS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 19 | `AD_TREECMM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 20 | `AD_TREECMT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 21 | `CM_WEBPROJECT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREECMC_ID → AD_TREE_ID | ADTREECMC_CMWEBPROJECT |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREECMM_ID → AD_TREE_ID | ADTREECMM_CMWEBPROJECT |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREECMS_ID → AD_TREE_ID | ADTREECMS_CMWEBPROJECT |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREECMT_ID → AD_TREE_ID | ADTREECMT_CMWEBPROJECT |
| ← referenced by | [ADEMPIERE.CM_AD_CAT](../../source/tables/adempiere.cm_ad_cat.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMADCAT |
| ← referenced by | [ADEMPIERE.CM_BROADCASTSERVER](../../source/tables/adempiere.cm_broadcastserver.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMBROADCASTSERVER |
| ← referenced by | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMCONTAINER |
| ← referenced by | [ADEMPIERE.CM_CSTAGE](../../source/tables/adempiere.cm_cstage.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMCSTAGE |
| ← referenced by | [ADEMPIERE.CM_MEDIA](../../source/tables/adempiere.cm_media.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMMEDIA |
| ← referenced by | [ADEMPIERE.CM_MEDIA_SERVER](../../source/tables/adempiere.cm_media_server.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMMEDIASERVER |
| ← referenced by | [ADEMPIERE.CM_NEWSCHANNEL](../../source/tables/adempiere.cm_newschannel.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMNEWSCHANNEL |
| ← referenced by | [ADEMPIERE.CM_TEMPLATE](../../source/tables/adempiere.cm_template.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMTEMPLATE |
| ← referenced by | [ADEMPIERE.CM_WEBPROJECT_DOMAIN](../../source/tables/adempiere.cm_webproject_domain.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMWPDOMAIN |
| ← referenced by | [ADEMPIERE.K_INDEX](../../source/tables/adempiere.k_index.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_KINDEX |
| ← referenced by | [ADEMPIERE.K_INDEXSTOP](../../source/tables/adempiere.k_indexstop.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_KINDEXSTOP |

```mermaid
erDiagram
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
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
    VARCHAR2 META_COPYRIGHT
    VARCHAR2 META_PUBLISHER
    VARCHAR2 META_ROBOTSTAG
    VARCHAR2 META_AUTHOR
    VARCHAR2 META_CONTENT
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
    VARCHAR2 CM_WEBPROJECT_UU
  }
  ADEMPIERE_AD_TREE {
    NUMBER AD_TREE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER PARENT_COLUMN_ID FK
  }
  ADEMPIERE_CM_AD_CAT {
    NUMBER CM_AD_CAT_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_BROADCASTSERVER {
    NUMBER CM_BROADCASTSERVER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CONTAINERLINK_ID FK
  }
  ADEMPIERE_CM_CSTAGE {
    NUMBER CM_CSTAGE_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CSTAGELINK_ID FK
  }
  ADEMPIERE_CM_MEDIA {
    NUMBER CM_MEDIA_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_CM_MEDIA_SERVER {
    NUMBER CM_MEDIA_SERVER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_NEWSCHANNEL {
    NUMBER CM_NEWSCHANNEL_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_TEMPLATE {
    NUMBER CM_TEMPLATE_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT_DOMAIN {
    NUMBER CM_WEBPROJECT_DOMAIN_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_CONTAINER_ID FK
  }
  ADEMPIERE_K_INDEX {
    NUMBER K_INDEX_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_K_INDEXSTOP {
    NUMBER K_INDEXSTOP_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMC_ID"
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMM_ID"
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMS_ID"
  ADEMPIERE_CM_WEBPROJECT }o--|| ADEMPIERE_AD_TREE : "AD_TREECMT_ID"
  ADEMPIERE_CM_AD_CAT }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_BROADCASTSERVER }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_CONTAINER }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_CSTAGE : "CM_CSTAGELINK_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_CSTAGE }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_MEDIA }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_MEDIA_SERVER }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_NEWSCHANNEL }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_TEMPLATE }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_WEBPROJECT_DOMAIN }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_WEBPROJECT_DOMAIN }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_K_INDEX }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_K_INDEXSTOP }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_WEBPROJECT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_WEBPROJECT](../../target/silver/tables/adempiere__cm_webproject.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_WEBPROJECT.CM_WEBPROJECT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_WEBPROJECT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_WEBPROJECT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_WEBPROJECT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_WEBPROJECT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_WEBPROJECT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_WEBPROJECT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_WEBPROJECT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_WEBPROJECT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_WEBPROJECT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_WEBPROJECT.HELP` |  |  |
| `META_COPYRIGHT` | `ADEMPIERE__CM_WEBPROJECT.META_COPYRIGHT` |  |  |
| `META_PUBLISHER` | `ADEMPIERE__CM_WEBPROJECT.META_PUBLISHER` |  |  |
| `META_ROBOTSTAG` | `ADEMPIERE__CM_WEBPROJECT.META_ROBOTSTAG` |  |  |
| `META_AUTHOR` | `ADEMPIERE__CM_WEBPROJECT.META_AUTHOR` |  |  |
| `META_CONTENT` | `ADEMPIERE__CM_WEBPROJECT.META_CONTENT` |  |  |
| `AD_TREECMC_ID` | `ADEMPIERE__CM_WEBPROJECT.AD_TREECMC_ID` |  |  |
| `AD_TREECMS_ID` | `ADEMPIERE__CM_WEBPROJECT.AD_TREECMS_ID` |  |  |
| `AD_TREECMM_ID` | `ADEMPIERE__CM_WEBPROJECT.AD_TREECMM_ID` |  |  |
| `AD_TREECMT_ID` | `ADEMPIERE__CM_WEBPROJECT.AD_TREECMT_ID` |  |  |
| `CM_WEBPROJECT_UU` | `ADEMPIERE__CM_WEBPROJECT.CM_WEBPROJECT_UU` |  |  |
