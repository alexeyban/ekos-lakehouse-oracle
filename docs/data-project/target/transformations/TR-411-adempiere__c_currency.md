---
title: "TR-411 ADEMPIERE__C_CURRENCY"
order: 810
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cb99c6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-411 ADEMPIERE__C_CURRENCY

How `silver_ADEMPIERE.C_CURRENCY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-411 |
| Input | `bronze_idem_ADEMPIERE.C_CURRENCY` (from [ADEMPIERE.C_CURRENCY](../../source/data-model/c/c_currency.md)) |
| Output | `silver_ADEMPIERE.C_CURRENCY` — [model page](../../target/silver/tables/adempiere__c_currency.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CURRENCY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CURRENCY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CURRENCY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISEURO` = computed as `CASE "ISEURO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISEMUMEMBER` = computed as `CASE "ISEMUMEMBER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_CURRENCY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ISO_CODE`, `CURSYMBOL`, `DESCRIPTION`, `STDPRECISION`, `COSTINGPRECISION` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1804 | `silver_ADEMPIERE.C_CURRENCY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COSTINGPRECISION`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `DESCRIPTION`, `ISACTIVE`, `ISEMUMEMBER`, `ISEURO`, `ISO_CODE`, `STDPRECISION`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2648 | `silver_ADEMPIERE.C_CURRENCY` has one row per `C_CURRENCY_ID`. | unique: not run |
| CON-4600 | `ADEMPIERE__C_CURRENCY`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4601 | `ADEMPIERE__C_CURRENCY`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CURRENCY_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CURRENCY` — [model page](../../target/silver/tables/adempiere__c_currency.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_currency-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
