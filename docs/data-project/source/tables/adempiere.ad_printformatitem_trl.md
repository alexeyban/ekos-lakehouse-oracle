---
title: "ADEMPIERE.AD_PRINTFORMATITEM_TRL"
order: 207
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2cf644
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTFORMATITEM_TRL

<!-- ekos:manual id="source-adempiere.ad_printformatitem_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTFORMATITEM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../source/tables/adempiere.ad_printformatitem.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PRINTNAME` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PRINTNAMESUFFIX` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `AD_PRINTFORMATITEM_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADPRINTFORMITEMTRL |
| → references | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | AD_PRINTFORMATITEM_ID → AD_PRINTFORMATITEM_ID | ADPRINTFORMATITEM_TRL |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTFORMATITEM_TRL {
    NUMBER AD_PRINTFORMATITEM_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PRINTNAME
    CHAR ISTRANSLATED
    VARCHAR2 PRINTNAMESUFFIX
    VARCHAR2 AD_PRINTFORMATITEM_TRL_UU
    VARCHAR2 NAME
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_PRINTFORMATITEM {
    NUMBER AD_PRINTFORMATITEM_ID PK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_PRINTFORMATCHILD_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_PRINTGRAPH_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
  }
  ADEMPIERE_AD_PRINTFORMATITEM_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_PRINTFORMATITEM_TRL }o--|| ADEMPIERE_AD_PRINTFORMATITEM : "AD_PRINTFORMATITEM_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTFORMATITEM_TRL` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 2737 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTFORMATITEM_TRL](../../target/silver/tables/adempiere__ad_printformatitem_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTFORMATITEM_ID` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.AD_PRINTFORMATITEM_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.UPDATEDBY` |  |  |
| `PRINTNAME` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.PRINTNAME` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.ISTRANSLATED` |  |  |
| `PRINTNAMESUFFIX` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.PRINTNAMESUFFIX` |  |  |
| `AD_PRINTFORMATITEM_TRL_UU` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.AD_PRINTFORMATITEM_TRL_UU` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTFORMATITEM_TRL.NAME` |  |  |
