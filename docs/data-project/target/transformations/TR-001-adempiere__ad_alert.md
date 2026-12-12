---
title: "TR-001 ADEMPIERE__AD_ALERT"
order: 400
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e9c7bf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-001 ADEMPIERE__AD_ALERT

How `silver_ADEMPIERE.AD_ALERT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-001 |
| Input | `bronze_idem_ADEMPIERE.AD_ALERT` (from [ADEMPIERE.AD_ALERT](../../source/data-model/ad/ad_alert.md)) |
| Output | `silver_ADEMPIERE.AD_ALERT` — [model page](../../target/silver/tables/adempiere__ad_alert.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ALERT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ENFORCECLIENTSECURITY` = computed as `CASE "ENFORCECLIENTSECURITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ENFORCEROLESECURITY` = computed as `CASE "ENFORCEROLESECURITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_ALERT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `ALERTMESSAGE`, `AD_ALERTPROCESSOR_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1395 | `silver_ADEMPIERE.AD_ALERT`: `AD_ALERT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `ALERTMESSAGE`, `ALERTSUBJECT`, `CREATED`, `CREATEDBY`, `ENFORCECLIENTSECURITY`, `ENFORCEROLESECURITY`, `ISACTIVE`, `ISVALID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2241 | `silver_ADEMPIERE.AD_ALERT` has one row per `AD_ALERT_ID`. | unique: not run |
| CON-3084 | `ADEMPIERE__AD_ALERT`.`AD_ALERTPROCESSOR_ID` references ADEMPIERE__AD_ALERTPROCESSOR."AD_ALERTPROCESSOR_ID". | relationships → ADEMPIERE__AD_ALERTPROCESSOR."AD_ALERTPROCESSOR_ID": not run |

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ALERT` — [model page](../../target/silver/tables/adempiere__ad_alert.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_alert-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
