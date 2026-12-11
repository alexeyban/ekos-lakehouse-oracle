---
title: "ADEMPIERE.CM_CONTAINER_TRL"
order: 427
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.90fe77
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CONTAINER_TRL

<!-- ekos:manual id="source-adempiere.cm_container_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CONTAINER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../source/tables/adempiere.cm_container.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `TITLE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `META_DESCRIPTION` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `META_KEYWORDS` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `STRUCTUREXML` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `CONTAINERXML` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `CM_CONTAINER_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_CMCONTAINERTRL |
| → references | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERTRL |

```mermaid
erDiagram
  ADEMPIERE_CM_CONTAINER_TRL {
    NUMBER CM_CONTAINER_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    VARCHAR2 TITLE
    VARCHAR2 META_DESCRIPTION
    VARCHAR2 META_KEYWORDS
    VARCHAR2 STRUCTUREXML
    VARCHAR2 CONTAINERXML
    VARCHAR2 CM_CONTAINER_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CONTAINERLINK_ID FK
  }
  ADEMPIERE_CM_CONTAINER_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_CM_CONTAINER_TRL }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CONTAINER_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CONTAINER_TRL](../../target/silver/tables/adempiere__cm_container_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CONTAINER_ID` | `ADEMPIERE__CM_CONTAINER_TRL.CM_CONTAINER_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__CM_CONTAINER_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CONTAINER_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CONTAINER_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CONTAINER_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CONTAINER_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CONTAINER_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CONTAINER_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CONTAINER_TRL.UPDATEDBY` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__CM_CONTAINER_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__CM_CONTAINER_TRL.NAME` |  |  |
| `TITLE` | `ADEMPIERE__CM_CONTAINER_TRL.TITLE` |  |  |
| `META_DESCRIPTION` | `ADEMPIERE__CM_CONTAINER_TRL.META_DESCRIPTION` |  |  |
| `META_KEYWORDS` | `ADEMPIERE__CM_CONTAINER_TRL.META_KEYWORDS` |  |  |
| `STRUCTUREXML` | `ADEMPIERE__CM_CONTAINER_TRL.STRUCTUREXML` |  |  |
| `CONTAINERXML` | `ADEMPIERE__CM_CONTAINER_TRL.CONTAINERXML` |  |  |
| `CM_CONTAINER_TRL_UU` | `ADEMPIERE__CM_CONTAINER_TRL.CM_CONTAINER_TRL_UU` |  |  |
