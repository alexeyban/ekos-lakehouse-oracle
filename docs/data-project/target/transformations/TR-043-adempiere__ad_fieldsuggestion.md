---
title: "TR-043 ADEMPIERE__AD_FIELDSUGGESTION"
order: 442
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.72d93b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-043 ADEMPIERE__AD_FIELDSUGGESTION

How `silver_ADEMPIERE.AD_FIELDSUGGESTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-043 |
| Input | `bronze_idem_ADEMPIERE.AD_FIELDSUGGESTION` (from [ADEMPIERE.AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md)) |
| Output | `silver_ADEMPIERE.AD_FIELDSUGGESTION` — [model page](../../target/silver/tables/adempiere__ad_fieldsuggestion.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FIELDSUGGESTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_FIELDSUGGESTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_FIELDSUGGESTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISUPDATEBASELANGUAGE` = computed as `CASE "ISUPDATEBASELANGUAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `ACCEPTSUGGESTION`, `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_FIELDSUGGESTION_ID`, `AD_FIELDSUGGESTION_UU`, `AD_LANGUAGE`, `AD_ORG_ID`, `AD_USERCLIENT_ID`, `AD_USER_ID`, `COMPARESUGGESTION`, `CREATED`, `CREATEDBY` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-031 | `ADEMPIERE__AD_FIELDSUGGESTION`.`FIELDSUGGESTIONTARGET`: accepted values `E` Element, `F` Field (from application code). | accepted values `E` Element, `F` Field: not run |
| CON-1437 | `silver_ADEMPIERE.AD_FIELDSUGGESTION`: `AD_CLIENT_ID`, `AD_FIELDSUGGESTION_ID`, `AD_FIELDSUGGESTION_UU`, `AD_FIELD_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `AD_USERCLIENT_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `FIELDSUGGESTIONTARGET`, `ISACTIVE`, `ISAPPROVED`, `ISUPDATEBASELANGUAGE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2283 | `silver_ADEMPIERE.AD_FIELDSUGGESTION` has one row per `AD_FIELDSUGGESTION_ID`. | unique: not run |
| CON-3224 | `ADEMPIERE__AD_FIELDSUGGESTION`.`AD_FIELD_ID` references ADEMPIERE__AD_FIELD."AD_FIELD_ID". | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID": not run |
| CON-3225 | `ADEMPIERE__AD_FIELDSUGGESTION`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-3226 | `ADEMPIERE__AD_FIELDSUGGESTION`.`AD_USERCLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3227 | `ADEMPIERE__AD_FIELDSUGGESTION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_FIELDSUGGESTION_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_FIELDSUGGESTION` — [model page](../../target/silver/tables/adempiere__ad_fieldsuggestion.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_fieldsuggestion-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
