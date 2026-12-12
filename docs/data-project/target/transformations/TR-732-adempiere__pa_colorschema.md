---
title: "TR-732 ADEMPIERE__PA_COLORSCHEMA"
order: 1131
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ee3fc0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-732 ADEMPIERE__PA_COLORSCHEMA

How `silver_ADEMPIERE.PA_COLORSCHEMA` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-732 |
| Input | `bronze_idem_ADEMPIERE.PA_COLORSCHEMA` (from [ADEMPIERE.PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md)) |
| Output | `silver_ADEMPIERE.PA_COLORSCHEMA` — [model page](../../target/silver/tables/adempiere__pa_colorschema.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_COLORSCHEMA`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_COLORSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_COLORSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_COLORSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `MARK1PERCENT`, `AD_PRINTCOLOR1_ID`, `MARK2PERCENT` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2123 | `silver_ADEMPIERE.PA_COLORSCHEMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTCOLOR1_ID`, `AD_PRINTCOLOR2_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `MARK1PERCENT`, `MARK2PERCENT`, `NAME`, `PA_COLORSCHEMA_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2966 | `silver_ADEMPIERE.PA_COLORSCHEMA` has one row per `PA_COLORSCHEMA_ID`. | unique: not run |
| CON-6012 | `ADEMPIERE__PA_COLORSCHEMA`.`AD_PRINTCOLOR1_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-6013 | `ADEMPIERE__PA_COLORSCHEMA`.`AD_PRINTCOLOR2_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-6014 | `ADEMPIERE__PA_COLORSCHEMA`.`AD_PRINTCOLOR3_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-6015 | `ADEMPIERE__PA_COLORSCHEMA`.`AD_PRINTCOLOR4_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-6016 | `ADEMPIERE__PA_COLORSCHEMA`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_COLORSCHEMA_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_COLORSCHEMA` — [model page](../../target/silver/tables/adempiere__pa_colorschema.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_colorschema-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
