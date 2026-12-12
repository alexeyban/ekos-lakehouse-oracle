---
title: "TR-030 ADEMPIERE__AD_CTXHELPMSG_TRL"
order: 429
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8b2537
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-030 ADEMPIERE__AD_CTXHELPMSG_TRL

How `silver_ADEMPIERE.AD_CTXHELPMSG_TRL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-030 |
| Input | `bronze_idem_ADEMPIERE.AD_CTXHELPMSG_TRL` (from [ADEMPIERE.AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md)) |
| Output | `silver_ADEMPIERE.AD_CTXHELPMSG_TRL` — [model page](../../target/silver/tables/adempiere__ad_ctxhelpmsg_trl.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CTXHELPMSG_TRL`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_CLIENT_ID`, `AD_CTXHELPMSG_ID`, `AD_CTXHELPMSG_TRL_UU`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `MSGTEXT`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1424 | `silver_ADEMPIERE.AD_CTXHELPMSG_TRL`: `AD_CLIENT_ID`, `AD_CTXHELPMSG_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `MSGTEXT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2270 | `silver_ADEMPIERE.AD_CTXHELPMSG_TRL` has one row per `AD_CTXHELPMSG_ID`, `AD_LANGUAGE`. | unique combination (AD_CTXHELPMSG_ID, AD_LANGUAGE): not run |
| CON-3187 | `ADEMPIERE__AD_CTXHELPMSG_TRL`.`AD_CTXHELPMSG_ID` references ADEMPIERE__AD_CTXHELPMSG."AD_CTXHELPMSG_ID". | relationships → ADEMPIERE__AD_CTXHELPMSG."AD_CTXHELPMSG_ID": not run |
| CON-3188 | `ADEMPIERE__AD_CTXHELPMSG_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_CTXHELPMSG_TRL` — [model page](../../target/silver/tables/adempiere__ad_ctxhelpmsg_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_ctxhelpmsg_trl-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
