---
title: "ADEMPIERE.AD_PRINTGRAPH"
order: 209
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3ec563
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTGRAPH

<!-- ekos:manual id="source-adempiere.ad_printgraph" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTGRAPH_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `GRAPHTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `DESCRIPTION_PRINTFORMATITEM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../source/tables/adempiere.ad_printformatitem.md) |  |  |  |
| 13 | `DATA_PRINTFORMATITEM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../source/tables/adempiere.ad_printformatitem.md) |  |  |  |
| 14 | `DATA1_PRINTFORMATITEM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../source/tables/adempiere.ad_printformatitem.md) |  |  |  |
| 15 | `DATA2_PRINTFORMATITEM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../source/tables/adempiere.ad_printformatitem.md) |  |  |  |
| 16 | `DATA3_PRINTFORMATITEM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../source/tables/adempiere.ad_printformatitem.md) |  |  |  |
| 17 | `DATA4_PRINTFORMATITEM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../source/tables/adempiere.ad_printformatitem.md) |  |  |  |
| 18 | `AD_PRINTFORMAT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 19 | `AD_PRINTGRAPH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | DATA_PRINTFORMATITEM_ID → AD_PRINTFORMATITEM_ID | ADPRINTFORMATITEM_GRAPHDATA |
| → references | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | DATA1_PRINTFORMATITEM_ID → AD_PRINTFORMATITEM_ID | ADPRINTFORMATITEM_GRAPHDATA1 |
| → references | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | DATA2_PRINTFORMATITEM_ID → AD_PRINTFORMATITEM_ID | ADPRINTFORMATITEM_GRAPHDATA2 |
| → references | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | DATA3_PRINTFORMATITEM_ID → AD_PRINTFORMATITEM_ID | ADPRINTFORMATITEM_GRAPHDATA3 |
| → references | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | DATA4_PRINTFORMATITEM_ID → AD_PRINTFORMATITEM_ID | ADPRINTFORMATITEM_GRAPHDATA4 |
| → references | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | DESCRIPTION_PRINTFORMATITEM_ID → AD_PRINTFORMATITEM_ID | ADPRINTFORMATITEM_GRAPHDESCR |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_ADPRINTGRAPH |
| ← referenced by | [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md) | AD_PRINTGRAPH_ID → AD_PRINTGRAPH_ID | ADPRINTGRAPH_PRINTFORMATITEM |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTGRAPH {
    NUMBER AD_PRINTGRAPH_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR GRAPHTYPE
    NUMBER DESCRIPTION_PRINTFORMATITEM_ID FK
    NUMBER DATA_PRINTFORMATITEM_ID FK
    NUMBER DATA1_PRINTFORMATITEM_ID FK
    NUMBER DATA2_PRINTFORMATITEM_ID FK
    NUMBER DATA3_PRINTFORMATITEM_ID FK
    NUMBER DATA4_PRINTFORMATITEM_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    VARCHAR2 AD_PRINTGRAPH_UU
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
  ADEMPIERE_AD_PRINTGRAPH }o--|| ADEMPIERE_AD_PRINTFORMATITEM : "DATA_PRINTFORMATITEM_ID"
  ADEMPIERE_AD_PRINTGRAPH }o--o| ADEMPIERE_AD_PRINTFORMATITEM : "DATA1_PRINTFORMATITEM_ID"
  ADEMPIERE_AD_PRINTGRAPH }o--o| ADEMPIERE_AD_PRINTFORMATITEM : "DATA2_PRINTFORMATITEM_ID"
  ADEMPIERE_AD_PRINTGRAPH }o--o| ADEMPIERE_AD_PRINTFORMATITEM : "DATA3_PRINTFORMATITEM_ID"
  ADEMPIERE_AD_PRINTGRAPH }o--o| ADEMPIERE_AD_PRINTFORMATITEM : "DATA4_PRINTFORMATITEM_ID"
  ADEMPIERE_AD_PRINTGRAPH }o--|| ADEMPIERE_AD_PRINTFORMATITEM : "DESCRIPTION_PRINTFORMATITEM_ID"
  ADEMPIERE_AD_PRINTGRAPH }o--|| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORMATITEM }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMATCHILD_ID"
  ADEMPIERE_AD_PRINTFORMATITEM }o--|| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORMATITEM }o--o| ADEMPIERE_AD_PRINTGRAPH : "AD_PRINTGRAPH_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTGRAPH` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTGRAPH](../../target/silver/tables/adempiere__ad_printgraph.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTGRAPH_ID` | `ADEMPIERE__AD_PRINTGRAPH.AD_PRINTGRAPH_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTGRAPH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTGRAPH.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTGRAPH.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTGRAPH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTGRAPH.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTGRAPH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTGRAPH.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTGRAPH.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PRINTGRAPH.DESCRIPTION` |  |  |
| `GRAPHTYPE` | `ADEMPIERE__AD_PRINTGRAPH.GRAPHTYPE` |  |  |
| `DESCRIPTION_PRINTFORMATITEM_ID` | `ADEMPIERE__AD_PRINTGRAPH.DESCRIPTION_PRINTFORMATITEM_ID` |  |  |
| `DATA_PRINTFORMATITEM_ID` | `ADEMPIERE__AD_PRINTGRAPH.DATA_PRINTFORMATITEM_ID` |  |  |
| `DATA1_PRINTFORMATITEM_ID` | `ADEMPIERE__AD_PRINTGRAPH.DATA1_PRINTFORMATITEM_ID` |  |  |
| `DATA2_PRINTFORMATITEM_ID` | `ADEMPIERE__AD_PRINTGRAPH.DATA2_PRINTFORMATITEM_ID` |  |  |
| `DATA3_PRINTFORMATITEM_ID` | `ADEMPIERE__AD_PRINTGRAPH.DATA3_PRINTFORMATITEM_ID` |  |  |
| `DATA4_PRINTFORMATITEM_ID` | `ADEMPIERE__AD_PRINTGRAPH.DATA4_PRINTFORMATITEM_ID` |  |  |
| `AD_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTGRAPH.AD_PRINTFORMAT_ID` |  |  |
| `AD_PRINTGRAPH_UU` | `ADEMPIERE__AD_PRINTGRAPH.AD_PRINTGRAPH_UU` |  |  |
