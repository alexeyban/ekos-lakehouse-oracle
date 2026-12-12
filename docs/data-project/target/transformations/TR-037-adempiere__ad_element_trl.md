---
title: "TR-037 ADEMPIERE__AD_ELEMENT_TRL"
order: 436
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6312cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-037 ADEMPIERE__AD_ELEMENT_TRL

How `silver_ADEMPIERE.AD_ELEMENT_TRL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-037 |
| Input | `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL` (from [ADEMPIERE.AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md)) |
| Output | `silver_ADEMPIERE.AD_ELEMENT_TRL` — [model page](../../target/silver/tables/adempiere__ad_element_trl.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_ELEMENT_ID`, `AD_LANGUAGE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `PRINTNAME`, `DESCRIPTION`, `HELP` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1431 | `silver_ADEMPIERE.AD_ELEMENT_TRL`: `AD_CLIENT_ID`, `AD_ELEMENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `PRINTNAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2277 | `silver_ADEMPIERE.AD_ELEMENT_TRL` has one row per `AD_ELEMENT_ID`, `AD_LANGUAGE`. | unique combination (AD_ELEMENT_ID, AD_LANGUAGE): not run |
| CON-3204 | `ADEMPIERE__AD_ELEMENT_TRL`.`AD_ELEMENT_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID". | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID": not run |
| CON-3205 | `ADEMPIERE__AD_ELEMENT_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ELEMENT_TRL` — [model page](../../target/silver/tables/adempiere__ad_element_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_element_trl-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
