---
title: "ADEMPIERE.CM_TEMPLATE"
order: 439
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.82850f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_TEMPLATE

<!-- ekos:manual id="source-adempiere.cm_template" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_TEMPLATE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 13 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `ISINCLUDE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISUSEAD` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `ISNEWS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `ELEMENTS` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 18 | `TEMPLATEXST` | `CLOB` | null |  |  |  |  |  |  |
| 19 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 22 | `CM_TEMPLATE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMTEMPLATE |
| ← referenced by | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_TEMPLATE_ID → CM_TEMPLATE_ID | CMTEMPLATE_CMCONTAINER |
| ← referenced by | [ADEMPIERE.CM_CSTAGE](../../source/tables/adempiere.cm_cstage.md) | CM_TEMPLATE_ID → CM_TEMPLATE_ID | CMTEMPLATE_CMCSTAGE |
| ← referenced by | [ADEMPIERE.CM_TEMPLATETABLE](../../source/tables/adempiere.cm_templatetable.md) | CM_TEMPLATE_ID → CM_TEMPLATE_ID | CMTEMPLATE_CMTTABLE |
| ← referenced by | [ADEMPIERE.CM_TEMPLATE_AD_CAT](../../source/tables/adempiere.cm_template_ad_cat.md) | CM_TEMPLATE_ID → CM_TEMPLATE_ID | CMTEMPLATE_CMTEMPLATEADCAT |

```mermaid
erDiagram
  ADEMPIERE_CM_TEMPLATE {
    NUMBER CM_TEMPLATE_ID PK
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
    NUMBER CM_WEBPROJECT_ID FK
    VARCHAR2 VALUE
    CHAR ISINCLUDE
    CHAR ISUSEAD
    CHAR ISNEWS
    VARCHAR2 ELEMENTS
    CLOB TEMPLATEXST
    CHAR ISSUMMARY
    CHAR ISVALID
    CHAR PROCESSING
    VARCHAR2 CM_TEMPLATE_UU
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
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
  ADEMPIERE_CM_TEMPLATETABLE {
    NUMBER CM_TEMPLATETABLE_ID PK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_CM_TEMPLATE_AD_CAT {
    NUMBER CM_AD_CAT_ID PK,FK
    NUMBER CM_TEMPLATE_ID PK,FK
  }
  ADEMPIERE_CM_TEMPLATE }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_CONTAINER }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_CSTAGE : "CM_CSTAGELINK_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_CSTAGE }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_TEMPLATETABLE }o--|| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_TEMPLATE_AD_CAT }o--|| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_TEMPLATE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_TEMPLATE](../../target/silver/tables/adempiere__cm_template.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_TEMPLATE_ID` | `ADEMPIERE__CM_TEMPLATE.CM_TEMPLATE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_TEMPLATE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_TEMPLATE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_TEMPLATE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_TEMPLATE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_TEMPLATE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_TEMPLATE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_TEMPLATE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_TEMPLATE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_TEMPLATE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_TEMPLATE.HELP` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_TEMPLATE.CM_WEBPROJECT_ID` |  |  |
| `VALUE` | `ADEMPIERE__CM_TEMPLATE.VALUE` |  |  |
| `ISINCLUDE` | `ADEMPIERE__CM_TEMPLATE.ISINCLUDE` |  |  |
| `ISUSEAD` | `ADEMPIERE__CM_TEMPLATE.ISUSEAD` |  |  |
| `ISNEWS` | `ADEMPIERE__CM_TEMPLATE.ISNEWS` |  |  |
| `ELEMENTS` | `ADEMPIERE__CM_TEMPLATE.ELEMENTS` |  |  |
| `TEMPLATEXST` | `ADEMPIERE__CM_TEMPLATE.TEMPLATEXST` |  |  |
| `ISSUMMARY` | `ADEMPIERE__CM_TEMPLATE.ISSUMMARY` |  |  |
| `ISVALID` | `ADEMPIERE__CM_TEMPLATE.ISVALID` |  |  |
| `PROCESSING` | `ADEMPIERE__CM_TEMPLATE.PROCESSING` |  |  |
| `CM_TEMPLATE_UU` | `ADEMPIERE__CM_TEMPLATE.CM_TEMPLATE_UU` |  |  |
