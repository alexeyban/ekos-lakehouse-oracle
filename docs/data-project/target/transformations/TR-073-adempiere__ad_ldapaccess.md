---
title: "TR-073 ADEMPIERE__AD_LDAPACCESS"
order: 472
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c81436
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-073 ADEMPIERE__AD_LDAPACCESS

How `silver_ADEMPIERE.AD_LDAPACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-073 |
| Input | `bronze_idem_ADEMPIERE.AD_LDAPACCESS` (from [ADEMPIERE.AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md)) |
| Output | `silver_ADEMPIERE.AD_LDAPACCESS` — [model page](../../target/silver/tables/adempiere__ad_ldapaccess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_LDAPACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LDAPACCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LDAPACCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISERROR` = computed as `CASE "ISERROR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_LDAPACCESS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_LDAPPROCESSOR_ID`, `AD_USER_ID`, `R_INTERESTAREA_ID`, `SUMMARY`, `DESCRIPTION` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1467 | `silver_ADEMPIERE.AD_LDAPACCESS`: `AD_CLIENT_ID`, `AD_LDAPACCESS_ID`, `AD_LDAPPROCESSOR_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISERROR`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2313 | `silver_ADEMPIERE.AD_LDAPACCESS` has one row per `AD_LDAPACCESS_ID`. | unique: not run |
| CON-3322 | `ADEMPIERE__AD_LDAPACCESS`.`AD_LDAPPROCESSOR_ID` references ADEMPIERE__AD_LDAPPROCESSOR."AD_LDAPPROCESSOR_ID". | relationships → ADEMPIERE__AD_LDAPPROCESSOR."AD_LDAPPROCESSOR_ID": not run |
| CON-3323 | `ADEMPIERE__AD_LDAPACCESS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3324 | `ADEMPIERE__AD_LDAPACCESS`.`R_INTERESTAREA_ID` references ADEMPIERE__R_INTERESTAREA."R_INTERESTAREA_ID". | relationships → ADEMPIERE__R_INTERESTAREA."R_INTERESTAREA_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LDAPACCESS_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_LDAPACCESS` — [model page](../../target/silver/tables/adempiere__ad_ldapaccess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_ldapaccess-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
