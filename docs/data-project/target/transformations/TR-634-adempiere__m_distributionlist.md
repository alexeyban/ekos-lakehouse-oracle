---
title: "TR-634 ADEMPIERE__M_DISTRIBUTIONLIST"
order: 1033
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6f023a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-634 ADEMPIERE__M_DISTRIBUTIONLIST

How `silver_ADEMPIERE.M_DISTRIBUTIONLIST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-634 |
| Input | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONLIST` (from [ADEMPIERE.M_DISTRIBUTIONLIST](../../source/data-model/m/m_distributionlist.md)) |
| Output | `silver_ADEMPIERE.M_DISTRIBUTIONLIST` — [model page](../../target/silver/tables/adempiere__m_distributionlist.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DISTRIBUTIONLIST`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_DISTRIBUTIONLIST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `RATIOTOTAL`, `M_DISTRIBUTIONLIST_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2025 | `silver_ADEMPIERE.M_DISTRIBUTIONLIST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_DISTRIBUTIONLIST_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2868 | `silver_ADEMPIERE.M_DISTRIBUTIONLIST` has one row per `M_DISTRIBUTIONLIST_ID`. | unique: not run |

## Error handling

- No row is dropped by a filter.
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_DISTRIBUTIONLIST` — [model page](../../target/silver/tables/adempiere__m_distributionlist.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_distributionlist-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
