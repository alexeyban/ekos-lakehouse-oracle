---
title: "TR-822 ADEMPIERE__TEST"
order: 1221
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8ed7a4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-822 ADEMPIERE__TEST

|  |  |
|---|---|
| ID | TR-822 |
| Input | `bronze_idem_ADEMPIERE.TEST` (from [ADEMPIERE.TEST](../../source/tables/adempiere.test.md)) |
| Output | `silver_ADEMPIERE.TEST` — [model page](../../target/silver/tables/adempiere__test.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.TEST`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `TEST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `T_INTEGER`, `T_NUMBER` and 21 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-531 | `ADEMPIERE__TEST`.`C_BPARTNER_ID`: relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" (from application code). | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| BR-532 | `ADEMPIERE__TEST`.`C_CURRENCY_ID`: relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" (from application code). | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| BR-533 | `ADEMPIERE__TEST`.`C_LOCATION_ID`: relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" (from application code). | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| BR-534 | `ADEMPIERE__TEST`.`C_PAYMENT_ID`: relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" (from application code). | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| BR-535 | `ADEMPIERE__TEST`.`C_UOM_ID`: relationships → ADEMPIERE__C_UOM."C_UOM_ID" (from application code). | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| BR-536 | `ADEMPIERE__TEST`.`M_LOCATOR_ID`: relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" (from application code). | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| BR-537 | `ADEMPIERE__TEST`.`M_PRODUCT_ID`: relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" (from application code). | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-1672 | `silver_ADEMPIERE.TEST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `TEST_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2515 | `silver_ADEMPIERE.TEST` has one row per `TEST_ID`. | unique: not run |
| CON-5864 | `ADEMPIERE__TEST`.`ACCOUNT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-5865 | `ADEMPIERE__TEST`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.TEST` — [model page](../../target/silver/tables/adempiere__test.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__test-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
