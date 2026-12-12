---
title: "TR-074 ADEMPIERE__AD_LDAPPROCESSOR"
order: 473
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3d1eaa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-074 ADEMPIERE__AD_LDAPPROCESSOR

How `silver_ADEMPIERE.AD_LDAPPROCESSOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-074 |
| Input | `bronze_idem_ADEMPIERE.AD_LDAPPROCESSOR` (from [ADEMPIERE.AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md)) |
| Output | `silver_ADEMPIERE.AD_LDAPPROCESSOR` — [model page](../../target/silver/tables/adempiere__ad_ldapprocessor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_LDAPPROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LDAPPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LDAPPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_LDAPPROCESSOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `LDAPPORT`, `DATELASTRUN`, `DATENEXTRUN` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1468 | `silver_ADEMPIERE.AD_LDAPPROCESSOR`: `AD_CLIENT_ID`, `AD_LDAPPROCESSOR_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `KEEPLOGDAYS`, `LDAPPORT`, `NAME`, `SUPERVISOR_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2314 | `silver_ADEMPIERE.AD_LDAPPROCESSOR` has one row per `AD_LDAPPROCESSOR_ID`. | unique: not run |
| CON-3325 | `ADEMPIERE__AD_LDAPPROCESSOR`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LDAPPROCESSOR_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_LDAPPROCESSOR` — [model page](../../target/silver/tables/adempiere__ad_ldapprocessor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_ldapprocessor-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
