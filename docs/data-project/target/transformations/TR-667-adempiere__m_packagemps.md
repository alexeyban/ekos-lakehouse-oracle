---
title: "TR-667 ADEMPIERE__M_PACKAGEMPS"
order: 1066
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f37e8e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-667 ADEMPIERE__M_PACKAGEMPS

How `silver_ADEMPIERE.M_PACKAGEMPS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-667 |
| Input | `bronze_idem_ADEMPIERE.M_PACKAGEMPS` (from [ADEMPIERE.M_PACKAGEMPS](../../source/data-model/m/m_packagemps.md)) |
| Output | `silver_ADEMPIERE.M_PACKAGEMPS` — [model page](../../target/silver/tables/adempiere__m_packagemps.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PACKAGEMPS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PACKAGEMPS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PACKAGEMPS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_UOM_LENGTH_ID`, `C_UOM_WEIGHT_ID`, `CREATED`, `CREATEDBY`, `CREATEFROM`, `DESCRIPTION`, `HEIGHT`, `LENGTH`, `M_PACKAGE_ID`, `M_PACKAGEMPS_ID` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2058 | `silver_ADEMPIERE.M_PACKAGEMPS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PACKAGEMPS_ID`, `M_PACKAGE_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2901 | `silver_ADEMPIERE.M_PACKAGEMPS` has one row per `M_PACKAGEMPS_ID`. | unique: not run |
| CON-5729 | `ADEMPIERE__M_PACKAGEMPS`.`C_UOM_LENGTH_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5730 | `ADEMPIERE__M_PACKAGEMPS`.`C_UOM_WEIGHT_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5731 | `ADEMPIERE__M_PACKAGEMPS`.`M_PACKAGE_ID` references ADEMPIERE__M_PACKAGE."M_PACKAGE_ID". | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PACKAGEMPS_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PACKAGEMPS` — [model page](../../target/silver/tables/adempiere__m_packagemps.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_packagemps-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
