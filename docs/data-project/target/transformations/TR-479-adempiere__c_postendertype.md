---
title: "TR-479 ADEMPIERE__C_POSTENDERTYPE"
order: 878
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.5e4f8f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-479 ADEMPIERE__C_POSTENDERTYPE

|  |  |
|---|---|
| ID | TR-479 |
| Input | `bronze_idem_ADEMPIERE.C_POSTENDERTYPE` (from [ADEMPIERE.C_POSTENDERTYPE](../../source/tables/adempiere.c_postendertype.md)) |
| Output | `silver_ADEMPIERE.C_POSTENDERTYPE` — [model page](../../target/silver/tables/adempiere__c_postendertype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_POSTENDERTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_POSTENDERTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_POSTENDERTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISGUARANTEE` = computed as `CASE "ISGUARANTEE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPOSTDATED` = computed as `CASE "ISPOSTDATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_POSTENDERTYPE_ID`, `C_POSTENDERTYPE_UU`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `TENDERTYPE`, `UPDATED`, `UPDATEDBY` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-324 | `ADEMPIERE__C_POSTENDERTYPE`.`TENDERTYPE`: accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] (from application code). | accepted_values ['A', 'C', 'D', 'K', 'T', 'X']: not run |
| CON-1331 | `silver_ADEMPIERE.C_POSTENDERTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_POSTENDERTYPE_ID`, `ISACTIVE`, `ISGUARANTEE`, `ISPOSTDATED`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-2175 | `silver_ADEMPIERE.C_POSTENDERTYPE` has one row per `C_POSTENDERTYPE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_POSTENDERTYPE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_POSTENDERTYPE` — [model page](../../target/silver/tables/adempiere__c_postendertype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_postendertype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
