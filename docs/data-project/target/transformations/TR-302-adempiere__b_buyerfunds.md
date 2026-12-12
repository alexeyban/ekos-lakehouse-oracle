---
title: "TR-302 ADEMPIERE__B_BUYERFUNDS"
order: 701
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.37e154
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-302 ADEMPIERE__B_BUYERFUNDS

How `silver_ADEMPIERE.B_BUYERFUNDS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-302 |
| Input | `bronze_idem_ADEMPIERE.B_BUYERFUNDS` (from [ADEMPIERE.B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md)) |
| Output | `silver_ADEMPIERE.B_BUYERFUNDS` — [model page](../../target/silver/tables/adempiere__b_buyerfunds.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.B_BUYERFUNDS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `B_BUYERFUNDS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `B_BUYERFUNDS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `B_BUYERFUNDS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `C_ORDER_ID`, `C_PAYMENT_ID`, `COMMITTEDAMT`, `NONCOMMITTEDAMT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1696 | `silver_ADEMPIERE.B_BUYERFUNDS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `B_BUYERFUNDS_ID`, `COMMITTEDAMT`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NONCOMMITTEDAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2540 | `silver_ADEMPIERE.B_BUYERFUNDS` has one row per `B_BUYERFUNDS_ID`. | unique: not run |
| CON-4142 | `ADEMPIERE__B_BUYERFUNDS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run<br>relationships → ADEMPIERE__B_BUYER."AD_USER_ID": not run |
| CON-4143 | `ADEMPIERE__B_BUYERFUNDS`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4144 | `ADEMPIERE__B_BUYERFUNDS`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each B_BUYERFUNDS_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.B_BUYERFUNDS` — [model page](../../target/silver/tables/adempiere__b_buyerfunds.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__b_buyerfunds-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
