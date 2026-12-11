---
title: "ADEMPIERE.CM_CONTAINER"
order: 423
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.73bcef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CONTAINER

<!-- ekos:manual id="source-adempiere.cm_container" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CONTAINER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 13 | `CM_TEMPLATE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_TEMPLATE.CM_TEMPLATE_ID](../../source/tables/adempiere.cm_template.md) |  |  |  |
| 14 | `TITLE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 15 | `NOTICE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `CONTAINERTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `CONTAINERLINKURL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 18 | `RELATIVEURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 19 | `PRIORITY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 20 | `ISINDEXED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `ISSECURE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `META_ROBOTSTAG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 23 | `META_AUTHOR` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 24 | `META_COPYRIGHT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 25 | `META_CONTENT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 26 | `META_DESCRIPTION` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 27 | `META_KEYWORDS` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 28 | `META_PUBLISHER` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 29 | `STRUCTUREXML` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 30 | `CONTAINERXML` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 31 | `CM_CONTAINERLINK_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../source/tables/adempiere.cm_container.md) |  |  |  |
| 32 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 33 | `META_LANGUAGE` | `CHAR(2)` | null |  |  |  |  |  |  |
| 34 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 35 | `CM_CONTAINER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINERLINK_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERLINK |
| → references | [ADEMPIERE.CM_TEMPLATE](../../source/tables/adempiere.cm_template.md) | CM_TEMPLATE_ID → CM_TEMPLATE_ID | CMTEMPLATE_CMCONTAINER |
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMCONTAINER |
| ← referenced by | [ADEMPIERE.CM_ACCESSCONTAINER](../../source/tables/adempiere.cm_accesscontainer.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMACCESSCONTAINER |
| ← referenced by | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINERLINK_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERLINK |
| ← referenced by | [ADEMPIERE.CM_CONTAINERTTABLE](../../source/tables/adempiere.cm_containerttable.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERTTABLE |
| ← referenced by | [ADEMPIERE.CM_CONTAINER_ELEMENT](../../source/tables/adempiere.cm_container_element.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERELEMENT |
| ← referenced by | [ADEMPIERE.CM_CONTAINER_TRL](../../source/tables/adempiere.cm_container_trl.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERTRL |
| ← referenced by | [ADEMPIERE.CM_CONTAINER_URL](../../source/tables/adempiere.cm_container_url.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERURL |
| ← referenced by | [ADEMPIERE.CM_WEBPROJECT_DOMAIN](../../source/tables/adempiere.cm_webproject_domain.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMWEBPROJECTDOMAIN |

```mermaid
erDiagram
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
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
    NUMBER CM_TEMPLATE_ID FK
    VARCHAR2 TITLE
    VARCHAR2 NOTICE
    CHAR CONTAINERTYPE
    VARCHAR2 CONTAINERLINKURL
    VARCHAR2 RELATIVEURL
    NUMBER PRIORITY
    CHAR ISINDEXED
    CHAR ISSECURE
    VARCHAR2 META_ROBOTSTAG
    VARCHAR2 META_AUTHOR
    VARCHAR2 META_COPYRIGHT
    VARCHAR2 META_CONTENT
    VARCHAR2 META_DESCRIPTION
    VARCHAR2 META_KEYWORDS
    VARCHAR2 META_PUBLISHER
    VARCHAR2 STRUCTUREXML
    VARCHAR2 CONTAINERXML
    NUMBER CM_CONTAINERLINK_ID FK
    CHAR ISSUMMARY
    CHAR META_LANGUAGE
    CHAR ISVALID
    VARCHAR2 CM_CONTAINER_UU
  }
  ADEMPIERE_CM_TEMPLATE {
    NUMBER CM_TEMPLATE_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_CM_ACCESSCONTAINER {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_CONTAINER_ID PK,FK
  }
  ADEMPIERE_CM_CONTAINERTTABLE {
    NUMBER CM_CONTAINERTTABLE_ID PK
    NUMBER CM_CONTAINER_ID FK
    NUMBER CM_TEMPLATETABLE_ID FK
  }
  ADEMPIERE_CM_CONTAINER_ELEMENT {
    NUMBER CM_CONTAINER_ELEMENT_ID PK
    NUMBER CM_CONTAINER_ID FK
  }
  ADEMPIERE_CM_CONTAINER_TRL {
    NUMBER CM_CONTAINER_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_CM_CONTAINER_URL {
    NUMBER CM_CONTAINER_URL_ID PK
    NUMBER CM_CONTAINER_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT_DOMAIN {
    NUMBER CM_WEBPROJECT_DOMAIN_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_CONTAINER_ID FK
  }
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_CONTAINER }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_TEMPLATE }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_ACCESSCONTAINER }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINERTTABLE }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINER_ELEMENT }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINER_TRL }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINER_URL }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_WEBPROJECT_DOMAIN }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_WEBPROJECT_DOMAIN }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CONTAINER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CONTAINER](../../target/silver/tables/adempiere__cm_container.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CONTAINER_ID` | `ADEMPIERE__CM_CONTAINER.CM_CONTAINER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CONTAINER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CONTAINER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CONTAINER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CONTAINER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CONTAINER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CONTAINER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CONTAINER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_CONTAINER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CONTAINER.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_CONTAINER.HELP` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_CONTAINER.CM_WEBPROJECT_ID` |  |  |
| `CM_TEMPLATE_ID` | `ADEMPIERE__CM_CONTAINER.CM_TEMPLATE_ID` |  |  |
| `TITLE` | `ADEMPIERE__CM_CONTAINER.TITLE` |  |  |
| `NOTICE` | `ADEMPIERE__CM_CONTAINER.NOTICE` |  |  |
| `CONTAINERTYPE` | `ADEMPIERE__CM_CONTAINER.CONTAINERTYPE` |  |  |
| `CONTAINERLINKURL` | `ADEMPIERE__CM_CONTAINER.CONTAINERLINKURL` |  |  |
| `RELATIVEURL` | `ADEMPIERE__CM_CONTAINER.RELATIVEURL` |  |  |
| `PRIORITY` | `ADEMPIERE__CM_CONTAINER.PRIORITY` |  |  |
| `ISINDEXED` | `ADEMPIERE__CM_CONTAINER.ISINDEXED` |  |  |
| `ISSECURE` | `ADEMPIERE__CM_CONTAINER.ISSECURE` |  |  |
| `META_ROBOTSTAG` | `ADEMPIERE__CM_CONTAINER.META_ROBOTSTAG` |  |  |
| `META_AUTHOR` | `ADEMPIERE__CM_CONTAINER.META_AUTHOR` |  |  |
| `META_COPYRIGHT` | `ADEMPIERE__CM_CONTAINER.META_COPYRIGHT` |  |  |
| `META_CONTENT` | `ADEMPIERE__CM_CONTAINER.META_CONTENT` |  |  |
| `META_DESCRIPTION` | `ADEMPIERE__CM_CONTAINER.META_DESCRIPTION` |  |  |
| `META_KEYWORDS` | `ADEMPIERE__CM_CONTAINER.META_KEYWORDS` |  |  |
| `META_PUBLISHER` | `ADEMPIERE__CM_CONTAINER.META_PUBLISHER` |  |  |
| `STRUCTUREXML` | `ADEMPIERE__CM_CONTAINER.STRUCTUREXML` |  |  |
| `CONTAINERXML` | `ADEMPIERE__CM_CONTAINER.CONTAINERXML` |  |  |
| `CM_CONTAINERLINK_ID` | `ADEMPIERE__CM_CONTAINER.CM_CONTAINERLINK_ID` |  |  |
| `ISSUMMARY` | `ADEMPIERE__CM_CONTAINER.ISSUMMARY` |  |  |
| `META_LANGUAGE` | `ADEMPIERE__CM_CONTAINER.META_LANGUAGE` |  |  |
| `ISVALID` | `ADEMPIERE__CM_CONTAINER.ISVALID` |  |  |
| `CM_CONTAINER_UU` | `ADEMPIERE__CM_CONTAINER.CM_CONTAINER_UU` |  |  |
