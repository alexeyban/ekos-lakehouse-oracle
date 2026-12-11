---
title: "TR-515 ADEMPIERE__C_SUBSCRIPTIONTYPE"
order: 914
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0d452e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-515 ADEMPIERE__C_SUBSCRIPTIONTYPE

|  |  |
|---|---|
| ID | TR-515 |
| Input | `bronze_idem_ADEMPIERE.C_SUBSCRIPTIONTYPE` (from [ADEMPIERE.C_SUBSCRIPTIONTYPE](../../source/tables/adempiere.c_subscriptiontype.md)) |
| Output | `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE` — [model page](../../target/silver/tables/adempiere__c_subscriptiontype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_SUBSCRIPTIONTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_SUBSCRIPTIONTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_SUBSCRIPTIONTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_SUBSCRIPTIONTYPE_ID`, `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `FREQUENCYTYPE`, `FREQUENCY`, `AD_ORG_ID`, `C_SUBSCRIPTIONTYPE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-338 | `ADEMPIERE__C_SUBSCRIPTIONTYPE`.`FREQUENCYTYPE`: accepted_values ['D', 'H', 'M'] (from application code). | accepted_values ['D', 'H', 'M']: not run |
| CON-1367 | `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE`: `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `C_SUBSCRIPTIONTYPE_ID`, `FREQUENCY`, `FREQUENCYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2211 | `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE` has one row per `C_SUBSCRIPTIONTYPE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_SUBSCRIPTIONTYPE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE` — [model page](../../target/silver/tables/adempiere__c_subscriptiontype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_subscriptiontype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
