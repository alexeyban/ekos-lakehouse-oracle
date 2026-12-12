---
title: "TR-652 ADEMPIERE__M_LOCATOR"
order: 1051
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.46e1c7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-652 ADEMPIERE__M_LOCATOR

How `silver_ADEMPIERE.M_LOCATOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-652 |
| Input | `bronze_idem_ADEMPIERE.M_LOCATOR` (from [ADEMPIERE.M_LOCATOR](../../source/data-model/m/m_locator.md)) |
| Output | `silver_ADEMPIERE.M_LOCATOR` — [model page](../../target/silver/tables/adempiere__m_locator.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_LOCATOR`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_LOCATOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `M_WAREHOUSE_ID`, `PRIORITYNO`, `X`, `Y` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2043 | `silver_ADEMPIERE.M_LOCATOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `M_LOCATOR_ID`, `M_WAREHOUSE_ID`, `PRIORITYNO`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-2886 | `silver_ADEMPIERE.M_LOCATOR` has one row per `M_LOCATOR_ID`. | unique: not run |
| CON-5653 | `ADEMPIERE__M_LOCATOR`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5654 | `ADEMPIERE__M_LOCATOR`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5655 | `ADEMPIERE__M_LOCATOR`.`M_LOCATORTYPE_ID` references ADEMPIERE__M_LOCATORTYPE."M_LOCATORTYPE_ID". | relationships → ADEMPIERE__M_LOCATORTYPE."M_LOCATORTYPE_ID": not run |
| CON-5656 | `ADEMPIERE__M_LOCATOR`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_LOCATOR` — [model page](../../target/silver/tables/adempiere__m_locator.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_locator-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
