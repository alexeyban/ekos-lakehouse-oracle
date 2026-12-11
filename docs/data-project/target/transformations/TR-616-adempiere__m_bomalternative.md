---
title: "TR-616 ADEMPIERE__M_BOMALTERNATIVE"
order: 1015
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3f070f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-616 ADEMPIERE__M_BOMALTERNATIVE

|  |  |
|---|---|
| ID | TR-616 |
| Input | `bronze_idem_ADEMPIERE.M_BOMALTERNATIVE` (from [ADEMPIERE.M_BOMALTERNATIVE](../../source/tables/adempiere.m_bomalternative.md)) |
| Output | `silver_ADEMPIERE.M_BOMALTERNATIVE` — [model page](../../target/silver/tables/adempiere__m_bomalternative.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_BOMALTERNATIVE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_BOMALTERNATIVE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_BOMALTERNATIVE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_BOMALTERNATIVE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `M_PRODUCT_ID`, `M_BOMALTERNATIVE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1466 | `silver_ADEMPIERE.M_BOMALTERNATIVE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_BOMALTERNATIVE_ID`, `M_PRODUCT_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2309 | `silver_ADEMPIERE.M_BOMALTERNATIVE` has one row per `M_BOMALTERNATIVE_ID`. | unique: not run |
| CON-4946 | `ADEMPIERE__M_BOMALTERNATIVE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_BOMALTERNATIVE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_BOMALTERNATIVE` — [model page](../../target/silver/tables/adempiere__m_bomalternative.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_bomalternative-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
