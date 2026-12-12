---
title: "TR-305 ADEMPIERE__B_SELLERFUNDS"
order: 704
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.58936d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-305 ADEMPIERE__B_SELLERFUNDS

How `silver_ADEMPIERE.B_SELLERFUNDS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-305 |
| Input | `bronze_idem_ADEMPIERE.B_SELLERFUNDS` (from [ADEMPIERE.B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md)) |
| Output | `silver_ADEMPIERE.B_SELLERFUNDS` — [model page](../../target/silver/tables/adempiere__b_sellerfunds.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.B_SELLERFUNDS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `B_SELLERFUNDS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `B_SELLERFUNDS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `B_SELLERFUNDS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `C_ORDER_ID`, `C_PAYMENT_ID`, `COMMITTEDAMT`, `NONCOMMITTEDAMT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1699 | `silver_ADEMPIERE.B_SELLERFUNDS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `B_SELLERFUNDS_ID`, `COMMITTEDAMT`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NONCOMMITTEDAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2543 | `silver_ADEMPIERE.B_SELLERFUNDS` has one row per `B_SELLERFUNDS_ID`. | unique: not run |
| CON-4149 | `ADEMPIERE__B_SELLERFUNDS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run<br>relationships → ADEMPIERE__B_SELLER."AD_USER_ID": not run |
| CON-4150 | `ADEMPIERE__B_SELLERFUNDS`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4151 | `ADEMPIERE__B_SELLERFUNDS`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each B_SELLERFUNDS_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.B_SELLERFUNDS` — [model page](../../target/silver/tables/adempiere__b_sellerfunds.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__b_sellerfunds-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
