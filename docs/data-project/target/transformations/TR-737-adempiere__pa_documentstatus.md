---
title: "TR-737 ADEMPIERE__PA_DOCUMENTSTATUS"
order: 1136
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ddf8f0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-737 ADEMPIERE__PA_DOCUMENTSTATUS

|  |  |
|---|---|
| ID | TR-737 |
| Input | `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUS` (from [ADEMPIERE.PA_DOCUMENTSTATUS](../../source/tables/adempiere.pa_documentstatus.md)) |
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
| CON-1587 | `silver_ADEMPIERE.PA_DOCUMENTSTATUS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `PA_DOCUMENTSTATUS_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2430 | `silver_ADEMPIERE.PA_DOCUMENTSTATUS` has one row per `PA_DOCUMENTSTATUS_ID`. | unique: not run |
| CON-5496 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-5497 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5498 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-5499 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5500 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-5501 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5502 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-5503 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`NAME_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-5504 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`NAME_PRINTFONT_ID` references ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID". | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID": not run |
| CON-5505 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`NUMBER_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-5506 | `ADEMPIERE__PA_DOCUMENTSTATUS`.`NUMBER_PRINTFONT_ID` references ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID". | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DOCUMENTSTATUS_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_DOCUMENTSTATUS` — [model page](../../target/silver/tables/adempiere__pa_documentstatus.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_documentstatus-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
