---
title: "ADEMPIERE.AD_PRINTPAPER"
order: 214
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.544059
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTPAPER

<!-- ekos:manual id="source-adempiere.ad_printpaper" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTPAPER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ISLANDSCAPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `CODE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `MARGINTOP` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `MARGINLEFT` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `MARGINRIGHT` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `MARGINBOTTOM` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `SIZEX` | `NUMBER` | null | yes |  |  |  |  |  |
| 20 | `SIZEY` | `NUMBER` | null | yes |  |  |  |  |  |
| 21 | `DIMENSIONUNITS` | `CHAR(1)` | null |  |  |  |  |  |  |
| 22 | `AD_PRINTPAPER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_PRINTPAPER_ID → AD_PRINTPAPER_ID | ADPRINTPAPER_ADLANGUAGE |
| ← referenced by | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTPAPER_ID → AD_PRINTPAPER_ID | ADPRINTPAPER_ADPRINTFORMAT |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTPAPER {
    NUMBER AD_PRINTPAPER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISDEFAULT
    CHAR ISLANDSCAPE
    VARCHAR2 CODE
    NUMBER MARGINTOP
    NUMBER MARGINLEFT
    NUMBER MARGINRIGHT
    NUMBER MARGINBOTTOM
    CHAR PROCESSING
    NUMBER SIZEX
    NUMBER SIZEY
    CHAR DIMENSIONUNITS
    VARCHAR2 AD_PRINTPAPER_UU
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
  ADEMPIERE_AD_LANGUAGE }o--o| ADEMPIERE_AD_PRINTPAPER : "AD_PRINTPAPER_ID"
  ADEMPIERE_AD_PRINTFORMAT }o--|| ADEMPIERE_AD_PRINTPAPER : "AD_PRINTPAPER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTPAPER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTPAPER](../../target/silver/tables/adempiere__ad_printpaper.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTPAPER_ID` | `ADEMPIERE__AD_PRINTPAPER.AD_PRINTPAPER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTPAPER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTPAPER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTPAPER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTPAPER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTPAPER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTPAPER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTPAPER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTPAPER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PRINTPAPER.DESCRIPTION` |  |  |
| `ISDEFAULT` | `ADEMPIERE__AD_PRINTPAPER.ISDEFAULT` |  |  |
| `ISLANDSCAPE` | `ADEMPIERE__AD_PRINTPAPER.ISLANDSCAPE` |  |  |
| `CODE` | `ADEMPIERE__AD_PRINTPAPER.CODE` |  |  |
| `MARGINTOP` | `ADEMPIERE__AD_PRINTPAPER.MARGINTOP` |  |  |
| `MARGINLEFT` | `ADEMPIERE__AD_PRINTPAPER.MARGINLEFT` |  |  |
| `MARGINRIGHT` | `ADEMPIERE__AD_PRINTPAPER.MARGINRIGHT` |  |  |
| `MARGINBOTTOM` | `ADEMPIERE__AD_PRINTPAPER.MARGINBOTTOM` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_PRINTPAPER.PROCESSING` |  |  |
| `SIZEX` | `ADEMPIERE__AD_PRINTPAPER.SIZEX` |  |  |
| `SIZEY` | `ADEMPIERE__AD_PRINTPAPER.SIZEY` |  |  |
| `DIMENSIONUNITS` | `ADEMPIERE__AD_PRINTPAPER.DIMENSIONUNITS` |  |  |
| `AD_PRINTPAPER_UU` | `ADEMPIERE__AD_PRINTPAPER.AD_PRINTPAPER_UU` |  |  |
