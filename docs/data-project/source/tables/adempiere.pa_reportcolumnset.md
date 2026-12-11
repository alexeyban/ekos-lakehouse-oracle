---
title: "ADEMPIERE.PA_REPORTCOLUMNSET"
order: 848
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.570cd8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_REPORTCOLUMNSET

<!-- ekos:manual id="source-adempiere.pa_reportcolumnset" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_REPORTCOLUMNSET_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `PA_REPORTCOLUMNSET_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.PA_REPORT](../../source/tables/adempiere.pa_report.md) | PA_REPORTCOLUMNSET_ID → PA_REPORTCOLUMNSET_ID | PAREPORT_COLUMNSET |
| ← referenced by | [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md) | PA_REPORTCOLUMNSET_ID → PA_REPORTCOLUMNSET_ID | PAREPORTCOLUMNSET_COLUMN |

```mermaid
erDiagram
  ADEMPIERE_PA_REPORTCOLUMNSET {
    NUMBER PA_REPORTCOLUMNSET_ID PK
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
    VARCHAR2 PA_REPORTCOLUMNSET_UU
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
  ADEMPIERE_PA_REPORTCOLUMN {
    NUMBER PA_REPORTCOLUMN_ID PK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_PA_REPORTCOLUMNSET : "PA_REPORTCOLUMNSET_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--|| ADEMPIERE_PA_REPORTCOLUMNSET : "PA_REPORTCOLUMNSET_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_1_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_2_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_REPORTCOLUMNSET` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_REPORTCOLUMNSET](../../target/silver/tables/adempiere__pa_reportcolumnset.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_REPORTCOLUMNSET_ID` | `ADEMPIERE__PA_REPORTCOLUMNSET.PA_REPORTCOLUMNSET_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_REPORTCOLUMNSET.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_REPORTCOLUMNSET.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_REPORTCOLUMNSET.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_REPORTCOLUMNSET.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_REPORTCOLUMNSET.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_REPORTCOLUMNSET.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_REPORTCOLUMNSET.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_REPORTCOLUMNSET.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_REPORTCOLUMNSET.DESCRIPTION` |  |  |
| `PROCESSING` | `ADEMPIERE__PA_REPORTCOLUMNSET.PROCESSING` |  |  |
| `PA_REPORTCOLUMNSET_UU` | `ADEMPIERE__PA_REPORTCOLUMNSET.PA_REPORTCOLUMNSET_UU` |  |  |
