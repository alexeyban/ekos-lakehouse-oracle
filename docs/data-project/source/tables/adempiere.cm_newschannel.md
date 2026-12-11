---
title: "ADEMPIERE.CM_NEWSCHANNEL"
order: 437
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6a887a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_NEWSCHANNEL

<!-- ekos:manual id="source-adempiere.cm_newschannel" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_NEWSCHANNEL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | null | yes |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 13 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 14 | `LINK` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `CM_NEWSCHANNEL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_CMNEWSCHANNEL |
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMNEWSCHANNEL |
| ← referenced by | [ADEMPIERE.CM_ACCESSNEWSCHANNEL](../../source/tables/adempiere.cm_accessnewschannel.md) | CM_NEWSCHANNEL_ID → CM_NEWSCHANNEL_ID | CNMEWSCHANNEL_CMACCESSNEWSC |
| ← referenced by | [ADEMPIERE.CM_NEWSITEM](../../source/tables/adempiere.cm_newsitem.md) | CM_NEWSCHANNEL_ID → CM_NEWSCHANNEL_ID | CMNEWSCHANNEL_CMNEWSITEM |

```mermaid
erDiagram
  ADEMPIERE_CM_NEWSCHANNEL {
    NUMBER CM_NEWSCHANNEL_ID PK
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
    VARCHAR2 AD_LANGUAGE FK
    NUMBER CM_WEBPROJECT_ID FK
    VARCHAR2 LINK
    VARCHAR2 CM_NEWSCHANNEL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_CM_ACCESSNEWSCHANNEL {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_NEWSCHANNEL_ID PK,FK
  }
  ADEMPIERE_CM_NEWSITEM {
    NUMBER CM_NEWSITEM_ID PK
    NUMBER CM_NEWSCHANNEL_ID FK
  }
  ADEMPIERE_CM_NEWSCHANNEL }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_CM_NEWSCHANNEL }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_ACCESSNEWSCHANNEL }o--|| ADEMPIERE_CM_NEWSCHANNEL : "CM_NEWSCHANNEL_ID"
  ADEMPIERE_CM_NEWSITEM }o--|| ADEMPIERE_CM_NEWSCHANNEL : "CM_NEWSCHANNEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_NEWSCHANNEL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_NEWSCHANNEL](../../target/silver/tables/adempiere__cm_newschannel.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_NEWSCHANNEL_ID` | `ADEMPIERE__CM_NEWSCHANNEL.CM_NEWSCHANNEL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_NEWSCHANNEL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_NEWSCHANNEL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_NEWSCHANNEL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_NEWSCHANNEL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_NEWSCHANNEL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_NEWSCHANNEL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_NEWSCHANNEL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_NEWSCHANNEL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_NEWSCHANNEL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_NEWSCHANNEL.HELP` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__CM_NEWSCHANNEL.AD_LANGUAGE` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_NEWSCHANNEL.CM_WEBPROJECT_ID` |  |  |
| `LINK` | `ADEMPIERE__CM_NEWSCHANNEL.LINK` |  |  |
| `CM_NEWSCHANNEL_UU` | `ADEMPIERE__CM_NEWSCHANNEL.CM_NEWSCHANNEL_UU` |  |  |
