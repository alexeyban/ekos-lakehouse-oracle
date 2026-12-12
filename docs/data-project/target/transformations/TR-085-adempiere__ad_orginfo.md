---
title: "TR-085 ADEMPIERE__AD_ORGINFO"
order: 484
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.be1e6a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-085 ADEMPIERE__AD_ORGINFO

How `silver_ADEMPIERE.AD_ORGINFO` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-085 |
| Input | `bronze_idem_ADEMPIERE.AD_ORGINFO` (from [ADEMPIERE.AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md)) |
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
| CON-1479 | `silver_ADEMPIERE.AD_ORGINFO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DUNS`, `ISACTIVE`, `TAXID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2325 | `silver_ADEMPIERE.AD_ORGINFO` has one row per `AD_ORG_ID`. | unique: not run |

- **11 foreign key rules** of one kind, like `ADEMPIERE__AD_ORGINFO`.`AD_ORGTYPE_ID` references ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID" on `AD_ORGTYPE_ID`, `AD_ORG_ID`, `C_CALENDAR_ID`, `C_LOCATION_ID`, `DROPSHIP_WAREHOUSE_ID`, `LOGO_ID`, `M_WAREHOUSE_ID`, `PARENT_ORG_ID`, `SUPERVISOR_ID`, `TRANSFERBANK_ID`, `TRANSFERCASHBOOK_ID` (CON-3356 to CON-3366; tests: not run 11).

## Error handling

- No row is dropped by a filter.
- Masked columns: `EMAIL` (the source value is not stored).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ORGINFO` — [model page](../../target/silver/tables/adempiere__ad_orginfo.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_orginfo-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
