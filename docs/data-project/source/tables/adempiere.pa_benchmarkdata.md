---
title: "ADEMPIERE.PA_BENCHMARKDATA"
order: 830
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.df4c0a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_BENCHMARKDATA

<!-- ekos:manual id="source-adempiere.pa_benchmarkdata" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_BENCHMARKDATA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `PA_BENCHMARK_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_BENCHMARK.PA_BENCHMARK_ID](../../source/tables/adempiere.pa_benchmark.md) |  |  |  |
| 12 | `BENCHMARKDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `BENCHMARKVALUE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 14 | `PA_BENCHMARKDATA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.PA_BENCHMARK](../../source/tables/adempiere.pa_benchmark.md) | PA_BENCHMARK_ID → PA_BENCHMARK_ID | PABENCHMARK_PABENCHMARKDATA |

```mermaid
erDiagram
  ADEMPIERE_PA_BENCHMARKDATA {
    NUMBER PA_BENCHMARKDATA_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER PA_BENCHMARK_ID FK
    DATE BENCHMARKDATE
    NUMBER BENCHMARKVALUE
    VARCHAR2 PA_BENCHMARKDATA_UU
  }
  ADEMPIERE_PA_BENCHMARK {
    NUMBER PA_BENCHMARK_ID PK
  }
  ADEMPIERE_PA_BENCHMARKDATA }o--|| ADEMPIERE_PA_BENCHMARK : "PA_BENCHMARK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_BENCHMARKDATA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_BENCHMARKDATA](../../target/silver/tables/adempiere__pa_benchmarkdata.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_BENCHMARKDATA_ID` | `ADEMPIERE__PA_BENCHMARKDATA.PA_BENCHMARKDATA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_BENCHMARKDATA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_BENCHMARKDATA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_BENCHMARKDATA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_BENCHMARKDATA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_BENCHMARKDATA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_BENCHMARKDATA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_BENCHMARKDATA.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_BENCHMARKDATA.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_BENCHMARKDATA.DESCRIPTION` |  |  |
| `PA_BENCHMARK_ID` | `ADEMPIERE__PA_BENCHMARKDATA.PA_BENCHMARK_ID` |  |  |
| `BENCHMARKDATE` | `ADEMPIERE__PA_BENCHMARKDATA.BENCHMARKDATE` |  |  |
| `BENCHMARKVALUE` | `ADEMPIERE__PA_BENCHMARKDATA.BENCHMARKVALUE` |  |  |
| `PA_BENCHMARKDATA_UU` | `ADEMPIERE__PA_BENCHMARKDATA.PA_BENCHMARKDATA_UU` |  |  |
