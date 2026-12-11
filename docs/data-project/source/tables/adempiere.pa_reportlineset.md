---
title: "ADEMPIERE.PA_REPORTLINESET"
order: 852
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.00e06f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_REPORTLINESET

<!-- ekos:manual id="source-adempiere.pa_reportlineset" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_REPORTLINESET_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `PA_REPORTLINESET_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.PA_REPORT](../../source/tables/adempiere.pa_report.md) | PA_REPORTLINESET_ID → PA_REPORTLINESET_ID | PAREPORT_LINESET |
| ← referenced by | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | PA_REPORTLINESET_ID → PA_REPORTLINESET_ID | PAREPORTLINESET_LINE |

```mermaid
erDiagram
  ADEMPIERE_PA_REPORTLINESET {
    NUMBER PA_REPORTLINESET_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR PROCESSING
    VARCHAR2 PA_REPORTLINESET_UU
  }
  ADEMPIERE_PA_REPORT {
    NUMBER PA_REPORT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER PA_REPORTCUBE_ID FK
  }
  ADEMPIERE_PA_REPORTLINE {
    NUMBER PA_REPORTLINE_ID PK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PARENT_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER GL_BUDGET_ID FK
  }
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_PA_REPORTLINESET : "PA_REPORTLINESET_ID"
  ADEMPIERE_PA_REPORTLINE }o--|| ADEMPIERE_PA_REPORTLINESET : "PA_REPORTLINESET_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_1_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_2_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_REPORTLINESET` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_REPORTLINESET](../../target/silver/tables/adempiere__pa_reportlineset.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_REPORTLINESET_ID` | `ADEMPIERE__PA_REPORTLINESET.PA_REPORTLINESET_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_REPORTLINESET.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_REPORTLINESET.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_REPORTLINESET.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_REPORTLINESET.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_REPORTLINESET.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_REPORTLINESET.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_REPORTLINESET.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_REPORTLINESET.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_REPORTLINESET.DESCRIPTION` |  |  |
| `PROCESSING` | `ADEMPIERE__PA_REPORTLINESET.PROCESSING` |  |  |
| `PA_REPORTLINESET_UU` | `ADEMPIERE__PA_REPORTLINESET.PA_REPORTLINESET_UU` |  |  |
