---
title: "TR-642 ADEMPIERE__M_FREIGHT"
order: 1041
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.1d35f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-642 ADEMPIERE__M_FREIGHT

|  |  |
|---|---|
| ID | TR-642 |
| Input | `bronze_idem_ADEMPIERE.M_FREIGHT` (from [ADEMPIERE.M_FREIGHT](../../source/tables/adempiere.m_freight.md)) |
| Output | `silver_ADEMPIERE.M_FREIGHT` — [model page](../../target/silver/tables/adempiere__m_freight.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_FREIGHT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_FREIGHT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_FREIGHT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_FREIGHT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_SHIPPER_ID`, `M_FREIGHTCATEGORY_ID`, `VALIDFROM`, `C_COUNTRY_ID`, `TO_COUNTRY_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1492 | `silver_ADEMPIERE.M_FREIGHT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `FREIGHTAMT`, `ISACTIVE`, `M_FREIGHTCATEGORY_ID`, `M_FREIGHT_ID`, `M_SHIPPER_ID`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (13 columns): not run 13 |
| CON-2335 | `silver_ADEMPIERE.M_FREIGHT` has one row per `M_FREIGHT_ID`. | unique: not run |
| CON-5030 | `ADEMPIERE__M_FREIGHT`.`C_COUNTRY_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |
| CON-5031 | `ADEMPIERE__M_FREIGHT`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5032 | `ADEMPIERE__M_FREIGHT`.`C_REGION_ID` references ADEMPIERE__C_REGION."C_REGION_ID". | relationships → ADEMPIERE__C_REGION."C_REGION_ID": not run |
| CON-5033 | `ADEMPIERE__M_FREIGHT`.`M_FREIGHTCATEGORY_ID` references ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID". | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID": not run |
| CON-5034 | `ADEMPIERE__M_FREIGHT`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-5035 | `ADEMPIERE__M_FREIGHT`.`TO_COUNTRY_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |
| CON-5036 | `ADEMPIERE__M_FREIGHT`.`TO_REGION_ID` references ADEMPIERE__C_REGION."C_REGION_ID". | relationships → ADEMPIERE__C_REGION."C_REGION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_FREIGHT_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_FREIGHT` — [model page](../../target/silver/tables/adempiere__m_freight.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_freight-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
