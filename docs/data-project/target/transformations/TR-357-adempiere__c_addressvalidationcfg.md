---
title: "TR-357 ADEMPIERE__C_ADDRESSVALIDATIONCFG"
order: 756
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a4415c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-357 ADEMPIERE__C_ADDRESSVALIDATIONCFG

How `silver_ADEMPIERE.C_ADDRESSVALIDATIONCFG` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-357 |
| Input | `bronze_idem_ADEMPIERE.C_ADDRESSVALIDATIONCFG` (from [ADEMPIERE.C_ADDRESSVALIDATIONCFG](../../source/data-model/c/c_addressvalidationcfg.md)) |
| Output | `silver_ADEMPIERE.C_ADDRESSVALIDATIONCFG` — [model page](../../target/silver/tables/adempiere__c_addressvalidationcfg.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ADDRESSVALIDATIONCFG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ADDRESSVALIDATIONCFG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ADDRESSVALIDATIONCFG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `ADDRESSVALIDATIONCLASS`, `C_ADDRESSVALIDATIONCFG_ID`, `C_ADDRESSVALIDATIONCFG_UU`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HOSTADDRESS`, `HOSTPORT`, `NAME`, `PROXYADDRESS` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1750 | `silver_ADEMPIERE.C_ADDRESSVALIDATIONCFG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ADDRESSVALIDATIONCFG_ID`, `HOSTADDRESS`, `HOSTPORT`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2594 | `silver_ADEMPIERE.C_ADDRESSVALIDATIONCFG` has one row per `C_ADDRESSVALIDATIONCFG_ID`. | unique: not run |
| CON-4353 | `ADEMPIERE__C_ADDRESSVALIDATIONCFG`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4354 | `ADEMPIERE__C_ADDRESSVALIDATIONCFG`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4355 | `ADEMPIERE__C_ADDRESSVALIDATIONCFG`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4356 | `ADEMPIERE__C_ADDRESSVALIDATIONCFG`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ADDRESSVALIDATIONCFG_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ADDRESSVALIDATIONCFG` — [model page](../../target/silver/tables/adempiere__c_addressvalidationcfg.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_addressvalidationcfg-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
