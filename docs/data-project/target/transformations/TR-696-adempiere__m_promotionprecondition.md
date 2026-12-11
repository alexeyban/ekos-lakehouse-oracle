---
title: "TR-696 ADEMPIERE__M_PROMOTIONPRECONDITION"
order: 1095
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c733ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-696 ADEMPIERE__M_PROMOTIONPRECONDITION

|  |  |
|---|---|
| ID | TR-696 |
| Input | `bronze_idem_ADEMPIERE.M_PROMOTIONPRECONDITION` (from [ADEMPIERE.M_PROMOTIONPRECONDITION](../../source/tables/adempiere.m_promotionprecondition.md)) |
| Output | `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` — [model page](../../target/silver/tables/adempiere__m_promotionprecondition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PROMOTIONPRECONDITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PROMOTIONPRECONDITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PROMOTIONPRECONDITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_BP_GROUP_ID`, `C_BPARTNER_ID`, `CREATED`, `CREATEDBY`, `ENDDATE`, `M_PRICELIST_ID`, `M_PROMOTIONPRECONDITION_ID`, `M_PROMOTION_ID`, `M_WAREHOUSE_ID`, `PROMOTIONCODE` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1546 | `silver_ADEMPIERE.M_PROMOTIONPRECONDITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PROMOTIONPRECONDITION_ID`, `M_PROMOTION_ID`, `SEQNO`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2389 | `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` has one row per `M_PROMOTIONPRECONDITION_ID`. | unique: not run |
| CON-5340 | `ADEMPIERE__M_PROMOTIONPRECONDITION`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5341 | `ADEMPIERE__M_PROMOTIONPRECONDITION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5342 | `ADEMPIERE__M_PROMOTIONPRECONDITION`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-5343 | `ADEMPIERE__M_PROMOTIONPRECONDITION`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-5344 | `ADEMPIERE__M_PROMOTIONPRECONDITION`.`M_PROMOTION_ID` references ADEMPIERE__M_PROMOTION."M_PROMOTION_ID". | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID": not run |
| CON-5345 | `ADEMPIERE__M_PROMOTIONPRECONDITION`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PROMOTIONPRECONDITION_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` — [model page](../../target/silver/tables/adempiere__m_promotionprecondition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_promotionprecondition-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
