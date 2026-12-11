---
title: "TR-559 ADEMPIERE__GL_DISTRIBUTIONLINE"
order: 958
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c4571d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-559 ADEMPIERE__GL_DISTRIBUTIONLINE

|  |  |
|---|---|
| ID | TR-559 |
| Input | `bronze_idem_ADEMPIERE.GL_DISTRIBUTIONLINE` (from [ADEMPIERE.GL_DISTRIBUTIONLINE](../../source/tables/adempiere.gl_distributionline.md)) |
| Output | `silver_ADEMPIERE.GL_DISTRIBUTIONLINE` — [model page](../../target/silver/tables/adempiere__gl_distributionline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_DISTRIBUTIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_DISTRIBUTIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_DISTRIBUTIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `OVERWRITEORG` = computed as `CASE "OVERWRITEORG" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `OVERWRITEACCT` = computed as `CASE "OVERWRITEACCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `OVERWRITEPRODUCT` = computed as `CASE "OVERWRITEPRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `OVERWRITEBPARTNER` = computed as `CASE "OVERWRITEBPARTNER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `OVERWRITEPROJECT` = computed as `CASE "OVERWRITEPROJECT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `OVERWRITECAMPAIGN` = computed as `CASE "OVERWRITECAMPAIGN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `OVERWRITEACTIVITY` = computed as `CASE "OVERWRITEACTIVITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `OVERWRITESALESREGION` = computed as `CASE "OVERWRITESALESREGION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `OVERWRITEORGTRX` = computed as `CASE "OVERWRITEORGTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `OVERWRITELOCTO` = computed as `CASE "OVERWRITELOCTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `OVERWRITELOCFROM` = computed as `CASE "OVERWRITELOCFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `OVERWRITEUSER1` = computed as `CASE "OVERWRITEUSER1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `OVERWRITEUSER2` = computed as `CASE "OVERWRITEUSER2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
24. (result) Pass through `GL_DISTRIBUTIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `GL_DISTRIBUTION_ID`, `LINE`, `PERCENT`, `DESCRIPTION`, `ORG_ID` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1410 | `silver_ADEMPIERE.GL_DISTRIBUTIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GL_DISTRIBUTIONLINE_ID`, `GL_DISTRIBUTION_ID`, `ISACTIVE`, `LINE`, `OVERWRITEACCT`, `OVERWRITEACTIVITY`, `OVERWRITEBPARTNER`, `OVERWRITECAMPAIGN`, `OVERWRITELOCFROM`, `OVERWRITELOCTO`, `OVERWRITEORG`, `OVERWRITEORGTRX`, `OVERWRITEPRODUCT`, `OVERWRITEPROJECT`, `OVERWRITESALESREGION`, `OVERWRITEUSER1`, `OVERWRITEUSER2`, `PERCENT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |
| CON-2253 | `silver_ADEMPIERE.GL_DISTRIBUTIONLINE` has one row per `GL_DISTRIBUTIONLINE_ID`. | unique: not run |
| CON-4744 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4745 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4746 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4747 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4748 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4749 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4750 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`C_LOCFROM_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4751 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`C_LOCTO_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4752 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4753 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-4754 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`GL_DISTRIBUTION_ID` references ADEMPIERE__GL_DISTRIBUTION."GL_DISTRIBUTION_ID". | relationships → ADEMPIERE__GL_DISTRIBUTION."GL_DISTRIBUTION_ID": not run |
| CON-4755 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4756 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4757 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4758 | `ADEMPIERE__GL_DISTRIBUTIONLINE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_DISTRIBUTIONLINE_ID; rows deleted in the source (tombstones).
- 40 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.GL_DISTRIBUTIONLINE` — [model page](../../target/silver/tables/adempiere__gl_distributionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__gl_distributionline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
