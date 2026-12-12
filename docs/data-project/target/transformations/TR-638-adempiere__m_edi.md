---
title: "TR-638 ADEMPIERE__M_EDI"
order: 1037
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f271ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-638 ADEMPIERE__M_EDI

How `silver_ADEMPIERE.M_EDI` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-638 |
| Input | `bronze_idem_ADEMPIERE.M_EDI` (from [ADEMPIERE.M_EDI](../../source/data-model/m/m_edi.md)) |
| Output | `silver_ADEMPIERE.M_EDI` — [model page](../../target/silver/tables/adempiere__m_edi.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_EDI`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_EDI_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_EDI_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_EDI_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BP_EDI_ID`, `DOCUMENTNO`, `LINE`, `TRXTYPE`, `EDISTATUS` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2029 | `silver_ADEMPIERE.M_EDI`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BP_EDI_ID`, `DOCUMENTNO`, `EDISTATUS`, `ISACTIVE`, `LINE`, `M_EDI_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PROCESSED`, `REQUEST_QTY`, `REQUEST_SHIPDATE`, `TRXSENT`, `TRXTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-2872 | `silver_ADEMPIERE.M_EDI` has one row per `M_EDI_ID`. | unique: not run |
| CON-5559 | `ADEMPIERE__M_EDI`.`C_BP_EDI_ID` references ADEMPIERE__C_BP_EDI."C_BP_EDI_ID". | relationships → ADEMPIERE__C_BP_EDI."C_BP_EDI_ID": not run |
| CON-5560 | `ADEMPIERE__M_EDI`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5561 | `ADEMPIERE__M_EDI`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_EDI_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_EDI` — [model page](../../target/silver/tables/adempiere__m_edi.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_edi-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
