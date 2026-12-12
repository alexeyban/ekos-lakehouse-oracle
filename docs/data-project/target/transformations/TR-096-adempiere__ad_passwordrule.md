---
title: "TR-096 ADEMPIERE__AD_PASSWORDRULE"
order: 495
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.5d6009
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-096 ADEMPIERE__AD_PASSWORDRULE

How `silver_ADEMPIERE.AD_PASSWORDRULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-096 |
| Input | `bronze_idem_ADEMPIERE.AD_PASSWORDRULE` (from [ADEMPIERE.AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md)) |
| Output | `silver_ADEMPIERE.AD_PASSWORDRULE` — [model page](../../target/silver/tables/adempiere__ad_passwordrule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PASSWORDRULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PASSWORDRULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PASSWORDRULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISDICTMATCHBACKWARDS` = computed as `CASE "ISDICTMATCHBACKWARDS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISUSERNAMERULE` = computed as `CASE "ISUSERNAMERULE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISUSINGDICTIONARY` = computed as `CASE "ISUSINGDICTIONARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISWHITESPACE` = computed as `CASE "ISWHITESPACE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PASSWORDRULE_ID`, `ALPHABETICALCHARACTER`, `CREATED`, `CREATEDBY`, `DIGITCHARACTER`, `LOWERCASECHARACTER`, `MAXLENGTH`, `MINLENGTH`, `NAME`, `NONALPHANUMERICCHARACTER` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1490 | `silver_ADEMPIERE.AD_PASSWORDRULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PASSWORDRULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED` never NULL. | not_null (8 columns): not run 8 |
| CON-2336 | `silver_ADEMPIERE.AD_PASSWORDRULE` has one row per `AD_PASSWORDRULE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PASSWORDRULE_ID; rows deleted in the source (tombstones).
- 9 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PASSWORDRULE` — [model page](../../target/silver/tables/adempiere__ad_passwordrule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_passwordrule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
