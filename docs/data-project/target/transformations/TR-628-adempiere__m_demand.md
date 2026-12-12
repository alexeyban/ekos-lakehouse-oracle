---
title: "TR-628 ADEMPIERE__M_DEMAND"
order: 1027
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2dc118
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-628 ADEMPIERE__M_DEMAND

How `silver_ADEMPIERE.M_DEMAND` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-628 |
| Input | `bronze_idem_ADEMPIERE.M_DEMAND` (from [ADEMPIERE.M_DEMAND](../../source/data-model/m/m_demand.md)) |
| Output | `silver_ADEMPIERE.M_DEMAND` — [model page](../../target/silver/tables/adempiere__m_demand.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DEMAND`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_DEMAND_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_DEMAND_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_DEMAND_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `C_CALENDAR_ID`, `C_YEAR_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2019 | `silver_ADEMPIERE.M_DEMAND`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CALENDAR_ID`, `C_YEAR_ID`, `ISACTIVE`, `ISDEFAULT`, `M_DEMAND_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2862 | `silver_ADEMPIERE.M_DEMAND` has one row per `M_DEMAND_ID`. | unique: not run |
| CON-5534 | `ADEMPIERE__M_DEMAND`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |
| CON-5535 | `ADEMPIERE__M_DEMAND`.`C_YEAR_ID` references ADEMPIERE__C_YEAR."C_YEAR_ID". | relationships → ADEMPIERE__C_YEAR."C_YEAR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_DEMAND_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_DEMAND` — [model page](../../target/silver/tables/adempiere__m_demand.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_demand-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
