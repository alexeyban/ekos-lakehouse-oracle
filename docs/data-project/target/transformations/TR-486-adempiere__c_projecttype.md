---
title: "TR-486 ADEMPIERE__C_PROJECTTYPE"
order: 885
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2118f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-486 ADEMPIERE__C_PROJECTTYPE

How `silver_ADEMPIERE.C_PROJECTTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-486 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTTYPE` (from [ADEMPIERE.C_PROJECTTYPE](../../source/data-model/c/c_projecttype.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTTYPE` — [model page](../../target/silver/tables/adempiere__c_projecttype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PROJECTTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PROJECTTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_PROJECTTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `PROJECTCATEGORY`, `C_PROJECTTYPE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1879 | `silver_ADEMPIERE.C_PROJECTTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PROJECTTYPE_ID`, `ISACTIVE`, `NAME`, `PROJECTCATEGORY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2723 | `silver_ADEMPIERE.C_PROJECTTYPE` has one row per `C_PROJECTTYPE_ID`. | unique: not run |
| CON-332 | `ADEMPIERE__C_PROJECTTYPE`.`PROJECTCATEGORY`: accepted values `A` Asset Project, `N` General, `S` Service (Charge) Project, `W` Work Order (Job) (from application code). | accepted values `A` Asset Project, `N` General, `S` Service (Charge) Project, `W` Work Order (Job): not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PROJECTTYPE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECTTYPE` — [model page](../../target/silver/tables/adempiere__c_projecttype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_projecttype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
