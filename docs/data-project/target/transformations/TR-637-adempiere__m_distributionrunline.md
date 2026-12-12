---
title: "TR-637 ADEMPIERE__M_DISTRIBUTIONRUNLINE"
order: 1036
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2fb41a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-637 ADEMPIERE__M_DISTRIBUTIONRUNLINE

How `silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-637 |
| Input | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONRUNLINE` (from [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../../source/data-model/m/m_distributionrunline.md)) |
| Output | `silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE` — [model page](../../target/silver/tables/adempiere__m_distributionrunline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DISTRIBUTIONRUNLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_DISTRIBUTIONRUNLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_DISTRIBUTIONRUN_ID`, `LINE`, `DESCRIPTION`, `M_DISTRIBUTIONLIST_ID`, `M_PRODUCT_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2028 | `silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `MINQTY`, `M_DISTRIBUTIONLIST_ID`, `M_DISTRIBUTIONRUNLINE_ID`, `M_DISTRIBUTIONRUN_ID`, `M_PRODUCT_ID`, `TOTALQTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2871 | `silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE` has one row per `M_DISTRIBUTIONRUNLINE_ID`. | unique: not run |
| CON-5556 | `ADEMPIERE__M_DISTRIBUTIONRUNLINE`.`M_DISTRIBUTIONLIST_ID` references ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID". | relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID": not run |
| CON-5557 | `ADEMPIERE__M_DISTRIBUTIONRUNLINE`.`M_DISTRIBUTIONRUN_ID` references ADEMPIERE__M_DISTRIBUTIONRUN."M_DISTRIBUTIONRUN_ID". | relationships → ADEMPIERE__M_DISTRIBUTIONRUN."M_DISTRIBUTIONRUN_ID": not run |
| CON-5558 | `ADEMPIERE__M_DISTRIBUTIONRUNLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE` — [model page](../../target/silver/tables/adempiere__m_distributionrunline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_distributionrunline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
