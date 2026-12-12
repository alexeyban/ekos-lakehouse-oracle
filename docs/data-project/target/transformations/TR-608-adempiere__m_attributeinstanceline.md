---
title: "TR-608 ADEMPIERE__M_ATTRIBUTEINSTANCELINE"
order: 1007
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.052126
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-608 ADEMPIERE__M_ATTRIBUTEINSTANCELINE

How `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-608 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` (from [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../source/data-model/m/m_attributeinstanceline.md)) |
| Output | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` — [model page](../../target/silver/tables/adempiere__m_attributeinstanceline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCELINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_ATTRIBUTEINSTANCELINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_ATTRIBUTEINSTANCELINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `LINE`, `M_ATTRIBUTEINSTANCELINE_ID`, `M_ATTRIBUTEINSTANCELINE_UU`, `M_ATTRIBUTEINSTANCE_UU`, `M_ATTRIBUTEVALUE_ID`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1999 | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `M_ATTRIBUTEINSTANCELINE_ID`, `M_ATTRIBUTEINSTANCELINE_UU`, `M_ATTRIBUTEINSTANCE_UU`, `M_ATTRIBUTEVALUE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2842 | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` has one row per `M_ATTRIBUTEINSTANCELINE_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__M_ATTRIBUTEINSTANCELINE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATEDBY`, `M_ATTRIBUTEINSTANCE_UU`, `M_ATTRIBUTEVALUE_ID`, `UPDATEDBY` (CON-5470 to CON-5475; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_ATTRIBUTEINSTANCELINE_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` — [model page](../../target/silver/tables/adempiere__m_attributeinstanceline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_attributeinstanceline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
