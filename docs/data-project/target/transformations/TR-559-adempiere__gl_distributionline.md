---
title: "TR-559 ADEMPIERE__GL_DISTRIBUTIONLINE"
order: 958
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6734e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-559 ADEMPIERE__GL_DISTRIBUTIONLINE

How `silver_ADEMPIERE.GL_DISTRIBUTIONLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-559 |
| Input | `bronze_idem_ADEMPIERE.GL_DISTRIBUTIONLINE` (from [ADEMPIERE.GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md)) |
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
9. 14 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `OVERWRITEORG`, `OVERWRITEACCT`, `OVERWRITEPRODUCT`, `OVERWRITEBPARTNER`, `OVERWRITEPROJECT`, `OVERWRITECAMPAIGN`, `OVERWRITEACTIVITY`, `OVERWRITESALESREGION`, `OVERWRITEORGTRX`, `OVERWRITELOCTO`, `OVERWRITELOCFROM`, `OVERWRITEUSER1`, `OVERWRITEUSER2`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `GL_DISTRIBUTIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `GL_DISTRIBUTION_ID`, `LINE`, `PERCENT`, `DESCRIPTION`, `ORG_ID` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1951 | `silver_ADEMPIERE.GL_DISTRIBUTIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GL_DISTRIBUTIONLINE_ID`, `GL_DISTRIBUTION_ID`, `ISACTIVE`, `LINE`, `OVERWRITEACCT`, `OVERWRITEACTIVITY`, `OVERWRITEBPARTNER`, `OVERWRITECAMPAIGN`, `OVERWRITELOCFROM`, `OVERWRITELOCTO`, `OVERWRITEORG`, `OVERWRITEORGTRX`, `OVERWRITEPRODUCT`, `OVERWRITEPROJECT`, `OVERWRITESALESREGION`, `OVERWRITEUSER1`, `OVERWRITEUSER2`, `PERCENT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |
| CON-2794 | `silver_ADEMPIERE.GL_DISTRIBUTIONLINE` has one row per `GL_DISTRIBUTIONLINE_ID`. | unique: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__GL_DISTRIBUTIONLINE`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" on `ACCOUNT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_LOCFROM_ID`, `C_LOCTO_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `GL_DISTRIBUTION_ID`, `M_PRODUCT_ID`, `ORG_ID`, `USER1_ID`, `USER2_ID` (CON-5285 to CON-5299; tests: not run 15).

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_DISTRIBUTIONLINE_ID; rows deleted in the source (tombstones).
- 40 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.GL_DISTRIBUTIONLINE` — [model page](../../target/silver/tables/adempiere__gl_distributionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_distributionline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
