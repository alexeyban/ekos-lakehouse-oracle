---
title: "TR-594 ADEMPIERE__K_ENTRYCATEGORY"
order: 993
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e70aa7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-594 ADEMPIERE__K_ENTRYCATEGORY

|  |  |
|---|---|
| ID | TR-594 |
| Input | `bronze_idem_ADEMPIERE.K_ENTRYCATEGORY` (from [ADEMPIERE.K_ENTRYCATEGORY](../../source/tables/adempiere.k_entrycategory.md)) |
| Output | `silver_ADEMPIERE.K_ENTRYCATEGORY` — [model page](../../target/silver/tables/adempiere__k_entrycategory.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.K_ENTRYCATEGORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `K_CATEGORY_ID`, `K_ENTRY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `K_CATEGORY_ID`, `K_ENTRY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `K_CATEGORY_ID`, `K_ENTRY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `K_CATEGORYVALUE_ID`, `K_ENTRYCATEGORY_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1444 | `silver_ADEMPIERE.K_ENTRYCATEGORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `K_CATEGORYVALUE_ID`, `K_CATEGORY_ID`, `K_ENTRY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2287 | `silver_ADEMPIERE.K_ENTRYCATEGORY` has one row per `K_CATEGORY_ID`, `K_ENTRY_ID`. | unique combination (K_CATEGORY_ID, K_ENTRY_ID): not run |
| CON-4902 | `ADEMPIERE__K_ENTRYCATEGORY`.`K_CATEGORYVALUE_ID` references ADEMPIERE__K_CATEGORYVALUE."K_CATEGORYVALUE_ID". | relationships → ADEMPIERE__K_CATEGORYVALUE."K_CATEGORYVALUE_ID": not run |
| CON-4903 | `ADEMPIERE__K_ENTRYCATEGORY`.`K_CATEGORY_ID` references ADEMPIERE__K_CATEGORY."K_CATEGORY_ID". | relationships → ADEMPIERE__K_CATEGORY."K_CATEGORY_ID": not run |
| CON-4904 | `ADEMPIERE__K_ENTRYCATEGORY`.`K_ENTRY_ID` references ADEMPIERE__K_ENTRY."K_ENTRY_ID". | relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each K_CATEGORY_ID, K_ENTRY_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.K_ENTRYCATEGORY` — [model page](../../target/silver/tables/adempiere__k_entrycategory.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__k_entrycategory-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
