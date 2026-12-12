---
title: "TR-519 ADEMPIERE__C_TAXBASE"
order: 918
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.97a6b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-519 ADEMPIERE__C_TAXBASE

How `silver_ADEMPIERE.C_TAXBASE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-519 |
| Input | `bronze_idem_ADEMPIERE.C_TAXBASE` (from [ADEMPIERE.C_TAXBASE](../../source/data-model/c/c_taxbase.md)) |
| Output | `silver_ADEMPIERE.C_TAXBASE` — [model page](../../target/silver/tables/adempiere__c_taxbase.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAXBASE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAXBASE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAXBASE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `NAME`, `AD_ORG_ID`, `BASE`, `C_TAXBASE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `PERCENTAGE`, `UPDATED`, `UPDATEDBY`, `AD_CLIENT_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1912 | `silver_ADEMPIERE.C_TAXBASE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXBASE_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-2756 | `silver_ADEMPIERE.C_TAXBASE` has one row per `C_TAXBASE_ID`. | unique: not run |
| CON-341 | `ADEMPIERE__C_TAXBASE`.`BASE`: accepted values `C` Cost, `P` Price, `Q` Quantity, `W` Weight (from application code). | accepted values `C` Cost, `P` Price, `Q` Quantity, `W` Weight: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAXBASE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_TAXBASE` — [model page](../../target/silver/tables/adempiere__c_taxbase.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_taxbase-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
