---
title: "TR-614 ADEMPIERE__M_ATTRIBUTEVALUE"
order: 1013
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.376325
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-614 ADEMPIERE__M_ATTRIBUTEVALUE

How `silver_ADEMPIERE.M_ATTRIBUTEVALUE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-614 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTEVALUE` (from [ADEMPIERE.M_ATTRIBUTEVALUE](../../source/data-model/m/m_attributevalue.md)) |
| Output | `silver_ADEMPIERE.M_ATTRIBUTEVALUE` — [model page](../../target/silver/tables/adempiere__m_attributevalue.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_ATTRIBUTEVALUE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_ATTRIBUTEVALUE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_ATTRIBUTEVALUE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_ATTRIBUTEVALUE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_ATTRIBUTE_ID`, `VALUE`, `NAME`, `DESCRIPTION`, `M_ATTRIBUTEVALUE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2005 | `silver_ADEMPIERE.M_ATTRIBUTEVALUE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_ATTRIBUTEVALUE_ID`, `M_ATTRIBUTE_ID`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2848 | `silver_ADEMPIERE.M_ATTRIBUTEVALUE` has one row per `M_ATTRIBUTEVALUE_ID`. | unique: not run |
| CON-5484 | `ADEMPIERE__M_ATTRIBUTEVALUE`.`M_ATTRIBUTE_ID` references ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID". | relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_ATTRIBUTEVALUE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTEVALUE` — [model page](../../target/silver/tables/adempiere__m_attributevalue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_attributevalue-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
