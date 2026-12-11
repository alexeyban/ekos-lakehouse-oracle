---
title: "TR-586 ADEMPIERE__IMP_PROCESSOR"
order: 985
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.97e396
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-586 ADEMPIERE__IMP_PROCESSOR

|  |  |
|---|---|
| ID | TR-586 |
| Input | `bronze_idem_ADEMPIERE.IMP_PROCESSOR` (from [ADEMPIERE.IMP_PROCESSOR](../../source/tables/adempiere.imp_processor.md)) |
| Output | `silver_ADEMPIERE.IMP_PROCESSOR` — [model page](../../target/silver/tables/adempiere__imp_processor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.IMP_PROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `IMP_PROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `IMP_PROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `IMP_PROCESSOR_ID`, `IMP_PROCESSOR_TYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-373 | `ADEMPIERE__IMP_PROCESSOR`.`FREQUENCYTYPE`: accepted_values ['D', 'H', 'M'] (from application code). | accepted_values ['D', 'H', 'M']: not run |
| CON-1437 | `silver_ADEMPIERE.IMP_PROCESSOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `FREQUENCY`, `FREQUENCYTYPE`, `IMP_PROCESSOR_ID`, `IMP_PROCESSOR_TYPE_ID`, `ISACTIVE`, `KEEPLOGDAYS`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (14 columns): not run 14 |
| CON-2280 | `silver_ADEMPIERE.IMP_PROCESSOR` has one row per `IMP_PROCESSOR_ID`. | unique: not run |
| CON-4894 | `ADEMPIERE__IMP_PROCESSOR`.`IMP_PROCESSOR_TYPE_ID` references ADEMPIERE__IMP_PROCESSOR_TYPE."IMP_PROCESSOR_TYPE_ID". | relationships → ADEMPIERE__IMP_PROCESSOR_TYPE."IMP_PROCESSOR_TYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each IMP_PROCESSOR_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.IMP_PROCESSOR` — [model page](../../target/silver/tables/adempiere__imp_processor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__imp_processor-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
