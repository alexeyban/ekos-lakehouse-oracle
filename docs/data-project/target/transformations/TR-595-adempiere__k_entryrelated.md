---
title: "TR-595 ADEMPIERE__K_ENTRYRELATED"
order: 994
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.009a4f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-595 ADEMPIERE__K_ENTRYRELATED

|  |  |
|---|---|
| ID | TR-595 |
| Input | `bronze_idem_ADEMPIERE.K_ENTRYRELATED` (from [ADEMPIERE.K_ENTRYRELATED](../../source/tables/adempiere.k_entryrelated.md)) |
| Output | `silver_ADEMPIERE.K_ENTRYRELATED` — [model page](../../target/silver/tables/adempiere__k_entryrelated.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.K_ENTRYRELATED`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `K_ENTRY_ID`, `K_ENTRYRELATED_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `K_ENTRY_ID`, `K_ENTRYRELATED_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `K_ENTRY_ID`, `K_ENTRYRELATED_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `K_ENTRYRELATED_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1445 | `silver_ADEMPIERE.K_ENTRYRELATED`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `K_ENTRYRELATED_ID`, `K_ENTRY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2288 | `silver_ADEMPIERE.K_ENTRYRELATED` has one row per `K_ENTRY_ID`, `K_ENTRYRELATED_ID`. | unique combination (K_ENTRY_ID, K_ENTRYRELATED_ID): not run |
| CON-4905 | `ADEMPIERE__K_ENTRYRELATED`.`K_ENTRYRELATED_ID` references ADEMPIERE__K_ENTRY."K_ENTRY_ID". | relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID": not run |
| CON-4906 | `ADEMPIERE__K_ENTRYRELATED`.`K_ENTRY_ID` references ADEMPIERE__K_ENTRY."K_ENTRY_ID". | relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each K_ENTRY_ID, K_ENTRYRELATED_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.K_ENTRYRELATED` — [model page](../../target/silver/tables/adempiere__k_entryrelated.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__k_entryrelated-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
