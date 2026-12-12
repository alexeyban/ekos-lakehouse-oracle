---
title: "TR-079 ADEMPIERE__AD_MIGRATIONSCRIPT"
order: 478
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.27b49b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-079 ADEMPIERE__AD_MIGRATIONSCRIPT

How `silver_ADEMPIERE.AD_MIGRATIONSCRIPT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-079 |
| Input | `bronze_idem_ADEMPIERE.AD_MIGRATIONSCRIPT` (from [ADEMPIERE.AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md)) |
| Output | `silver_ADEMPIERE.AD_MIGRATIONSCRIPT` — [model page](../../target/silver/tables/adempiere__ad_migrationscript.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_MIGRATIONSCRIPT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISAPPLY` = computed as `CASE "ISAPPLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_CLIENT_ID`, `AD_MIGRATIONSCRIPT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `DEVELOPERNAME`, `NAME`, `PROJECTNAME`, `REFERENCE`, `RELEASENO`, `SCRIPTROLL` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-044 | `ADEMPIERE__AD_MIGRATIONSCRIPT`.`STATUS`: accepted values `CO` Completed, `ER` Error, `IP` In Progress (from application code). | accepted values `CO` Completed, `ER` Error, `IP` In Progress: not run |
| CON-1473 | `silver_ADEMPIERE.AD_MIGRATIONSCRIPT`: `AD_CLIENT_ID`, `AD_MIGRATIONSCRIPT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `FILENAME`, `ISACTIVE`, `ISAPPLY`, `NAME`, `PROJECTNAME`, `RELEASENO`, `STATUS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2319 | `silver_ADEMPIERE.AD_MIGRATIONSCRIPT` has one row per `AD_MIGRATIONSCRIPT_ID`. | unique: not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_MIGRATIONSCRIPT` — [model page](../../target/silver/tables/adempiere__ad_migrationscript.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_migrationscript-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
