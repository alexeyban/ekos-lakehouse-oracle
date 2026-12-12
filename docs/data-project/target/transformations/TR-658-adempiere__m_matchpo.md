---
title: "TR-658 ADEMPIERE__M_MATCHPO"
order: 1057
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.60fb18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-658 ADEMPIERE__M_MATCHPO

How `silver_ADEMPIERE.M_MATCHPO` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-658 |
| Input | `bronze_idem_ADEMPIERE.M_MATCHPO` (from [ADEMPIERE.M_MATCHPO](../../source/data-model/m/m_matchpo.md)) |
| Output | `silver_ADEMPIERE.M_MATCHPO` — [model page](../../target/silver/tables/adempiere__m_matchpo.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MATCHPO`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_MATCHPO_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_MATCHPO_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `M_MATCHPO_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_ORDERLINE_ID`, `M_PRODUCT_ID`, `M_INOUTLINE_ID`, `C_INVOICELINE_ID`, `DATETRX` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2049 | `silver_ADEMPIERE.M_MATCHPO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ORDERLINE_ID`, `DATETRX`, `ISACTIVE`, `M_MATCHPO_ID`, `POSTED`, `PROCESSED`, `PROCESSING`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2892 | `silver_ADEMPIERE.M_MATCHPO` has one row per `M_MATCHPO_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__M_MATCHPO`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" on `C_INVOICELINE_ID`, `C_ORDERLINE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUTLINE_ID`, `M_PRODUCT_ID`, `REF_MATCHPO_ID`, `REVERSAL_ID` (CON-5671 to CON-5677; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_MATCHPO_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_MATCHPO` — [model page](../../target/silver/tables/adempiere__m_matchpo.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_matchpo-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
