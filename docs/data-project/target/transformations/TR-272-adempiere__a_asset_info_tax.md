---
title: "TR-272 ADEMPIERE__A_ASSET_INFO_TAX"
order: 671
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e78220
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-272 ADEMPIERE__A_ASSET_INFO_TAX

How `silver_ADEMPIERE.A_ASSET_INFO_TAX` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-272 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_INFO_TAX` (from [ADEMPIERE.A_ASSET_INFO_TAX](../../source/data-model/a/a_asset_info_tax.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_INFO_TAX` — [model page](../../target/silver/tables/adempiere__a_asset_info_tax.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_INFO_TAX`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_INFO_TAX_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_INFO_TAX_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `A_NEW_USED` = computed as `CASE "A_NEW_USED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `A_ASSET_INFO_TAX_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_INVESTMENT_CR`, `A_STATE`, `CREATED`, `UPDATED`, `UPDATEDBY`, `TEXTMSG`, `CREATEDBY`, `A_TAX_ENTITY`, `A_FINANCE_METH` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1666 | `silver_ADEMPIERE.A_ASSET_INFO_TAX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `A_ASSET_INFO_TAX_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-191 | `ADEMPIERE__A_ASSET_INFO_TAX`.`A_FINANCE_METH`: accepted values `CL` Capitalized Lease, `NL` Non-Capitalized Lease, `OW` Owned, `RE` Rented (from application code). | accepted values `CL` Capitalized Lease, `NL` Non-Capitalized Lease, `OW` Owned, `RE` Rented: not run |
| CON-2511 | `silver_ADEMPIERE.A_ASSET_INFO_TAX` has one row per `A_ASSET_INFO_TAX_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_INFO_TAX_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_INFO_TAX` — [model page](../../target/silver/tables/adempiere__a_asset_info_tax.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_info_tax-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
