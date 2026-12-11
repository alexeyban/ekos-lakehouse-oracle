---
title: "TR-367 ADEMPIERE__C_BANKSTATEMENTLOADER"
order: 766
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.2b3695
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-367 ADEMPIERE__C_BANKSTATEMENTLOADER

|  |  |
|---|---|
| ID | TR-367 |
| Input | `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLOADER` (from [ADEMPIERE.C_BANKSTATEMENTLOADER](../../source/tables/adempiere.c_bankstatementloader.md)) |
| Output | `silver_ADEMPIERE.C_BANKSTATEMENTLOADER` — [model page](../../target/silver/tables/adempiere__c_bankstatementloader.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLOADER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BANKSTATEMENTLOADER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BANKSTATEMENTLOADER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_BANKSTATEMENTLOADER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_BANKACCOUNT_ID`, `STMTLOADERCLASS`, `FINANCIALINSTITUTIONID` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1219 | `silver_ADEMPIERE.C_BANKSTATEMENTLOADER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BANKACCOUNT_ID`, `C_BANKSTATEMENTLOADER_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2063 | `silver_ADEMPIERE.C_BANKSTATEMENTLOADER` has one row per `C_BANKSTATEMENTLOADER_ID`. | unique: not run |
| CON-3858 | `ADEMPIERE__C_BANKSTATEMENTLOADER`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BANKSTATEMENTLOADER_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BANKSTATEMENTLOADER` — [model page](../../target/silver/tables/adempiere__c_bankstatementloader.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bankstatementloader-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
