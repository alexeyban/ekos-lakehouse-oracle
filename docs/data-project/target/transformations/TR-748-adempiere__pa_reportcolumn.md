---
title: "TR-748 ADEMPIERE__PA_REPORTCOLUMN"
order: 1147
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.32f330
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-748 ADEMPIERE__PA_REPORTCOLUMN

|  |  |
|---|---|
| ID | TR-748 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORTCOLUMN` (from [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md)) |
| Output | `silver_ADEMPIERE.PA_REPORTCOLUMN` — [model page](../../target/silver/tables/adempiere__pa_reportcolumn.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_REPORTCOLUMN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_REPORTCOLUMN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_REPORTCOLUMN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISADHOCCONVERSION` = computed as `CASE "ISADHOCCONVERSION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISINCLUDENULLSORG` = computed as `CASE "ISINCLUDENULLSORG" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISINCLUDENULLSELEMENTVALUE` = computed as `CASE "ISINCLUDENULLSELEMENTVALUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISINCLUDENULLSBPARTNER` = computed as `CASE "ISINCLUDENULLSBPARTNER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISINCLUDENULLSPRODUCT` = computed as `CASE "ISINCLUDENULLSPRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISINCLUDENULLSLOCATION` = computed as `CASE "ISINCLUDENULLSLOCATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISINCLUDENULLSPROJECT` = computed as `CASE "ISINCLUDENULLSPROJECT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISINCLUDENULLSSALESREGION` = computed as `CASE "ISINCLUDENULLSSALESREGION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISINCLUDENULLSACTIVITY` = computed as `CASE "ISINCLUDENULLSACTIVITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISINCLUDENULLSCAMPAIGN` = computed as `CASE "ISINCLUDENULLSCAMPAIGN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISINCLUDENULLSUSERELEMENT1` = computed as `CASE "ISINCLUDENULLSUSERELEMENT1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISINCLUDENULLSUSERELEMENT2` = computed as `CASE "ISINCLUDENULLSUSERELEMENT2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ISINCLUDENULLSORGTRX` = computed as `CASE "ISINCLUDENULLSORGTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `ISALLOWOPPOSITESIGN` = computed as `CASE "ISALLOWOPPOSITESIGN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
26. (result) Pass through `PA_REPORTCOLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PA_REPORTCOLUMNSET_ID`, `NAME`, `SEQNO`, `DESCRIPTION`, `POSTINGTYPE` and 31 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-459 | `ADEMPIERE__PA_REPORTCOLUMN`.`CALCULATIONTYPE`: accepted_values ['A', 'P', 'R', 'S'] (from application code). | accepted_values ['A', 'P', 'R', 'S']: not run |
| BR-460 | `ADEMPIERE__PA_REPORTCOLUMN`.`COLUMNTYPE`: accepted_values ['C', 'R', 'S'] (from application code). | accepted_values ['C', 'R', 'S']: not run |
| BR-461 | `ADEMPIERE__PA_REPORTCOLUMN`.`CURRENCYTYPE`: accepted_values ['A', 'S'] (from application code). | accepted_values ['A', 'S']: not run |
| BR-462 | `ADEMPIERE__PA_REPORTCOLUMN`.`ELEMENTTYPE`: accepted_values ['AC', 'AY', 'BP', 'CO', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'X1', 'X2'] (from application code). | accepted_values ['AC', 'AY', 'BP', 'CO', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'X1', 'X2']: not run |
| BR-463 | `ADEMPIERE__PA_REPORTCOLUMN`.`FACTOR`: accepted_values ['M', 'k'] (from application code). | accepted_values ['M', 'k']: not run |
| BR-464 | `ADEMPIERE__PA_REPORTCOLUMN`.`PAAMOUNTTYPE`: accepted_values ['B', 'C', 'D', 'Q', 'R', 'S'] (from application code). | accepted_values ['B', 'C', 'D', 'Q', 'R', 'S']: not run |
| BR-465 | `ADEMPIERE__PA_REPORTCOLUMN`.`PAPERIODTYPE`: accepted_values ['N', 'P', 'T', 'Y'] (from application code). | accepted_values ['N', 'P', 'T', 'Y']: not run |
| BR-466 | `ADEMPIERE__PA_REPORTCOLUMN`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1598 | `silver_ADEMPIERE.PA_REPORTCOLUMN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COLUMNTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINCLUDENULLSACTIVITY`, `ISINCLUDENULLSBPARTNER`, `ISINCLUDENULLSCAMPAIGN`, `ISINCLUDENULLSELEMENTVALUE`, `ISINCLUDENULLSLOCATION`, `ISINCLUDENULLSORG`, `ISINCLUDENULLSORGTRX`, `ISINCLUDENULLSPRODUCT`, `ISINCLUDENULLSPROJECT`, `ISINCLUDENULLSSALESREGION`, `ISINCLUDENULLSUSERELEMENT1`, `ISINCLUDENULLSUSERELEMENT2`, `ISPRINTED`, `NAME`, `PA_REPORTCOLUMNSET_ID`, `PA_REPORTCOLUMN_ID`, `POSTINGTYPE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (26 columns): not run 26 |
| CON-2441 | `silver_ADEMPIERE.PA_REPORTCOLUMN` has one row per `PA_REPORTCOLUMN_ID`. | unique: not run |
| CON-5553 | `ADEMPIERE__PA_REPORTCOLUMN`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5554 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5555 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5556 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5557 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5558 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_ELEMENTVALUE_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5559 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-5560 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5561 | `ADEMPIERE__PA_REPORTCOLUMN`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-5562 | `ADEMPIERE__PA_REPORTCOLUMN`.`GL_BUDGET_ID` references ADEMPIERE__GL_BUDGET."GL_BUDGET_ID". | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID": not run |
| CON-5563 | `ADEMPIERE__PA_REPORTCOLUMN`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5564 | `ADEMPIERE__PA_REPORTCOLUMN`.`OPER_1_ID` references ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID". | relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID": not run |
| CON-5565 | `ADEMPIERE__PA_REPORTCOLUMN`.`OPER_2_ID` references ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID". | relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID": not run |
| CON-5566 | `ADEMPIERE__PA_REPORTCOLUMN`.`ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5567 | `ADEMPIERE__PA_REPORTCOLUMN`.`PA_REPORTCOLUMNSET_ID` references ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID". | relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_REPORTCOLUMN_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_REPORTCOLUMN` — [model page](../../target/silver/tables/adempiere__pa_reportcolumn.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_reportcolumn-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
