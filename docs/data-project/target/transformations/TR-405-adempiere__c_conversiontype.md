---
title: "TR-405 ADEMPIERE__C_CONVERSIONTYPE"
order: 804
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0acb94
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-405 ADEMPIERE__C_CONVERSIONTYPE

|  |  |
|---|---|
| ID | TR-405 |
| Input | `bronze_idem_ADEMPIERE.C_CONVERSIONTYPE` (from [ADEMPIERE.C_CONVERSIONTYPE](../../source/tables/adempiere.c_conversiontype.md)) |
| Output | `silver_ADEMPIERE.C_CONVERSIONTYPE` — [model page](../../target/silver/tables/adempiere__c_conversiontype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CONVERSIONTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CONVERSIONTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CONVERSIONTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_CONVERSIONTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `C_CONVERSIONTYPE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1257 | `silver_ADEMPIERE.C_CONVERSIONTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CONVERSIONTYPE_ID`, `ISACTIVE`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2101 | `silver_ADEMPIERE.C_CONVERSIONTYPE` has one row per `C_CONVERSIONTYPE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CONVERSIONTYPE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CONVERSIONTYPE` — [model page](../../target/silver/tables/adempiere__c_conversiontype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_conversiontype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
