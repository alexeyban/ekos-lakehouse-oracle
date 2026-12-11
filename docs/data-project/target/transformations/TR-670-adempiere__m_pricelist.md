---
title: "TR-670 ADEMPIERE__M_PRICELIST"
order: 1069
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.baff1c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-670 ADEMPIERE__M_PRICELIST

|  |  |
|---|---|
| ID | TR-670 |
| Input | `bronze_idem_ADEMPIERE.M_PRICELIST` (from [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md)) |
| Output | `silver_ADEMPIERE.M_PRICELIST` — [model page](../../target/silver/tables/adempiere__m_pricelist.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRICELIST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRICELIST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRICELIST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSOPRICELIST` = computed as `CASE "ISSOPRICELIST" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ENFORCEPRICELIMIT` = computed as `CASE "ENFORCEPRICELIMIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISMANDATORY` = computed as `CASE "ISMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISPRESENTFORPRODUCT` = computed as `CASE "ISPRESENTFORPRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `M_PRICELIST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `BASEPRICELIST_ID`, `C_CURRENCY_ID`, `PRICEPRECISION` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1520 | `silver_ADEMPIERE.M_PRICELIST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `ENFORCEPRICELIMIT`, `ISACTIVE`, `ISDEFAULT`, `ISSOPRICELIST`, `ISTAXINCLUDED`, `M_PRICELIST_ID`, `NAME`, `PRICEPRECISION`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2363 | `silver_ADEMPIERE.M_PRICELIST` has one row per `M_PRICELIST_ID`. | unique: not run |
| CON-5193 | `ADEMPIERE__M_PRICELIST`.`BASEPRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-5194 | `ADEMPIERE__M_PRICELIST`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRICELIST_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRICELIST` — [model page](../../target/silver/tables/adempiere__m_pricelist.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_pricelist-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
