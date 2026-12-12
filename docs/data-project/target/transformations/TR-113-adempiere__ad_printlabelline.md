---
title: "TR-113 ADEMPIERE__AD_PRINTLABELLINE"
order: 512
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e2694b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-113 ADEMPIERE__AD_PRINTLABELLINE

How `silver_ADEMPIERE.AD_PRINTLABELLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-113 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTLABELLINE` (from [ADEMPIERE.AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTLABELLINE` — [model page](../../target/silver/tables/adempiere__ad_printlabelline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTLABELLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PRINTLABELLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PRINTLABELLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_PRINTLABELLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_PRINTLABEL_ID`, `NAME`, `SEQNO`, `LABELFORMATTYPE`, `PRINTNAME` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-060 | `ADEMPIERE__AD_PRINTLABELLINE`.`LABELFORMATTYPE`: accepted values `F` Field, `T` Text (from application code). | accepted values `F` Field, `T` Text: not run |
| CON-1507 | `silver_ADEMPIERE.AD_PRINTLABELLINE`: `AD_CLIENT_ID`, `AD_LABELPRINTERFUNCTION_ID`, `AD_ORG_ID`, `AD_PRINTLABELLINE_ID`, `AD_PRINTLABEL_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LABELFORMATTYPE`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY`, `XPOSITION`, `YPOSITION` never NULL. | not_null (15 columns): not run 15 |
| CON-2353 | `silver_ADEMPIERE.AD_PRINTLABELLINE` has one row per `AD_PRINTLABELLINE_ID`. | unique: not run |
| CON-3476 | `ADEMPIERE__AD_PRINTLABELLINE`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3477 | `ADEMPIERE__AD_PRINTLABELLINE`.`AD_LABELPRINTERFUNCTION_ID` references ADEMPIERE__AD_LABELPRINTERFUNCTION."AD_LABELPRINTERFUNCTION_ID". | relationships → ADEMPIERE__AD_LABELPRINTERFUNCTION."AD_LABELPRINTERFUNCTION_ID": not run |
| CON-3478 | `ADEMPIERE__AD_PRINTLABELLINE`.`AD_PRINTLABEL_ID` references ADEMPIERE__AD_PRINTLABEL."AD_PRINTLABEL_ID". | relationships → ADEMPIERE__AD_PRINTLABEL."AD_PRINTLABEL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTLABELLINE_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTLABELLINE` — [model page](../../target/silver/tables/adempiere__ad_printlabelline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_printlabelline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
