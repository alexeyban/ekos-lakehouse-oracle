---
title: "TR-662 ADEMPIERE__M_MOVEMENTLINECONFIRM"
order: 1061
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ab9afe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-662 ADEMPIERE__M_MOVEMENTLINECONFIRM

How `silver_ADEMPIERE.M_MOVEMENTLINECONFIRM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-662 |
| Input | `bronze_idem_ADEMPIERE.M_MOVEMENTLINECONFIRM` (from [ADEMPIERE.M_MOVEMENTLINECONFIRM](../../source/data-model/m/m_movementlineconfirm.md)) |
| Output | `silver_ADEMPIERE.M_MOVEMENTLINECONFIRM` — [model page](../../target/silver/tables/adempiere__m_movementlineconfirm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MOVEMENTLINECONFIRM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_MOVEMENTLINECONFIRM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_MOVEMENTLINECONFIRM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_MOVEMENTLINECONFIRM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_MOVEMENTCONFIRM_ID`, `M_MOVEMENTLINE_ID`, `DESCRIPTION`, `TARGETQTY`, `CONFIRMEDQTY` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2053 | `silver_ADEMPIERE.M_MOVEMENTLINECONFIRM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIRMEDQTY`, `CREATED`, `CREATEDBY`, `DIFFERENCEQTY`, `ISACTIVE`, `M_MOVEMENTCONFIRM_ID`, `M_MOVEMENTLINECONFIRM_ID`, `M_MOVEMENTLINE_ID`, `PROCESSED`, `SCRAPPEDQTY`, `TARGETQTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2896 | `silver_ADEMPIERE.M_MOVEMENTLINECONFIRM` has one row per `M_MOVEMENTLINECONFIRM_ID`. | unique: not run |
| CON-5706 | `ADEMPIERE__M_MOVEMENTLINECONFIRM`.`M_INVENTORYLINE_ID` references ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID". | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID": not run |
| CON-5707 | `ADEMPIERE__M_MOVEMENTLINECONFIRM`.`M_MOVEMENTCONFIRM_ID` references ADEMPIERE__M_MOVEMENTCONFIRM."M_MOVEMENTCONFIRM_ID". | relationships → ADEMPIERE__M_MOVEMENTCONFIRM."M_MOVEMENTCONFIRM_ID": not run |
| CON-5708 | `ADEMPIERE__M_MOVEMENTLINECONFIRM`.`M_MOVEMENTLINE_ID` references ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID". | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_MOVEMENTLINECONFIRM_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_MOVEMENTLINECONFIRM` — [model page](../../target/silver/tables/adempiere__m_movementlineconfirm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_movementlineconfirm-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
