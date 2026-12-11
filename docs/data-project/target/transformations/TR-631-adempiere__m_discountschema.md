---
title: "TR-631 ADEMPIERE__M_DISCOUNTSCHEMA"
order: 1030
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.da95fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-631 ADEMPIERE__M_DISCOUNTSCHEMA

|  |  |
|---|---|
| ID | TR-631 |
| Input | `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMA` (from [ADEMPIERE.M_DISCOUNTSCHEMA](../../source/tables/adempiere.m_discountschema.md)) |
| Output | `silver_ADEMPIERE.M_DISCOUNTSCHEMA` — [model page](../../target/silver/tables/adempiere__m_discountschema.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMA`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_DISCOUNTSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_DISCOUNTSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISQUANTITYBASED` = computed as `CASE "ISQUANTITYBASED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISBPARTNERFLATDISCOUNT` = computed as `CASE "ISBPARTNERFLATDISCOUNT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `M_DISCOUNTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `VALIDFROM`, `DISCOUNTTYPE`, `SCRIPT` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-383 | `ADEMPIERE__M_DISCOUNTSCHEMA`.`CUMULATIVELEVEL`: accepted_values ['L'] (from application code). | accepted_values ['L']: not run |
| BR-384 | `ADEMPIERE__M_DISCOUNTSCHEMA`.`DISCOUNTTYPE`: accepted_values ['B', 'F', 'P', 'S'] (from application code). | accepted_values ['B', 'F', 'P', 'S']: not run |
| CON-1481 | `silver_ADEMPIERE.M_DISCOUNTSCHEMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DISCOUNTTYPE`, `ISACTIVE`, `ISBPARTNERFLATDISCOUNT`, `ISQUANTITYBASED`, `M_DISCOUNTSCHEMA_ID`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (13 columns): not run 13 |
| CON-2324 | `silver_ADEMPIERE.M_DISCOUNTSCHEMA` has one row per `M_DISCOUNTSCHEMA_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_DISCOUNTSCHEMA_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_DISCOUNTSCHEMA` — [model page](../../target/silver/tables/adempiere__m_discountschema.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_discountschema-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
