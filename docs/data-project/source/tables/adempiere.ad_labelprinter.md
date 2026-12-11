---
title: "ADEMPIERE.AD_LABELPRINTER"
order: 168
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.55b87b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LABELPRINTER

<!-- ekos:manual id="source-adempiere.ad_labelprinter" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LABELPRINTER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_LABELPRINTER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_LABELPRINTERFUNCTION](../../source/tables/adempiere.ad_labelprinterfunction.md) | AD_LABELPRINTER_ID → AD_LABELPRINTER_ID | ADLABELPRINTER_FUNCTION |
| ← referenced by | [ADEMPIERE.AD_PRINTLABEL](../../source/tables/adempiere.ad_printlabel.md) | AD_LABELPRINTER_ID → AD_LABELPRINTER_ID | ADLABELPRINTER_PRINTLABEL |

```mermaid
erDiagram
  ADEMPIERE_AD_LABELPRINTER {
    NUMBER AD_LABELPRINTER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 AD_LABELPRINTER_UU
  }
  ADEMPIERE_AD_LABELPRINTERFUNCTION {
    NUMBER AD_LABELPRINTERFUNCTION_ID PK
    NUMBER AD_LABELPRINTER_ID FK
  }
  ADEMPIERE_AD_PRINTLABEL {
    NUMBER AD_PRINTLABEL_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_LABELPRINTER_ID FK
  }
  ADEMPIERE_AD_LABELPRINTERFUNCTION }o--|| ADEMPIERE_AD_LABELPRINTER : "AD_LABELPRINTER_ID"
  ADEMPIERE_AD_PRINTLABEL }o--|| ADEMPIERE_AD_LABELPRINTER : "AD_LABELPRINTER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LABELPRINTER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LABELPRINTER](../../target/silver/tables/adempiere__ad_labelprinter.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LABELPRINTER_ID` | `ADEMPIERE__AD_LABELPRINTER.AD_LABELPRINTER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LABELPRINTER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LABELPRINTER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LABELPRINTER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_LABELPRINTER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LABELPRINTER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LABELPRINTER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LABELPRINTER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_LABELPRINTER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LABELPRINTER.DESCRIPTION` |  |  |
| `AD_LABELPRINTER_UU` | `ADEMPIERE__AD_LABELPRINTER.AD_LABELPRINTER_UU` |  |  |
