---
title: "ADEMPIERE.C_DOCTYPECOUNTER"
order: 521
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.03dd27
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_DOCTYPECOUNTER

<!-- ekos:manual id="source-adempiere.c_doctypecounter" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_DOCTYPECOUNTER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 12 | `COUNTER_C_DOCTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 13 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `DOCACTION` | `CHAR(2)` | null |  |  |  |  |  |  |
| 16 | `ISCREATECOUNTER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `C_DOCTYPECOUNTER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | COUNTER_C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPECOUNT_CDOCTYPECOUNT |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_CDOCTYPECOUNTER |

```mermaid
erDiagram
  ADEMPIERE_C_DOCTYPECOUNTER {
    NUMBER C_DOCTYPECOUNTER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_DOCTYPE_ID FK
    NUMBER COUNTER_C_DOCTYPE_ID FK
    CHAR ISVALID
    CHAR PROCESSING
    CHAR DOCACTION
    CHAR ISCREATECOUNTER
    VARCHAR2 C_DOCTYPECOUNTER_UU
  }
  ADEMPIERE_C_DOCTYPE {
    NUMBER C_DOCTYPE_ID PK
    NUMBER C_DOCTYPEPROFORMA_ID FK
    NUMBER C_DOCTYPESHIPMENT_ID FK
    NUMBER C_DOCTYPEINVOICE_ID FK
    NUMBER DOCNOSEQUENCE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_DOCTYPEDIFFERENCE_ID FK
    NUMBER DEFINITESEQUENCE_ID FK
  }
  ADEMPIERE_C_DOCTYPECOUNTER }o--o| ADEMPIERE_C_DOCTYPE : "COUNTER_C_DOCTYPE_ID"
  ADEMPIERE_C_DOCTYPECOUNTER }o--|| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_DOCTYPECOUNTER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_DOCTYPECOUNTER](../../target/silver/tables/adempiere__c_doctypecounter.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_DOCTYPECOUNTER_ID` | `ADEMPIERE__C_DOCTYPECOUNTER.C_DOCTYPECOUNTER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_DOCTYPECOUNTER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_DOCTYPECOUNTER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_DOCTYPECOUNTER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_DOCTYPECOUNTER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_DOCTYPECOUNTER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_DOCTYPECOUNTER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_DOCTYPECOUNTER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_DOCTYPECOUNTER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_DOCTYPECOUNTER.DESCRIPTION` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__C_DOCTYPECOUNTER.C_DOCTYPE_ID` |  |  |
| `COUNTER_C_DOCTYPE_ID` | `ADEMPIERE__C_DOCTYPECOUNTER.COUNTER_C_DOCTYPE_ID` |  |  |
| `ISVALID` | `ADEMPIERE__C_DOCTYPECOUNTER.ISVALID` |  |  |
| `PROCESSING` | `ADEMPIERE__C_DOCTYPECOUNTER.PROCESSING` |  |  |
| `DOCACTION` | `ADEMPIERE__C_DOCTYPECOUNTER.DOCACTION` |  |  |
| `ISCREATECOUNTER` | `ADEMPIERE__C_DOCTYPECOUNTER.ISCREATECOUNTER` |  |  |
| `C_DOCTYPECOUNTER_UU` | `ADEMPIERE__C_DOCTYPECOUNTER.C_DOCTYPECOUNTER_UU` |  |  |
