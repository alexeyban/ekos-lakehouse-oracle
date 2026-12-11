---
title: "TR-072 ADEMPIERE__AD_LANGUAGE"
order: 471
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.2d05e4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-072 ADEMPIERE__AD_LANGUAGE

|  |  |
|---|---|
| ID | TR-072 |
| Input | `bronze_idem_ADEMPIERE.AD_LANGUAGE` (from [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md)) |
| Output | `silver_ADEMPIERE.AD_LANGUAGE` — [model page](../../target/silver/tables/adempiere__ad_language.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_LANGUAGE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISBASELANGUAGE` = computed as `CASE "ISBASELANGUAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSYSTEMLANGUAGE` = computed as `CASE "ISSYSTEMLANGUAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISDECIMALPOINT` = computed as `CASE "ISDECIMALPOINT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISLOGINLOCALE` = computed as `CASE "ISLOGINLOCALE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `AD_LANGUAGE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `LANGUAGEISO`, `COUNTRYCODE`, `AD_LANGUAGE_ID`, `DATEPATTERN` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1771 | `silver_ADEMPIERE.AD_LANGUAGE` has one row per `AD_LANGUAGE`. | unique: not run |
| CON-2778 | `ADEMPIERE__AD_LANGUAGE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2779 | `ADEMPIERE__AD_LANGUAGE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2780 | `ADEMPIERE__AD_LANGUAGE`.`AD_PRINTPAPER_ID` references ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID". | relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID": not run |
| CON-925 | `silver_ADEMPIERE.AD_LANGUAGE`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_LANGUAGE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISBASELANGUAGE`, `ISSYSTEMLANGUAGE`, `NAME`, `PRINTNAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LANGUAGE; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_LANGUAGE` — [model page](../../target/silver/tables/adempiere__ad_language.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_language-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
