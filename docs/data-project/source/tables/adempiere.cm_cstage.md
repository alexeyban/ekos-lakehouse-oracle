---
title: "ADEMPIERE.CM_CSTAGE"
order: 429
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c8b0b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CSTAGE

<!-- ekos:manual id="source-adempiere.cm_cstage" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CSTAGE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 31 | `CM_CSTAGELINK_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_CSTAGE.CM_CSTAGE_ID](../../source/tables/adempiere.cm_cstage.md) |  |  |  |
| 32 | `ISMODIFIED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 33 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 34 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 35 | `META_LANGUAGE` | `CHAR(2)` | null |  |  |  |  |  |  |
| 36 | `ISVALID` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 37 | `CM_CSTAGE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CSTAGE](../../source/tables/adempiere.cm_cstage.md) | CM_CSTAGELINK_ID → CM_CSTAGE_ID | CMCSTAGE_CMCSTAGELINK |
| → references | [ADEMPIERE.CM_TEMPLATE](../../source/tables/adempiere.cm_template.md) | CM_TEMPLATE_ID → CM_TEMPLATE_ID | CMTEMPLATE_CMCSTAGE |
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMCSTAGE |
| ← referenced by | [ADEMPIERE.CM_ACCESSSTAGE](../../source/tables/adempiere.cm_accessstage.md) | CM_CSTAGE_ID → CM_CSTAGE_ID | CMCSTAGE_CMACCESSSTAGE |
| ← referenced by | [ADEMPIERE.CM_CSTAGE](../../source/tables/adempiere.cm_cstage.md) | CM_CSTAGELINK_ID → CM_CSTAGE_ID | CMCSTAGE_CMCSTAGELINK |
| ← referenced by | [ADEMPIERE.CM_CSTAGETTABLE](../../source/tables/adempiere.cm_cstagettable.md) | CM_CSTAGE_ID → CM_CSTAGE_ID | CMSTAGE_CMCSTAGETTABLE |
| ← referenced by | [ADEMPIERE.CM_CSTAGE_ELEMENT](../../source/tables/adempiere.cm_cstage_element.md) | CM_CSTAGE_ID → CM_CSTAGE_ID | CMCSTAGE_CMCSTAGEELEMENT |
| ← referenced by | [ADEMPIERE.CM_CSTAGE_TRL](../../source/tables/adempiere.cm_cstage_trl.md) | CM_CSTAGE_ID → CM_CSTAGE_ID | CMCSTAGE_CMCSTAGETRL |

```mermaid
erDiagram
  ADEMPIERE_CM_CSTAGE {
    NUMBER CM_CSTAGE_ID PK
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
    NUMBER CM_CSTAGELINK_ID FK
    CHAR ISMODIFIED
    CHAR PROCESSING
    CHAR ISSUMMARY
    CHAR META_LANGUAGE
    CHAR ISVALID
    VARCHAR2 CM_CSTAGE_UU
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
  ADEMPIERE_CM_ACCESSSTAGE {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_CSTAGE_ID PK,FK
  }
  ADEMPIERE_CM_CSTAGETTABLE {
    NUMBER CM_CSTAGETTABLE_ID PK
    NUMBER CM_CSTAGE_ID FK
    NUMBER CM_TEMPLATETABLE_ID FK
  }
  ADEMPIERE_CM_CSTAGE_ELEMENT {
    NUMBER CM_CSTAGE_ELEMENT_ID PK
    NUMBER CM_CSTAGE_ID FK
  }
  ADEMPIERE_CM_CSTAGE_TRL {
    NUMBER CM_CSTAGE_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_CSTAGE : "CM_CSTAGELINK_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_CSTAGE }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_TEMPLATE }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_ACCESSSTAGE }o--|| ADEMPIERE_CM_CSTAGE : "CM_CSTAGE_ID"
  ADEMPIERE_CM_CSTAGETTABLE }o--|| ADEMPIERE_CM_CSTAGE : "CM_CSTAGE_ID"
  ADEMPIERE_CM_CSTAGE_ELEMENT }o--|| ADEMPIERE_CM_CSTAGE : "CM_CSTAGE_ID"
  ADEMPIERE_CM_CSTAGE_TRL }o--|| ADEMPIERE_CM_CSTAGE : "CM_CSTAGE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CSTAGE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CSTAGE](../../target/silver/tables/adempiere__cm_cstage.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CSTAGE_ID` | `ADEMPIERE__CM_CSTAGE.CM_CSTAGE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CSTAGE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CSTAGE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CSTAGE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CSTAGE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CSTAGE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CSTAGE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CSTAGE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_CSTAGE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CSTAGE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_CSTAGE.HELP` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_CSTAGE.CM_WEBPROJECT_ID` |  |  |
| `CM_TEMPLATE_ID` | `ADEMPIERE__CM_CSTAGE.CM_TEMPLATE_ID` |  |  |
| `TITLE` | `ADEMPIERE__CM_CSTAGE.TITLE` |  |  |
| `NOTICE` | `ADEMPIERE__CM_CSTAGE.NOTICE` |  |  |
| `CONTAINERTYPE` | `ADEMPIERE__CM_CSTAGE.CONTAINERTYPE` |  |  |
| `CONTAINERLINKURL` | `ADEMPIERE__CM_CSTAGE.CONTAINERLINKURL` |  |  |
| `RELATIVEURL` | `ADEMPIERE__CM_CSTAGE.RELATIVEURL` |  |  |
| `PRIORITY` | `ADEMPIERE__CM_CSTAGE.PRIORITY` |  |  |
| `ISINDEXED` | `ADEMPIERE__CM_CSTAGE.ISINDEXED` |  |  |
| `ISSECURE` | `ADEMPIERE__CM_CSTAGE.ISSECURE` |  |  |
| `META_ROBOTSTAG` | `ADEMPIERE__CM_CSTAGE.META_ROBOTSTAG` |  |  |
| `META_AUTHOR` | `ADEMPIERE__CM_CSTAGE.META_AUTHOR` |  |  |
| `META_COPYRIGHT` | `ADEMPIERE__CM_CSTAGE.META_COPYRIGHT` |  |  |
| `META_CONTENT` | `ADEMPIERE__CM_CSTAGE.META_CONTENT` |  |  |
| `META_DESCRIPTION` | `ADEMPIERE__CM_CSTAGE.META_DESCRIPTION` |  |  |
| `META_KEYWORDS` | `ADEMPIERE__CM_CSTAGE.META_KEYWORDS` |  |  |
| `META_PUBLISHER` | `ADEMPIERE__CM_CSTAGE.META_PUBLISHER` |  |  |
| `STRUCTUREXML` | `ADEMPIERE__CM_CSTAGE.STRUCTUREXML` |  |  |
| `CONTAINERXML` | `ADEMPIERE__CM_CSTAGE.CONTAINERXML` |  |  |
| `CM_CSTAGELINK_ID` | `ADEMPIERE__CM_CSTAGE.CM_CSTAGELINK_ID` |  |  |
| `ISMODIFIED` | `ADEMPIERE__CM_CSTAGE.ISMODIFIED` |  |  |
| `PROCESSING` | `ADEMPIERE__CM_CSTAGE.PROCESSING` |  |  |
| `ISSUMMARY` | `ADEMPIERE__CM_CSTAGE.ISSUMMARY` |  |  |
| `META_LANGUAGE` | `ADEMPIERE__CM_CSTAGE.META_LANGUAGE` |  |  |
| `ISVALID` | `ADEMPIERE__CM_CSTAGE.ISVALID` |  |  |
| `CM_CSTAGE_UU` | `ADEMPIERE__CM_CSTAGE.CM_CSTAGE_UU` |  |  |
