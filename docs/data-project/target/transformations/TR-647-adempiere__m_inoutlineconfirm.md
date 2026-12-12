---
title: "TR-647 ADEMPIERE__M_INOUTLINECONFIRM"
order: 1046
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.aae41c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-647 ADEMPIERE__M_INOUTLINECONFIRM

How `silver_ADEMPIERE.M_INOUTLINECONFIRM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-647 |
| Input | `bronze_idem_ADEMPIERE.M_INOUTLINECONFIRM` (from [ADEMPIERE.M_INOUTLINECONFIRM](../../source/data-model/m/m_inoutlineconfirm.md)) |
| Output | `silver_ADEMPIERE.M_INOUTLINECONFIRM` — [model page](../../target/silver/tables/adempiere__m_inoutlineconfirm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INOUTLINECONFIRM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_INOUTLINECONFIRM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_INOUTLINECONFIRM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_INOUTLINECONFIRM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_INOUTCONFIRM_ID`, `M_INOUTLINE_ID`, `TARGETQTY`, `CONFIRMEDQTY`, `DESCRIPTION` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2038 | `silver_ADEMPIERE.M_INOUTLINECONFIRM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIRMEDQTY`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_INOUTCONFIRM_ID`, `M_INOUTLINECONFIRM_ID`, `M_INOUTLINE_ID`, `PROCESSED`, `TARGETQTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2881 | `silver_ADEMPIERE.M_INOUTLINECONFIRM` has one row per `M_INOUTLINECONFIRM_ID`. | unique: not run |
| CON-5626 | `ADEMPIERE__M_INOUTLINECONFIRM`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-5627 | `ADEMPIERE__M_INOUTLINECONFIRM`.`M_INOUTCONFIRM_ID` references ADEMPIERE__M_INOUTCONFIRM."M_INOUTCONFIRM_ID". | relationships → ADEMPIERE__M_INOUTCONFIRM."M_INOUTCONFIRM_ID": not run |
| CON-5628 | `ADEMPIERE__M_INOUTLINECONFIRM`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5629 | `ADEMPIERE__M_INOUTLINECONFIRM`.`M_INVENTORYLINE_ID` references ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID". | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_INOUTLINECONFIRM_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_INOUTLINECONFIRM` — [model page](../../target/silver/tables/adempiere__m_inoutlineconfirm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_inoutlineconfirm-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
