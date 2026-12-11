---
title: "ADEMPIERE.PA_BENCHMARK"
order: 829
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.093336
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_BENCHMARK

<!-- ekos:manual id="source-adempiere.pa_benchmark" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_BENCHMARK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `ACCUMULATIONTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PA_BENCHMARK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.PA_BENCHMARKDATA](../../source/tables/adempiere.pa_benchmarkdata.md) | PA_BENCHMARK_ID → PA_BENCHMARK_ID | PABENCHMARK_PABENCHMARKDATA |
| ← referenced by | [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md) | PA_BENCHMARK_ID → PA_BENCHMARK_ID | PABENCHMARK_PAMEASURE |

```mermaid
erDiagram
  ADEMPIERE_PA_BENCHMARK {
    NUMBER PA_BENCHMARK_ID PK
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
    CHAR ACCUMULATIONTYPE
    VARCHAR2 PA_BENCHMARK_UU
  }
  ADEMPIERE_PA_BENCHMARKDATA {
    NUMBER PA_BENCHMARKDATA_ID PK
    NUMBER PA_BENCHMARK_ID FK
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
  ADEMPIERE_PA_BENCHMARKDATA }o--|| ADEMPIERE_PA_BENCHMARK : "PA_BENCHMARK_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_BENCHMARK : "PA_BENCHMARK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_BENCHMARK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_BENCHMARK](../../target/silver/tables/adempiere__pa_benchmark.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_BENCHMARK_ID` | `ADEMPIERE__PA_BENCHMARK.PA_BENCHMARK_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_BENCHMARK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_BENCHMARK.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_BENCHMARK.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_BENCHMARK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_BENCHMARK.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_BENCHMARK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_BENCHMARK.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_BENCHMARK.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_BENCHMARK.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__PA_BENCHMARK.HELP` |  |  |
| `ACCUMULATIONTYPE` | `ADEMPIERE__PA_BENCHMARK.ACCUMULATIONTYPE` |  |  |
| `PA_BENCHMARK_UU` | `ADEMPIERE__PA_BENCHMARK.PA_BENCHMARK_UU` |  |  |
