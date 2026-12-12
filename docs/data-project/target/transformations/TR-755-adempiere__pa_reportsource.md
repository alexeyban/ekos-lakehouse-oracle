---
title: "TR-755 ADEMPIERE__PA_REPORTSOURCE"
order: 1154
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a35393
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-755 ADEMPIERE__PA_REPORTSOURCE

How `silver_ADEMPIERE.PA_REPORTSOURCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-755 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORTSOURCE` (from [ADEMPIERE.PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md)) |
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
9. 13 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISINCLUDENULLSORG`, `ISINCLUDENULLSELEMENTVALUE`, `ISINCLUDENULLSBPARTNER`, `ISINCLUDENULLSPRODUCT`, `ISINCLUDENULLSLOCATION`, `ISINCLUDENULLSPROJECT`, `ISINCLUDENULLSSALESREGION`, `ISINCLUDENULLSACTIVITY`, `ISINCLUDENULLSCAMPAIGN`, `ISINCLUDENULLSUSERELEMENT1`, `ISINCLUDENULLSUSERELEMENT2`, `ISINCLUDENULLSORGTRX`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_REPORTSOURCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `PA_REPORTLINE_ID`, `ELEMENTTYPE`, `ORG_ID`, `C_ELEMENTVALUE_ID` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2146 | `silver_ADEMPIERE.PA_REPORTSOURCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ELEMENTTYPE`, `ISACTIVE`, `ISINCLUDENULLSACTIVITY`, `ISINCLUDENULLSBPARTNER`, `ISINCLUDENULLSCAMPAIGN`, `ISINCLUDENULLSELEMENTVALUE`, `ISINCLUDENULLSLOCATION`, `ISINCLUDENULLSORG`, `ISINCLUDENULLSORGTRX`, `ISINCLUDENULLSPRODUCT`, `ISINCLUDENULLSPROJECT`, `ISINCLUDENULLSSALESREGION`, `ISINCLUDENULLSUSERELEMENT1`, `ISINCLUDENULLSUSERELEMENT2`, `PA_REPORTLINE_ID`, `PA_REPORTSOURCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2989 | `silver_ADEMPIERE.PA_REPORTSOURCE` has one row per `PA_REPORTSOURCE_ID`. | unique: not run |
| CON-474 | `ADEMPIERE__PA_REPORTSOURCE`.`ELEMENTTYPE`: accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2 (from application code). | accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2: not run |

- **11 foreign key rules** of one kind, like `ADEMPIERE__PA_REPORTSOURCE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_ELEMENTVALUE_ID`, `C_LOCATION_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `M_PRODUCT_ID`, `ORG_ID`, `PA_REPORTLINE_ID` (CON-6119 to CON-6129; tests: not run 11).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_REPORTSOURCE_ID; rows deleted in the source (tombstones).
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_REPORTSOURCE` — [model page](../../target/silver/tables/adempiere__pa_reportsource.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_reportsource-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
