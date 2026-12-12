---
title: "TR-635 ADEMPIERE__M_DISTRIBUTIONLISTLINE"
order: 1034
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3eca53
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-635 ADEMPIERE__M_DISTRIBUTIONLISTLINE

How `silver_ADEMPIERE.M_DISTRIBUTIONLISTLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-635 |
| Input | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONLISTLINE` (from [ADEMPIERE.M_DISTRIBUTIONLISTLINE](../../source/data-model/m/m_distributionlistline.md)) |
| Output | `silver_ADEMPIERE.M_DISTRIBUTIONLISTLINE` — [model page](../../target/silver/tables/adempiere__m_distributionlistline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DISTRIBUTIONLISTLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_DISTRIBUTIONLISTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_DISTRIBUTIONLIST_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `MINQTY`, `RATIO` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2026 | `silver_ADEMPIERE.M_DISTRIBUTIONLISTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `ISACTIVE`, `MINQTY`, `M_DISTRIBUTIONLISTLINE_ID`, `M_DISTRIBUTIONLIST_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2869 | `silver_ADEMPIERE.M_DISTRIBUTIONLISTLINE` has one row per `M_DISTRIBUTIONLISTLINE_ID`. | unique: not run |
| CON-5551 | `ADEMPIERE__M_DISTRIBUTIONLISTLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5552 | `ADEMPIERE__M_DISTRIBUTIONLISTLINE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5553 | `ADEMPIERE__M_DISTRIBUTIONLISTLINE`.`M_DISTRIBUTIONLIST_ID` references ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID". | relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID": not run |

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_DISTRIBUTIONLISTLINE` — [model page](../../target/silver/tables/adempiere__m_distributionlistline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_distributionlistline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
