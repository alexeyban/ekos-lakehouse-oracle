---
title: "TR-737 ADEMPIERE__PA_DOCUMENTSTATUS"
order: 1136
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.5efd98
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-737 ADEMPIERE__PA_DOCUMENTSTATUS

How `silver_ADEMPIERE.PA_DOCUMENTSTATUS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-737 |
| Input | `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUS` (from [ADEMPIERE.PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md)) |
| Output | `silver_ADEMPIERE.PA_DOCUMENTSTATUS` — [model page](../../target/silver/tables/adempiere__pa_documentstatus.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_DOCUMENTSTATUS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_DOCUMENTSTATUS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_DOCUMENTSTATUS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `C_PROJECT_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2128 | `silver_ADEMPIERE.PA_DOCUMENTSTATUS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `PA_DOCUMENTSTATUS_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2971 | `silver_ADEMPIERE.PA_DOCUMENTSTATUS` has one row per `PA_DOCUMENTSTATUS_ID`. | unique: not run |

- **11 foreign key rules** of one kind, like `ADEMPIERE__PA_DOCUMENTSTATUS`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID" on `AD_FORM_ID`, `AD_ROLE_ID`, `AD_TABLE_ID`, `AD_USER_ID`, `AD_WINDOW_ID`, `C_PROJECT_ID`, `ENTITYTYPE`, `NAME_PRINTCOLOR_ID`, `NAME_PRINTFONT_ID`, `NUMBER_PRINTCOLOR_ID`, `NUMBER_PRINTFONT_ID` (CON-6037 to CON-6047; tests: not run 11).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DOCUMENTSTATUS_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_DOCUMENTSTATUS` — [model page](../../target/silver/tables/adempiere__pa_documentstatus.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_documentstatus-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
