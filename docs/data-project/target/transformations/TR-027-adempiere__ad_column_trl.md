---
title: "TR-027 ADEMPIERE__AD_COLUMN_TRL"
order: 426
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b28a32
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-027 ADEMPIERE__AD_COLUMN_TRL

How `silver_ADEMPIERE.AD_COLUMN_TRL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-027 |
| Input | `bronze_idem_ADEMPIERE.AD_COLUMN_TRL` (from [ADEMPIERE.AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md)) |
| Output | `silver_ADEMPIERE.AD_COLUMN_TRL` — [model page](../../target/silver/tables/adempiere__ad_column_trl.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_COLUMN_TRL`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_COLUMN_ID`, `AD_LANGUAGE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `AD_COLUMN_TRL_UU`, `PLACEHOLDER`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1421 | `silver_ADEMPIERE.AD_COLUMN_TRL`: `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2267 | `silver_ADEMPIERE.AD_COLUMN_TRL` has one row per `AD_COLUMN_ID`, `AD_LANGUAGE`. | unique combination (AD_COLUMN_ID, AD_LANGUAGE): not run |
| CON-3184 | `ADEMPIERE__AD_COLUMN_TRL`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3185 | `ADEMPIERE__AD_COLUMN_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_COLUMN_TRL` — [model page](../../target/silver/tables/adempiere__ad_column_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_column_trl-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
