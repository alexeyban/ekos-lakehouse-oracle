---
title: "TR-397 ADEMPIERE__C_CHARGE_TRL"
order: 796
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.af3aa9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-397 ADEMPIERE__C_CHARGE_TRL

How `silver_ADEMPIERE.C_CHARGE_TRL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-397 |
| Input | `bronze_idem_ADEMPIERE.C_CHARGE_TRL` (from [ADEMPIERE.C_CHARGE_TRL](../../source/data-model/c/c_charge_trl.md)) |
| Output | `silver_ADEMPIERE.C_CHARGE_TRL` — [model page](../../target/silver/tables/adempiere__c_charge_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CHARGE_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LANGUAGE`, `C_CHARGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LANGUAGE`, `C_CHARGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `C_CHARGE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `UPDATED`, `UPDATEDBY`, `C_CHARGE_TRL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1790 | `silver_ADEMPIERE.C_CHARGE_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CHARGE_ID`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2634 | `silver_ADEMPIERE.C_CHARGE_TRL` has one row per `AD_LANGUAGE`, `C_CHARGE_ID`. | unique combination (AD_LANGUAGE, C_CHARGE_ID): not run |
| CON-4549 | `ADEMPIERE__C_CHARGE_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-4550 | `ADEMPIERE__C_CHARGE_TRL`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LANGUAGE, C_CHARGE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CHARGE_TRL` — [model page](../../target/silver/tables/adempiere__c_charge_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_charge_trl-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
