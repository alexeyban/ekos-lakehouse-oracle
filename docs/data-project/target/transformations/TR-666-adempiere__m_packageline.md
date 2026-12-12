---
title: "TR-666 ADEMPIERE__M_PACKAGELINE"
order: 1065
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fd3ab4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-666 ADEMPIERE__M_PACKAGELINE

How `silver_ADEMPIERE.M_PACKAGELINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-666 |
| Input | `bronze_idem_ADEMPIERE.M_PACKAGELINE` (from [ADEMPIERE.M_PACKAGELINE](../../source/data-model/m/m_packageline.md)) |
| Output | `silver_ADEMPIERE.M_PACKAGELINE` — [model page](../../target/silver/tables/adempiere__m_packageline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PACKAGELINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PACKAGELINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PACKAGELINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PACKAGELINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_PACKAGE_ID`, `M_INOUTLINE_ID`, `QTY`, `DESCRIPTION`, `M_PACKAGELINE_UU` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2057 | `silver_ADEMPIERE.M_PACKAGELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_INOUTLINE_ID`, `M_PACKAGELINE_ID`, `M_PACKAGE_ID`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2900 | `silver_ADEMPIERE.M_PACKAGELINE` has one row per `M_PACKAGELINE_ID`. | unique: not run |
| CON-5725 | `ADEMPIERE__M_PACKAGELINE`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5726 | `ADEMPIERE__M_PACKAGELINE`.`M_PACKAGEMPS_ID` references ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID". | relationships → ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID": not run |
| CON-5727 | `ADEMPIERE__M_PACKAGELINE`.`M_PACKAGE_ID` references ADEMPIERE__M_PACKAGE."M_PACKAGE_ID". | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID": not run |
| CON-5728 | `ADEMPIERE__M_PACKAGELINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PACKAGELINE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PACKAGELINE` — [model page](../../target/silver/tables/adempiere__m_packageline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_packageline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
