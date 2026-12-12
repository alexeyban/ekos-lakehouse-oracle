---
title: "TR-465 ADEMPIERE__C_PAYMENTTERM"
order: 864
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.393880
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-465 ADEMPIERE__C_PAYMENTTERM

How `silver_ADEMPIERE.C_PAYMENTTERM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-465 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENTTERM` (from [ADEMPIERE.C_PAYMENTTERM](../../source/data-model/c/c_paymentterm.md)) |
| Output | `silver_ADEMPIERE.C_PAYMENTTERM` — [model page](../../target/silver/tables/adempiere__c_paymentterm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYMENTTERM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYMENTTERM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYMENTTERM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `AFTERDELIVERY`, `ISDUEFIXED`, `ISNEXTBUSINESSDAY`, `ISDEFAULT`, `ISVALID`, `PROCESSING`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_PAYMENTTERM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `DOCUMENTNOTE`, `NETDAYS`, `GRACEDAYS` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1858 | `silver_ADEMPIERE.C_PAYMENTTERM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AFTERDELIVERY`, `CREATED`, `CREATEDBY`, `C_PAYMENTTERM_ID`, `DISCOUNT`, `DISCOUNT2`, `DISCOUNTDAYS`, `DISCOUNTDAYS2`, `GRACEDAYS`, `ISACTIVE`, `ISDUEFIXED`, `ISVALID`, `NAME`, `NETDAYS`, `PAYMENTTERMUSAGE`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (20 columns): not run 20 |
| CON-2702 | `silver_ADEMPIERE.C_PAYMENTTERM` has one row per `C_PAYMENTTERM_ID`. | unique: not run |
| CON-306 | `ADEMPIERE__C_PAYMENTTERM`.`NETDAY`: accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday (from application code). | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday: not run |
| CON-307 | `ADEMPIERE__C_PAYMENTTERM`.`PAYMENTTERMUSAGE`: accepted values `B` Both, `P` Purchases, `S` Sales (from application code). | accepted values `B` Both, `P` Purchases, `S` Sales: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYMENTTERM_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENTTERM` — [model page](../../target/silver/tables/adempiere__c_paymentterm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_paymentterm-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
