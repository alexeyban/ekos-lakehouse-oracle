---
title: "TR-412 ADEMPIERE__C_CURRENCY_ACCT"
order: 811
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.eb3bb7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-412 ADEMPIERE__C_CURRENCY_ACCT

How `silver_ADEMPIERE.C_CURRENCY_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-412 |
| Input | `bronze_idem_ADEMPIERE.C_CURRENCY_ACCT` (from [ADEMPIERE.C_CURRENCY_ACCT](../../source/data-model/c/c_currency_acct.md)) |
| Output | `silver_ADEMPIERE.C_CURRENCY_ACCT` — [model page](../../target/silver/tables/adempiere__c_currency_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CURRENCY_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `UNREALIZEDGAIN_ACCT`, `UNREALIZEDLOSS_ACCT`, `REALIZEDGAIN_ACCT`, `REALIZEDLOSS_ACCT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1805 | `silver_ADEMPIERE.C_CURRENCY_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2649 | `silver_ADEMPIERE.C_CURRENCY_ACCT` has one row per `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`. | unique combination (C_ACCTSCHEMA_ID, C_CURRENCY_ID): not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_CURRENCY_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `REALIZEDGAIN_ACCT`, `REALIZEDLOSS_ACCT`, `UNREALIZEDGAIN_ACCT`, `UNREALIZEDLOSS_ACCT` (CON-4602 to CON-4607; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ACCTSCHEMA_ID, C_CURRENCY_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CURRENCY_ACCT` — [model page](../../target/silver/tables/adempiere__c_currency_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_currency_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
