---
title: "TR-451 ADEMPIERE__C_ONLINETRXHISTORY"
order: 850
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6e605d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-451 ADEMPIERE__C_ONLINETRXHISTORY

|  |  |
|---|---|
| ID | TR-451 |
| Input | `bronze_idem_ADEMPIERE.C_ONLINETRXHISTORY` (from [ADEMPIERE.C_ONLINETRXHISTORY](../../source/tables/adempiere.c_onlinetrxhistory.md)) |
| Output | `silver_ADEMPIERE.C_ONLINETRXHISTORY` — [model page](../../target/silver/tables/adempiere__c_onlinetrxhistory.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ONLINETRXHISTORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ONLINETRXHISTORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ONLINETRXHISTORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISERROR` = computed as `CASE "ISERROR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `RECORD_ID`, `TEXTMSG`, `UPDATED`, `UPDATEDBY`, `C_ONLINETRXHISTORY_ID`, `C_ONLINETRXHISTORY_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1303 | `silver_ADEMPIERE.C_ONLINETRXHISTORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `C_ONLINETRXHISTORY_ID`, `ISACTIVE`, `ISERROR`, `PROCESSED`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2147 | `silver_ADEMPIERE.C_ONLINETRXHISTORY` has one row per `C_ONLINETRXHISTORY_ID`. | unique: not run |
| CON-4232 | `ADEMPIERE__C_ONLINETRXHISTORY`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ONLINETRXHISTORY_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ONLINETRXHISTORY` — [model page](../../target/silver/tables/adempiere__c_onlinetrxhistory.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_onlinetrxhistory-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
