---
title: "TR-693 ADEMPIERE__M_PROMOTIONGROUP"
order: 1092
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c2b66a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-693 ADEMPIERE__M_PROMOTIONGROUP

|  |  |
|---|---|
| ID | TR-693 |
| Input | `bronze_idem_ADEMPIERE.M_PROMOTIONGROUP` (from [ADEMPIERE.M_PROMOTIONGROUP](../../source/tables/adempiere.m_promotiongroup.md)) |
| Output | `silver_ADEMPIERE.M_PROMOTIONGROUP` — [model page](../../target/silver/tables/adempiere__m_promotiongroup.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PROMOTIONGROUP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PROMOTIONGROUP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PROMOTIONGROUP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `M_PROMOTIONGROUP_ID`, `NAME`, `UPDATED`, `UPDATEDBY`, `M_PROMOTIONGROUP_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1543 | `silver_ADEMPIERE.M_PROMOTIONGROUP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PROMOTIONGROUP_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2386 | `silver_ADEMPIERE.M_PROMOTIONGROUP` has one row per `M_PROMOTIONGROUP_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PROMOTIONGROUP_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PROMOTIONGROUP` — [model page](../../target/silver/tables/adempiere__m_promotiongroup.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_promotiongroup-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
