---
title: "TR-476 ADEMPIERE__C_POSKEY"
order: 875
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.be4d4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-476 ADEMPIERE__C_POSKEY

|  |  |
|---|---|
| ID | TR-476 |
| Input | `bronze_idem_ADEMPIERE.C_POSKEY` (from [ADEMPIERE.C_POSKEY](../../source/tables/adempiere.c_poskey.md)) |
| Output | `silver_ADEMPIERE.C_POSKEY` — [model page](../../target/silver/tables/adempiere__c_poskey.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_POSKEY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_POSKEY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_POSKEY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_POSKEY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_POSKEYLAYOUT_ID`, `SEQNO`, `M_PRODUCT_ID` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1328 | `silver_ADEMPIERE.C_POSKEY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_POSKEYLAYOUT_ID`, `C_POSKEY_ID`, `ISACTIVE`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2172 | `silver_ADEMPIERE.C_POSKEY` has one row per `C_POSKEY_ID`. | unique: not run |
| CON-4396 | `ADEMPIERE__C_POSKEY`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-4397 | `ADEMPIERE__C_POSKEY`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-4398 | `ADEMPIERE__C_POSKEY`.`AD_PRINTFONT_ID` references ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID". | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID": not run |
| CON-4399 | `ADEMPIERE__C_POSKEY`.`C_POSKEYLAYOUT_ID` references ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID". | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID": not run |
| CON-4400 | `ADEMPIERE__C_POSKEY`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4401 | `ADEMPIERE__C_POSKEY`.`SUBKEYLAYOUT_ID` references ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID". | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_POSKEY_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_POSKEY` — [model page](../../target/silver/tables/adempiere__c_poskey.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_poskey-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
