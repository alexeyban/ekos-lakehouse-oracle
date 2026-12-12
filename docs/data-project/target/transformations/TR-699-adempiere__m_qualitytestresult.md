---
title: "TR-699 ADEMPIERE__M_QUALITYTESTRESULT"
order: 1098
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.bf8876
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-699 ADEMPIERE__M_QUALITYTESTRESULT

How `silver_ADEMPIERE.M_QUALITYTESTRESULT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-699 |
| Input | `bronze_idem_ADEMPIERE.M_QUALITYTESTRESULT` (from [ADEMPIERE.M_QUALITYTESTRESULT](../../source/data-model/m/m_qualitytestresult.md)) |
| Output | `silver_ADEMPIERE.M_QUALITYTESTRESULT` — [model page](../../target/silver/tables/adempiere__m_qualitytestresult.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_QUALITYTESTRESULT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_QUALITYTESTRESULT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_QUALITYTESTRESULT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISQCPASS` = computed as `CASE "ISQCPASS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_QUALITYTESTRESULT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_ATTRIBUTESETINSTANCE_ID`, `M_QUALITYTEST_ID`, `RESULT`, `M_QUALITYTESTRESULT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2090 | `silver_ADEMPIERE.M_QUALITYTESTRESULT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISQCPASS`, `M_ATTRIBUTESETINSTANCE_ID`, `M_QUALITYTESTRESULT_ID`, `M_QUALITYTEST_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2933 | `silver_ADEMPIERE.M_QUALITYTESTRESULT` has one row per `M_QUALITYTESTRESULT_ID`. | unique: not run |
| CON-5891 | `ADEMPIERE__M_QUALITYTESTRESULT`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5892 | `ADEMPIERE__M_QUALITYTESTRESULT`.`M_QUALITYTEST_ID` references ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID". | relationships → ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_QUALITYTESTRESULT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_QUALITYTESTRESULT` — [model page](../../target/silver/tables/adempiere__m_qualitytestresult.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_qualitytestresult-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
