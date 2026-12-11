---
title: "TR-755 ADEMPIERE__PA_REPORTSOURCE"
order: 1154
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ef34bb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-755 ADEMPIERE__PA_REPORTSOURCE

|  |  |
|---|---|
| ID | TR-755 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORTSOURCE` (from [ADEMPIERE.PA_REPORTSOURCE](../../source/tables/adempiere.pa_reportsource.md)) |
| Output | `silver_ADEMPIERE.PA_REPORTSOURCE` — [model page](../../target/silver/tables/adempiere__pa_reportsource.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_REPORTSOURCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_REPORTSOURCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_REPORTSOURCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINCLUDENULLSORG` = computed as `CASE "ISINCLUDENULLSORG" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINCLUDENULLSELEMENTVALUE` = computed as `CASE "ISINCLUDENULLSELEMENTVALUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISINCLUDENULLSBPARTNER` = computed as `CASE "ISINCLUDENULLSBPARTNER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISINCLUDENULLSPRODUCT` = computed as `CASE "ISINCLUDENULLSPRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISINCLUDENULLSLOCATION` = computed as `CASE "ISINCLUDENULLSLOCATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISINCLUDENULLSPROJECT` = computed as `CASE "ISINCLUDENULLSPROJECT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISINCLUDENULLSSALESREGION` = computed as `CASE "ISINCLUDENULLSSALESREGION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISINCLUDENULLSACTIVITY` = computed as `CASE "ISINCLUDENULLSACTIVITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISINCLUDENULLSCAMPAIGN` = computed as `CASE "ISINCLUDENULLSCAMPAIGN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISINCLUDENULLSUSERELEMENT1` = computed as `CASE "ISINCLUDENULLSUSERELEMENT1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISINCLUDENULLSUSERELEMENT2` = computed as `CASE "ISINCLUDENULLSUSERELEMENT2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISINCLUDENULLSORGTRX` = computed as `CASE "ISINCLUDENULLSORGTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
23. (result) Pass through `PA_REPORTSOURCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `PA_REPORTLINE_ID`, `ELEMENTTYPE`, `ORG_ID`, `C_ELEMENTVALUE_ID` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-474 | `ADEMPIERE__PA_REPORTSOURCE`.`ELEMENTTYPE`: accepted_values ['AC', 'AY', 'BP', 'CO', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'X1', 'X2'] (from application code). | accepted_values ['AC', 'AY', 'BP', 'CO', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'X1', 'X2']: not run |
| CON-1605 | `silver_ADEMPIERE.PA_REPORTSOURCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ELEMENTTYPE`, `ISACTIVE`, `ISINCLUDENULLSACTIVITY`, `ISINCLUDENULLSBPARTNER`, `ISINCLUDENULLSCAMPAIGN`, `ISINCLUDENULLSELEMENTVALUE`, `ISINCLUDENULLSLOCATION`, `ISINCLUDENULLSORG`, `ISINCLUDENULLSORGTRX`, `ISINCLUDENULLSPRODUCT`, `ISINCLUDENULLSPROJECT`, `ISINCLUDENULLSSALESREGION`, `ISINCLUDENULLSUSERELEMENT1`, `ISINCLUDENULLSUSERELEMENT2`, `PA_REPORTLINE_ID`, `PA_REPORTSOURCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2448 | `silver_ADEMPIERE.PA_REPORTSOURCE` has one row per `PA_REPORTSOURCE_ID`. | unique: not run |
| CON-5578 | `ADEMPIERE__PA_REPORTSOURCE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5579 | `ADEMPIERE__PA_REPORTSOURCE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5580 | `ADEMPIERE__PA_REPORTSOURCE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5581 | `ADEMPIERE__PA_REPORTSOURCE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5582 | `ADEMPIERE__PA_REPORTSOURCE`.`C_ELEMENTVALUE_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5583 | `ADEMPIERE__PA_REPORTSOURCE`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-5584 | `ADEMPIERE__PA_REPORTSOURCE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5585 | `ADEMPIERE__PA_REPORTSOURCE`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-5586 | `ADEMPIERE__PA_REPORTSOURCE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5587 | `ADEMPIERE__PA_REPORTSOURCE`.`ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5588 | `ADEMPIERE__PA_REPORTSOURCE`.`PA_REPORTLINE_ID` references ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID". | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_REPORTSOURCE_ID; rows deleted in the source (tombstones).
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_REPORTSOURCE` — [model page](../../target/silver/tables/adempiere__pa_reportsource.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_reportsource-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
