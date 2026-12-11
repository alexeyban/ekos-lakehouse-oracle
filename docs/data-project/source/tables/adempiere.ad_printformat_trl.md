---
title: "ADEMPIERE.AD_PRINTFORMAT_TRL"
order: 208
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5efd3d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTFORMAT_TRL

<!-- ekos:manual id="source-adempiere.ad_printformat_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTFORMAT_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_PRINTFORMAT_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `FILENAMEPATTERN` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADPRINTFORMTRL |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_TRL |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTFORMAT_TRL {
    NUMBER AD_PRINTFORMAT_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISTRANSLATED
    VARCHAR2 AD_PRINTFORMAT_TRL_UU
    VARCHAR2 FILENAMEPATTERN
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_PRINTFORMAT {
    NUMBER AD_PRINTFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PRINTPAPER_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTTABLEFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PRINTHEADERFOOTER_ID FK
  }
  ADEMPIERE_AD_PRINTFORMAT_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_PRINTFORMAT_TRL }o--|| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTFORMAT_TRL` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 92 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTFORMAT_TRL](../../target/silver/tables/adempiere__ad_printformat_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORMAT_TRL.AD_PRINTFORMAT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_PRINTFORMAT_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTFORMAT_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTFORMAT_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTFORMAT_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTFORMAT_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTFORMAT_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTFORMAT_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTFORMAT_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTFORMAT_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PRINTFORMAT_TRL.DESCRIPTION` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_PRINTFORMAT_TRL.ISTRANSLATED` |  |  |
| `AD_PRINTFORMAT_TRL_UU` | `ADEMPIERE__AD_PRINTFORMAT_TRL.AD_PRINTFORMAT_TRL_UU` |  |  |
| `FILENAMEPATTERN` | `ADEMPIERE__AD_PRINTFORMAT_TRL.FILENAMEPATTERN` |  |  |
