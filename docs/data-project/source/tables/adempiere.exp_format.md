---
title: "ADEMPIERE.EXP_FORMAT"
order: 645
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7ef2ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.EXP_FORMAT

<!-- ekos:manual id="source-adempiere.exp_format" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `EXP_FORMAT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 14 | `WHERECLAUSE` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `TESTIMPORTMODEL` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `VERSION` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `TESTEXPORTMODEL` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `EXP_FORMAT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_EXPFORMAT |
| ← referenced by | [ADEMPIERE.EXP_FORMATLINE](../../source/tables/adempiere.exp_formatline.md) | EXP_EMBEDDEDFORMAT_ID → EXP_FORMAT_ID | EXPEMBEDDEDFORMAT_EXPFORMATLIN |
| ← referenced by | [ADEMPIERE.EXP_FORMATLINE](../../source/tables/adempiere.exp_formatline.md) | EXP_FORMAT_ID → EXP_FORMAT_ID | EXPFORMAT_EXPFORMATLINE |

```mermaid
erDiagram
  ADEMPIERE_EXP_FORMAT {
    NUMBER EXP_FORMAT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER AD_TABLE_ID FK
    VARCHAR2 WHERECLAUSE
    CHAR TESTIMPORTMODEL
    VARCHAR2 VERSION
    CHAR PROCESSING
    CHAR TESTEXPORTMODEL
    VARCHAR2 EXP_FORMAT_UU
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
  ADEMPIERE_EXP_FORMATLINE {
    NUMBER EXP_FORMATLINE_ID PK
    NUMBER EXP_FORMAT_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER EXP_EMBEDDEDFORMAT_ID FK
  }
  ADEMPIERE_EXP_FORMAT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_EXP_FORMATLINE }o--o| ADEMPIERE_EXP_FORMAT : "EXP_EMBEDDEDFORMAT_ID"
  ADEMPIERE_EXP_FORMATLINE }o--o| ADEMPIERE_EXP_FORMAT : "EXP_FORMAT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.EXP_FORMAT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__EXP_FORMAT](../../target/silver/tables/adempiere__exp_format.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `EXP_FORMAT_ID` | `ADEMPIERE__EXP_FORMAT.EXP_FORMAT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__EXP_FORMAT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__EXP_FORMAT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__EXP_FORMAT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__EXP_FORMAT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__EXP_FORMAT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__EXP_FORMAT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__EXP_FORMAT.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__EXP_FORMAT.VALUE` |  |  |
| `NAME` | `ADEMPIERE__EXP_FORMAT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__EXP_FORMAT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__EXP_FORMAT.HELP` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__EXP_FORMAT.AD_TABLE_ID` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__EXP_FORMAT.WHERECLAUSE` |  |  |
| `TESTIMPORTMODEL` | `ADEMPIERE__EXP_FORMAT.TESTIMPORTMODEL` |  |  |
| `VERSION` | `ADEMPIERE__EXP_FORMAT.VERSION` |  |  |
| `PROCESSING` | `ADEMPIERE__EXP_FORMAT.PROCESSING` |  |  |
| `TESTEXPORTMODEL` | `ADEMPIERE__EXP_FORMAT.TESTEXPORTMODEL` |  |  |
| `EXP_FORMAT_UU` | `ADEMPIERE__EXP_FORMAT.EXP_FORMAT_UU` |  |  |
