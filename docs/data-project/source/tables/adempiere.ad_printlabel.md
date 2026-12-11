---
title: "ADEMPIERE.AD_PRINTLABEL"
order: 211
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d6cef9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTLABEL

<!-- ekos:manual id="source-adempiere.ad_printlabel" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTLABEL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 12 | `PRINTERNAME` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISLANDSCAPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `LABELHEIGHT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `LABELWIDTH` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `AD_LABELPRINTER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_LABELPRINTER.AD_LABELPRINTER_ID](../../source/tables/adempiere.ad_labelprinter.md) |  |  |  |
| 17 | `AD_PRINTLABEL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LABELPRINTER](../../source/tables/adempiere.ad_labelprinter.md) | AD_LABELPRINTER_ID → AD_LABELPRINTER_ID | ADLABELPRINTER_PRINTLABEL |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADPRINTLABEL |
| ← referenced by | [ADEMPIERE.AD_PRINTLABELLINE](../../source/tables/adempiere.ad_printlabelline.md) | AD_PRINTLABEL_ID → AD_PRINTLABEL_ID | ADPRINTLABEL_ADPRINTLABELLINE |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTLABEL {
    NUMBER AD_PRINTLABEL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_TABLE_ID FK
    VARCHAR2 PRINTERNAME
    CHAR ISLANDSCAPE
    NUMBER LABELHEIGHT
    NUMBER LABELWIDTH
    NUMBER AD_LABELPRINTER_ID FK
    VARCHAR2 AD_PRINTLABEL_UU
  }
  ADEMPIERE_AD_LABELPRINTER {
    NUMBER AD_LABELPRINTER_ID PK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_PRINTLABELLINE {
    NUMBER AD_PRINTLABELLINE_ID PK
    NUMBER AD_PRINTLABEL_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_LABELPRINTERFUNCTION_ID FK
  }
  ADEMPIERE_AD_PRINTLABEL }o--|| ADEMPIERE_AD_LABELPRINTER : "AD_LABELPRINTER_ID"
  ADEMPIERE_AD_PRINTLABEL }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_PRINTLABELLINE }o--|| ADEMPIERE_AD_PRINTLABEL : "AD_PRINTLABEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTLABEL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTLABEL](../../target/silver/tables/adempiere__ad_printlabel.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTLABEL_ID` | `ADEMPIERE__AD_PRINTLABEL.AD_PRINTLABEL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTLABEL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTLABEL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTLABEL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTLABEL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTLABEL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTLABEL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTLABEL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTLABEL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PRINTLABEL.DESCRIPTION` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_PRINTLABEL.AD_TABLE_ID` |  |  |
| `PRINTERNAME` | `ADEMPIERE__AD_PRINTLABEL.PRINTERNAME` |  |  |
| `ISLANDSCAPE` | `ADEMPIERE__AD_PRINTLABEL.ISLANDSCAPE` |  |  |
| `LABELHEIGHT` | `ADEMPIERE__AD_PRINTLABEL.LABELHEIGHT` |  |  |
| `LABELWIDTH` | `ADEMPIERE__AD_PRINTLABEL.LABELWIDTH` |  |  |
| `AD_LABELPRINTER_ID` | `ADEMPIERE__AD_PRINTLABEL.AD_LABELPRINTER_ID` |  |  |
| `AD_PRINTLABEL_UU` | `ADEMPIERE__AD_PRINTLABEL.AD_PRINTLABEL_UU` |  |  |
