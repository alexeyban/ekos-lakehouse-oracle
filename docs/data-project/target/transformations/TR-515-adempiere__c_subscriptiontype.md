---
title: "TR-515 ADEMPIERE__C_SUBSCRIPTIONTYPE"
order: 914
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a9908b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-515 ADEMPIERE__C_SUBSCRIPTIONTYPE

How `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-515 |
| Input | `bronze_idem_ADEMPIERE.C_SUBSCRIPTIONTYPE` (from [ADEMPIERE.C_SUBSCRIPTIONTYPE](../../source/data-model/c/c_subscriptiontype.md)) |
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
| CON-1908 | `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE`: `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `C_SUBSCRIPTIONTYPE_ID`, `FREQUENCY`, `FREQUENCYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2752 | `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE` has one row per `C_SUBSCRIPTIONTYPE_ID`. | unique: not run |
| CON-338 | `ADEMPIERE__C_SUBSCRIPTIONTYPE`.`FREQUENCYTYPE`: accepted values `D` Day, `H` Hour, `M` Minute (from application code). | accepted values `D` Day, `H` Hour, `M` Minute: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_SUBSCRIPTIONTYPE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_SUBSCRIPTIONTYPE` — [model page](../../target/silver/tables/adempiere__c_subscriptiontype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_subscriptiontype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
