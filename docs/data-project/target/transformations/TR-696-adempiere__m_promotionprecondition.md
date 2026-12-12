---
title: "TR-696 ADEMPIERE__M_PROMOTIONPRECONDITION"
order: 1095
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2a29c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-696 ADEMPIERE__M_PROMOTIONPRECONDITION

How `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-696 |
| Input | `bronze_idem_ADEMPIERE.M_PROMOTIONPRECONDITION` (from [ADEMPIERE.M_PROMOTIONPRECONDITION](../../source/data-model/m/m_promotionprecondition.md)) |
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
| CON-2087 | `silver_ADEMPIERE.M_PROMOTIONPRECONDITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PROMOTIONPRECONDITION_ID`, `M_PROMOTION_ID`, `SEQNO`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2930 | `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` has one row per `M_PROMOTIONPRECONDITION_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__M_PROMOTIONPRECONDITION`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" on `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BP_GROUP_ID`, `M_PRICELIST_ID`, `M_PROMOTION_ID`, `M_WAREHOUSE_ID` (CON-5881 to CON-5886; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PROMOTIONPRECONDITION_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` — [model page](../../target/silver/tables/adempiere__m_promotionprecondition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_promotionprecondition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
