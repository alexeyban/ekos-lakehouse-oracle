---
title: "TR-558 ADEMPIERE__GL_DISTRIBUTION"
order: 957
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.95d788
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-558 ADEMPIERE__GL_DISTRIBUTION

|  |  |
|---|---|
| ID | TR-558 |
| Input | `bronze_idem_ADEMPIERE.GL_DISTRIBUTION` (from [ADEMPIERE.GL_DISTRIBUTION](../../source/tables/adempiere.gl_distribution.md)) |
| Output | `silver_ADEMPIERE.GL_DISTRIBUTION` — [model page](../../target/silver/tables/adempiere__gl_distribution.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_DISTRIBUTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_DISTRIBUTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_DISTRIBUTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ANYORG` = computed as `CASE "ANYORG" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ANYACCT` = computed as `CASE "ANYACCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ANYPRODUCT` = computed as `CASE "ANYPRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ANYBPARTNER` = computed as `CASE "ANYBPARTNER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ANYPROJECT` = computed as `CASE "ANYPROJECT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ANYCAMPAIGN` = computed as `CASE "ANYCAMPAIGN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ANYACTIVITY` = computed as `CASE "ANYACTIVITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ANYSALESREGION` = computed as `CASE "ANYSALESREGION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ANYORGTRX` = computed as `CASE "ANYORGTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ANYLOCTO` = computed as `CASE "ANYLOCTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ANYLOCFROM` = computed as `CASE "ANYLOCFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ANYUSER1` = computed as `CASE "ANYUSER1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ANYUSER2` = computed as `CASE "ANYUSER2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) `ISCREATEREVERSAL` = computed as `CASE "ISCREATEREVERSAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
26. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
27. (result) Pass through `GL_DISTRIBUTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `POSTINGTYPE`, `C_DOCTYPE_ID` and 19 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-355 | `ADEMPIERE__GL_DISTRIBUTION`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1409 | `silver_ADEMPIERE.GL_DISTRIBUTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ANYACCT`, `ANYACTIVITY`, `ANYBPARTNER`, `ANYCAMPAIGN`, `ANYLOCFROM`, `ANYLOCTO`, `ANYORG`, `ANYORGTRX`, `ANYPRODUCT`, `ANYPROJECT`, `ANYSALESREGION`, `ANYUSER1`, `ANYUSER2`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `GL_DISTRIBUTION_ID`, `ISACTIVE`, `ISCREATEREVERSAL`, `ISVALID`, `NAME`, `PERCENTTOTAL`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (27 columns): not run 27 |
| CON-2252 | `silver_ADEMPIERE.GL_DISTRIBUTION` has one row per `GL_DISTRIBUTION_ID`. | unique: not run |
| CON-4728 | `ADEMPIERE__GL_DISTRIBUTION`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4729 | `ADEMPIERE__GL_DISTRIBUTION`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4730 | `ADEMPIERE__GL_DISTRIBUTION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4731 | `ADEMPIERE__GL_DISTRIBUTION`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4732 | `ADEMPIERE__GL_DISTRIBUTION`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4733 | `ADEMPIERE__GL_DISTRIBUTION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4734 | `ADEMPIERE__GL_DISTRIBUTION`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4735 | `ADEMPIERE__GL_DISTRIBUTION`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4736 | `ADEMPIERE__GL_DISTRIBUTION`.`C_LOCFROM_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4737 | `ADEMPIERE__GL_DISTRIBUTION`.`C_LOCTO_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4738 | `ADEMPIERE__GL_DISTRIBUTION`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4739 | `ADEMPIERE__GL_DISTRIBUTION`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-4740 | `ADEMPIERE__GL_DISTRIBUTION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4741 | `ADEMPIERE__GL_DISTRIBUTION`.`ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4742 | `ADEMPIERE__GL_DISTRIBUTION`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4743 | `ADEMPIERE__GL_DISTRIBUTION`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_DISTRIBUTION_ID; rows deleted in the source (tombstones).
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_DISTRIBUTION` — [model page](../../target/silver/tables/adempiere__gl_distribution.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__gl_distribution-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
