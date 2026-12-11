---
title: "ADEMPIERE.AD_LABELPRINTERFUNCTION"
order: 169
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8c2a59
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LABELPRINTERFUNCTION

<!-- ekos:manual id="source-adempiere.ad_labelprinterfunction" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LABELPRINTERFUNCTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_LABELPRINTER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_LABELPRINTER.AD_LABELPRINTER_ID](../../source/tables/adempiere.ad_labelprinter.md) |  |  |  |
| 12 | `FUNCTIONPREFIX` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 13 | `FUNCTIONSUFFIX` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 14 | `ISXYPOSITION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `XYSEPARATOR` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 16 | `AD_LABELPRINTERFUNCTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LABELPRINTER](../../source/tables/adempiere.ad_labelprinter.md) | AD_LABELPRINTER_ID → AD_LABELPRINTER_ID | ADLABELPRINTER_FUNCTION |
| ← referenced by | [ADEMPIERE.AD_PRINTLABELLINE](../../source/tables/adempiere.ad_printlabelline.md) | AD_LABELPRINTERFUNCTION_ID → AD_LABELPRINTERFUNCTION_ID | ADLABELPRINTFUNC_LABELLINE |

```mermaid
erDiagram
  ADEMPIERE_AD_LABELPRINTERFUNCTION {
    NUMBER AD_LABELPRINTERFUNCTION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_LABELPRINTER_ID FK
    VARCHAR2 FUNCTIONPREFIX
    VARCHAR2 FUNCTIONSUFFIX
    CHAR ISXYPOSITION
    VARCHAR2 XYSEPARATOR
    VARCHAR2 AD_LABELPRINTERFUNCTION_UU
  }
  ADEMPIERE_AD_LABELPRINTER {
    NUMBER AD_LABELPRINTER_ID PK
  }
  ADEMPIERE_AD_PRINTLABELLINE {
    NUMBER AD_PRINTLABELLINE_ID PK
    NUMBER AD_PRINTLABEL_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_LABELPRINTERFUNCTION_ID FK
  }
  ADEMPIERE_AD_LABELPRINTERFUNCTION }o--|| ADEMPIERE_AD_LABELPRINTER : "AD_LABELPRINTER_ID"
  ADEMPIERE_AD_PRINTLABELLINE }o--|| ADEMPIERE_AD_LABELPRINTERFUNCTION : "AD_LABELPRINTERFUNCTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LABELPRINTERFUNCTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LABELPRINTERFUNCTION](../../target/silver/tables/adempiere__ad_labelprinterfunction.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LABELPRINTERFUNCTION_ID` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.AD_LABELPRINTERFUNCTION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.DESCRIPTION` |  |  |
| `AD_LABELPRINTER_ID` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.AD_LABELPRINTER_ID` |  |  |
| `FUNCTIONPREFIX` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.FUNCTIONPREFIX` |  |  |
| `FUNCTIONSUFFIX` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.FUNCTIONSUFFIX` |  |  |
| `ISXYPOSITION` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.ISXYPOSITION` |  |  |
| `XYSEPARATOR` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.XYSEPARATOR` |  |  |
| `AD_LABELPRINTERFUNCTION_UU` | `ADEMPIERE__AD_LABELPRINTERFUNCTION.AD_LABELPRINTERFUNCTION_UU` |  |  |
