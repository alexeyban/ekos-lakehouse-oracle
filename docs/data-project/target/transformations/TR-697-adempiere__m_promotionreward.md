---
title: "TR-697 ADEMPIERE__M_PROMOTIONREWARD"
order: 1096
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.722ec1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-697 ADEMPIERE__M_PROMOTIONREWARD

How `silver_ADEMPIERE.M_PROMOTIONREWARD` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-697 |
| Input | `bronze_idem_ADEMPIERE.M_PROMOTIONREWARD` (from [ADEMPIERE.M_PROMOTIONREWARD](../../source/data-model/m/m_promotionreward.md)) |
| Output | `silver_ADEMPIERE.M_PROMOTIONREWARD` — [model page](../../target/silver/tables/adempiere__m_promotionreward.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PROMOTIONREWARD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PROMOTIONREWARD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PROMOTIONREWARD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISFORALLDISTRIBUTION` = computed as `CASE "ISFORALLDISTRIBUTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSAMEDISTRIBUTION` = computed as `CASE "ISSAMEDISTRIBUTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AMOUNT`, `C_CHARGE_ID`, `CREATED`, `CREATEDBY`, `DISTRIBUTIONSORTING`, `M_PROMOTIONDISTRIBUTION_ID`, `M_PROMOTIONREWARD_ID`, `M_PROMOTION_ID`, `M_TARGETDISTRIBUTION_ID`, `QTY` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2088 | `silver_ADEMPIERE.M_PROMOTIONREWARD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISFORALLDISTRIBUTION`, `ISSAMEDISTRIBUTION`, `M_PROMOTIONREWARD_ID`, `M_PROMOTION_ID`, `REWARDTYPE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2931 | `silver_ADEMPIERE.M_PROMOTIONREWARD` has one row per `M_PROMOTIONREWARD_ID`. | unique: not run |
| CON-5887 | `ADEMPIERE__M_PROMOTIONREWARD`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5888 | `ADEMPIERE__M_PROMOTIONREWARD`.`M_PROMOTIONDISTRIBUTION_ID` references ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID". | relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID": not run |
| CON-5889 | `ADEMPIERE__M_PROMOTIONREWARD`.`M_PROMOTION_ID` references ADEMPIERE__M_PROMOTION."M_PROMOTION_ID". | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID": not run |
| CON-5890 | `ADEMPIERE__M_PROMOTIONREWARD`.`M_TARGETDISTRIBUTION_ID` references ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID". | relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PROMOTIONREWARD_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PROMOTIONREWARD` — [model page](../../target/silver/tables/adempiere__m_promotionreward.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_promotionreward-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
