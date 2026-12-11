---
title: "TR-608 ADEMPIERE__M_ATTRIBUTEINSTANCELINE"
order: 1007
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f9e1a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-608 ADEMPIERE__M_ATTRIBUTEINSTANCELINE

|  |  |
|---|---|
| ID | TR-608 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` (from [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../source/tables/adempiere.m_attributeinstanceline.md)) |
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
| CON-1458 | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `M_ATTRIBUTEINSTANCELINE_ID`, `M_ATTRIBUTEINSTANCELINE_UU`, `M_ATTRIBUTEINSTANCE_UU`, `M_ATTRIBUTEVALUE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2301 | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` has one row per `M_ATTRIBUTEINSTANCELINE_ID`. | unique: not run |
| CON-4929 | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4930 | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4931 | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4932 | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE`.`M_ATTRIBUTEINSTANCE_UU` references ADEMPIERE__M_ATTRIBUTEINSTANCE."M_ATTRIBUTEINSTANCE_UU". | relationships → ADEMPIERE__M_ATTRIBUTEINSTANCE."M_ATTRIBUTEINSTANCE_UU": not run |
| CON-4933 | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE`.`M_ATTRIBUTEVALUE_ID` references ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID". | relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID": not run |
| CON-4934 | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_ATTRIBUTEINSTANCELINE_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` — [model page](../../target/silver/tables/adempiere__m_attributeinstanceline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_attributeinstanceline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
