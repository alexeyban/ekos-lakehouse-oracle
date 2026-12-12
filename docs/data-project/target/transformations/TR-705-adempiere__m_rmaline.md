---
title: "TR-705 ADEMPIERE__M_RMALINE"
order: 1104
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f66183
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-705 ADEMPIERE__M_RMALINE

How `silver_ADEMPIERE.M_RMALINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-705 |
| Input | `bronze_idem_ADEMPIERE.M_RMALINE` (from [ADEMPIERE.M_RMALINE](../../source/data-model/m/m_rmaline.md)) |
| Output | `silver_ADEMPIERE.M_RMALINE` — [model page](../../target/silver/tables/adempiere__m_rmaline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_RMALINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_RMALINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_RMA_ID`, `M_INOUTLINE_ID`, `QTY`, `DESCRIPTION`, `AMT` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2096 | `silver_ADEMPIERE.M_RMALINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAX_ID`, `ISACTIVE`, `LINE`, `M_RMALINE_ID`, `M_RMA_ID`, `PROCESSED`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2939 | `silver_ADEMPIERE.M_RMALINE` has one row per `M_RMALINE_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__M_RMALINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID" on `C_CHARGE_ID`, `C_TAX_ID`, `M_INOUTLINE_ID`, `M_PRODUCT_ID`, `M_RMA_ID`, `REF_RMALINE_ID` (CON-5918 to CON-5923; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_RMALINE` — [model page](../../target/silver/tables/adempiere__m_rmaline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_rmaline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
