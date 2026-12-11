---
title: "ADEMPIERE.AD_PRINTHEADERFOOTER"
order: 210
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9fd422
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTHEADERFOOTER

<!-- ekos:manual id="source-adempiere.ad_printheaderfooter" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_PRINTHEADERFOOTER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_PRINTHEADERFOOTER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `SOURCECLASSNAME` | `VARCHAR2(255 CHAR)` | NOT NULL | yes |  |  |  | nationalid |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTHEADERFOOTER_ID → AD_PRINTHEADERFOOTER_ID | ADPRINTHEADERFOOTER_ADPRINTFOR |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTHEADERFOOTER {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_PRINTHEADERFOOTER_ID PK
    VARCHAR2 AD_PRINTHEADERFOOTER_UU
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 SOURCECLASSNAME
    DATE UPDATED
    NUMBER UPDATEDBY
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
  ADEMPIERE_AD_PRINTFORMAT }o--o| ADEMPIERE_AD_PRINTHEADERFOOTER : "AD_PRINTHEADERFOOTER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTHEADERFOOTER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTHEADERFOOTER](../../target/silver/tables/adempiere__ad_printheaderfooter.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTHEADERFOOTER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTHEADERFOOTER.AD_ORG_ID` |  |  |
| `AD_PRINTHEADERFOOTER_ID` | `ADEMPIERE__AD_PRINTHEADERFOOTER.AD_PRINTHEADERFOOTER_ID` |  |  |
| `AD_PRINTHEADERFOOTER_UU` | `ADEMPIERE__AD_PRINTHEADERFOOTER.AD_PRINTHEADERFOOTER_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTHEADERFOOTER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTHEADERFOOTER.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTHEADERFOOTER.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTHEADERFOOTER.NAME` |  |  |
| `SOURCECLASSNAME` | `ADEMPIERE__AD_PRINTHEADERFOOTER.SOURCECLASSNAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTHEADERFOOTER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTHEADERFOOTER.UPDATEDBY` |  |  |
