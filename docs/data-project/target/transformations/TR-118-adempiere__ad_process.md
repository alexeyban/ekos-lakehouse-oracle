---
title: "TR-118 ADEMPIERE__AD_PROCESS"
order: 517
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f62813
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-118 ADEMPIERE__AD_PROCESS

How `silver_ADEMPIERE.AD_PROCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-118 |
| Input | `bronze_idem_ADEMPIERE.AD_PROCESS` (from [ADEMPIERE.AD_PROCESS](../../source/data-model/ad/ad_process.md)) |
| Output | `silver_ADEMPIERE.AD_PROCESS` — [model page](../../target/silver/tables/adempiere__ad_process.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PROCESS`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISREPORT` = computed as `CASE "ISREPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISDIRECTPRINT` = computed as `CASE "ISDIRECTPRINT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISBETAFUNCTIONALITY` = computed as `CASE "ISBETAFUNCTIONALITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_PROCESS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP`, `ACCESSLEVEL` and 19 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-064 | `ADEMPIERE__AD_PROCESS`.`ACCESSLEVEL`: accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All (from application code). | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All: not run |
| CON-065 | `ADEMPIERE__AD_PROCESS`.`ALLOWMULTIPLEEXECUTION`: accepted values `N` Not from same user, `NA` Not from any user, `P` Not from same user and parameters, `PA` Not from any user and same parameters, `Y` Yes (from application code). | accepted values `N` Not from same user, `NA` Not from any user, `P` Not from same user and parameters, `PA` Not from any user and same parameters, `Y` Yes: not run |
| CON-066 | `ADEMPIERE__AD_PROCESS`.`EXECUTIONTYPE`: accepted values `B` Force Background, `F` Force Foreground (from application code). | accepted values `B` Force Background, `F` Force Foreground: not run |
| CON-067 | `ADEMPIERE__AD_PROCESS`.`SHOWHELP`: accepted values `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, `Y` Show Help (from application code). | accepted values `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, `Y` Show Help: not run |
| CON-1512 | `silver_ADEMPIERE.AD_PROCESS`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `ALLOWMULTIPLEEXECUTION`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISBETAFUNCTIONALITY`, `ISREPORT`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (15 columns): not run 15 |
| CON-2358 | `silver_ADEMPIERE.AD_PROCESS` has one row per `AD_PROCESS_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_PROCESS`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" on `AD_CTXHELP_ID`, `AD_FORM_ID`, `AD_PRINTFORMAT_ID`, `AD_REPORTVIEW_ID`, `AD_WORKFLOW_ID`, `ENTITYTYPE` (CON-3492 to CON-3497; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PROCESS` — [model page](../../target/silver/tables/adempiere__ad_process.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_process-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
