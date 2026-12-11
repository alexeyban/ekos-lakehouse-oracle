---
title: "TR-085 ADEMPIERE__AD_ORGINFO"
order: 484
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7d8386
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-085 ADEMPIERE__AD_ORGINFO

|  |  |
|---|---|
| ID | TR-085 |
| Input | `bronze_idem_ADEMPIERE.AD_ORGINFO` (from [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md)) |
| Output | `silver_ADEMPIERE.AD_ORGINFO` — [model page](../../target/silver/tables/adempiere__ad_orginfo.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ORGINFO`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `EMAIL` = `EMAIL` masked by a keyed hash.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_ORG_ID`, `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_LOCATION_ID`, `DUNS`, `TAXID`, `PA_GOAL_ID`, `SUPERVISOR_ID`, `PARENT_ORG_ID` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1784 | `silver_ADEMPIERE.AD_ORGINFO` has one row per `AD_ORG_ID`. | unique: not run |
| CON-2815 | `ADEMPIERE__AD_ORGINFO`.`AD_ORGTYPE_ID` references ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID". | relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID": not run |
| CON-2816 | `ADEMPIERE__AD_ORGINFO`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2817 | `ADEMPIERE__AD_ORGINFO`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |
| CON-2818 | `ADEMPIERE__AD_ORGINFO`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-2819 | `ADEMPIERE__AD_ORGINFO`.`DROPSHIP_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-2820 | `ADEMPIERE__AD_ORGINFO`.`LOGO_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-2821 | `ADEMPIERE__AD_ORGINFO`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-2822 | `ADEMPIERE__AD_ORGINFO`.`PARENT_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2823 | `ADEMPIERE__AD_ORGINFO`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2824 | `ADEMPIERE__AD_ORGINFO`.`TRANSFERBANK_ID` references ADEMPIERE__C_BANK."C_BANK_ID". | relationships → ADEMPIERE__C_BANK."C_BANK_ID": not run |
| CON-2825 | `ADEMPIERE__AD_ORGINFO`.`TRANSFERCASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-938 | `silver_ADEMPIERE.AD_ORGINFO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DUNS`, `ISACTIVE`, `TAXID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |

## Error handling

- No row is dropped by a filter.
- Masked columns: `EMAIL` (the source value is not stored).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ORGINFO` — [model page](../../target/silver/tables/adempiere__ad_orginfo.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_orginfo-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
