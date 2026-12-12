---
title: "TR-149 ADEMPIERE__AD_SCHEDULERRECIPIENT"
order: 548
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4a721c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-149 ADEMPIERE__AD_SCHEDULERRECIPIENT

How `silver_ADEMPIERE.AD_SCHEDULERRECIPIENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-149 |
| Input | `bronze_idem_ADEMPIERE.AD_SCHEDULERRECIPIENT` (from [ADEMPIERE.AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md)) |
| Output | `silver_ADEMPIERE.AD_SCHEDULERRECIPIENT` — [model page](../../target/silver/tables/adempiere__ad_schedulerrecipient.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SCHEDULERRECIPIENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_SCHEDULERRECIPIENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_SCHEDULERRECIPIENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISUPLOAD` = computed as `CASE "ISUPLOAD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_SCHEDULERRECIPIENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_SCHEDULER_ID`, `AD_USER_ID`, `AD_ROLE_ID`, `AD_SCHEDULERRECIPIENT_UU`, `AD_AUTHORIZATIONACCOUNT_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1543 | `silver_ADEMPIERE.AD_SCHEDULERRECIPIENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SCHEDULERRECIPIENT_ID`, `AD_SCHEDULER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISUPLOAD`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2389 | `silver_ADEMPIERE.AD_SCHEDULERRECIPIENT` has one row per `AD_SCHEDULERRECIPIENT_ID`. | unique: not run |
| CON-3593 | `ADEMPIERE__AD_SCHEDULERRECIPIENT`.`AD_AUTHORIZATIONACCOUNT_ID` references ADEMPIERE__AD_AUTHORIZATIONACCOUNT."AD_AUTHORIZATIONACCOUNT_ID". | relationships → ADEMPIERE__AD_AUTHORIZATIONACCOUNT."AD_AUTHORIZATIONACCOUNT_ID": not run |
| CON-3594 | `ADEMPIERE__AD_SCHEDULERRECIPIENT`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3595 | `ADEMPIERE__AD_SCHEDULERRECIPIENT`.`AD_SCHEDULER_ID` references ADEMPIERE__AD_SCHEDULER."AD_SCHEDULER_ID". | relationships → ADEMPIERE__AD_SCHEDULER."AD_SCHEDULER_ID": not run |
| CON-3596 | `ADEMPIERE__AD_SCHEDULERRECIPIENT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SCHEDULERRECIPIENT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_SCHEDULERRECIPIENT` — [model page](../../target/silver/tables/adempiere__ad_schedulerrecipient.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_schedulerrecipient-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
