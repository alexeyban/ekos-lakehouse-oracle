---
title: "TR-154 ADEMPIERE__AD_SEQUENCE_NO"
order: 553
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.09d609
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-154 ADEMPIERE__AD_SEQUENCE_NO

How `silver_ADEMPIERE.AD_SEQUENCE_NO` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-154 |
| Input | `bronze_idem_ADEMPIERE.AD_SEQUENCE_NO` (from [ADEMPIERE.AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md)) |
| Output | `silver_ADEMPIERE.AD_SEQUENCE_NO` — [model page](../../target/silver/tables/adempiere__ad_sequence_no.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SEQUENCE_NO`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_SEQUENCE_ID`, `CALENDARYEARMONTH`, `AD_ORG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_SEQUENCE_ID`, `CALENDARYEARMONTH`, `AD_ORG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_SEQUENCE_ID`, `CALENDARYEARMONTH`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CURRENTNEXT`, `AD_SEQUENCE_NO_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1548 | `silver_ADEMPIERE.AD_SEQUENCE_NO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SEQUENCE_ID`, `CALENDARYEARMONTH`, `CREATED`, `CREATEDBY`, `CURRENTNEXT`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2394 | `silver_ADEMPIERE.AD_SEQUENCE_NO` has one row per `AD_SEQUENCE_ID`, `CALENDARYEARMONTH`, `AD_ORG_ID`. | unique combination (AD_SEQUENCE_ID, CALENDARYEARMONTH, AD_ORG_ID): not run |
| CON-3612 | `ADEMPIERE__AD_SEQUENCE_NO`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3613 | `ADEMPIERE__AD_SEQUENCE_NO`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3614 | `ADEMPIERE__AD_SEQUENCE_NO`.`AD_SEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SEQUENCE_ID, CALENDARYEARMONTH, AD_ORG_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_SEQUENCE_NO` — [model page](../../target/silver/tables/adempiere__ad_sequence_no.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_sequence_no-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
