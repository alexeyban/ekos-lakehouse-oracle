---
title: "ADEMPIERE.PA_RATIO"
order: 844
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b8c015
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_RATIO

<!-- ekos:manual id="source-adempiere.pa_ratio" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_RATIO_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 13 | `PA_RATIO_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_PARATIO |
| ← referenced by | [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md) | PA_RATIO_ID → PA_RATIO_ID | PARATIO_PAMEASURE |
| ← referenced by | [ADEMPIERE.PA_RATIOELEMENT](../../source/tables/adempiere.pa_ratioelement.md) | PA_RATIOUSED_ID → PA_RATIO_ID | PARATIOUSED_PARATIOELEMENT |
| ← referenced by | [ADEMPIERE.PA_RATIOELEMENT](../../source/tables/adempiere.pa_ratioelement.md) | PA_RATIO_ID → PA_RATIO_ID | PARATIO_PARATIOELEMENT |

```mermaid
erDiagram
  ADEMPIERE_PA_RATIO {
    NUMBER PA_RATIO_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER C_ACCTSCHEMA_ID FK
    VARCHAR2 PA_RATIO_UU
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_PA_MEASURE {
    NUMBER PA_MEASURE_ID PK
    NUMBER PA_MEASURECALC_ID FK
    NUMBER PA_BENCHMARK_ID FK
    NUMBER PA_RATIO_ID FK
    NUMBER PA_HIERARCHY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_PROJECTTYPE_ID FK
  }
  ADEMPIERE_PA_RATIOELEMENT {
    NUMBER PA_RATIOELEMENT_ID PK
    NUMBER PA_RATIO_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER PA_RATIOUSED_ID FK
    NUMBER PA_MEASURECALC_ID FK
  }
  ADEMPIERE_PA_RATIO }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_RATIO : "PA_RATIO_ID"
  ADEMPIERE_PA_RATIOELEMENT }o--o| ADEMPIERE_PA_RATIO : "PA_RATIOUSED_ID"
  ADEMPIERE_PA_RATIOELEMENT }o--|| ADEMPIERE_PA_RATIO : "PA_RATIO_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_RATIO` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_RATIO](../../target/silver/tables/adempiere__pa_ratio.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_RATIO_ID` | `ADEMPIERE__PA_RATIO.PA_RATIO_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_RATIO.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_RATIO.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_RATIO.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_RATIO.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_RATIO.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_RATIO.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_RATIO.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_RATIO.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_RATIO.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__PA_RATIO.HELP` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__PA_RATIO.C_ACCTSCHEMA_ID` |  |  |
| `PA_RATIO_UU` | `ADEMPIERE__PA_RATIO.PA_RATIO_UU` |  |  |
