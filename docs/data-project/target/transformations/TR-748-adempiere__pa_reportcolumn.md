---
title: "TR-748 ADEMPIERE__PA_REPORTCOLUMN"
order: 1147
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d3c6d4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-748 ADEMPIERE__PA_REPORTCOLUMN

How `silver_ADEMPIERE.PA_REPORTCOLUMN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-748 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORTCOLUMN` (from [ADEMPIERE.PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md)) |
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
9. 16 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISPRINTED`, `ISADHOCCONVERSION`, `ISINCLUDENULLSORG`, `ISINCLUDENULLSELEMENTVALUE`, `ISINCLUDENULLSBPARTNER`, `ISINCLUDENULLSPRODUCT`, `ISINCLUDENULLSLOCATION`, `ISINCLUDENULLSPROJECT`, `ISINCLUDENULLSSALESREGION`, `ISINCLUDENULLSACTIVITY`, `ISINCLUDENULLSCAMPAIGN`, `ISINCLUDENULLSUSERELEMENT1`, `ISINCLUDENULLSUSERELEMENT2`, `ISINCLUDENULLSORGTRX`, `ISALLOWOPPOSITESIGN`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_REPORTCOLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PA_REPORTCOLUMNSET_ID`, `NAME`, `SEQNO`, `DESCRIPTION`, `POSTINGTYPE` and 31 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2139 | `silver_ADEMPIERE.PA_REPORTCOLUMN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COLUMNTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINCLUDENULLSACTIVITY`, `ISINCLUDENULLSBPARTNER`, `ISINCLUDENULLSCAMPAIGN`, `ISINCLUDENULLSELEMENTVALUE`, `ISINCLUDENULLSLOCATION`, `ISINCLUDENULLSORG`, `ISINCLUDENULLSORGTRX`, `ISINCLUDENULLSPRODUCT`, `ISINCLUDENULLSPROJECT`, `ISINCLUDENULLSSALESREGION`, `ISINCLUDENULLSUSERELEMENT1`, `ISINCLUDENULLSUSERELEMENT2`, `ISPRINTED`, `NAME`, `PA_REPORTCOLUMNSET_ID`, `PA_REPORTCOLUMN_ID`, `POSTINGTYPE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (26 columns): not run 26 |
| CON-2982 | `silver_ADEMPIERE.PA_REPORTCOLUMN` has one row per `PA_REPORTCOLUMN_ID`. | unique: not run |
| CON-459 | `ADEMPIERE__PA_REPORTCOLUMN`.`CALCULATIONTYPE`: accepted values `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), `S` Subtract (Op1-Op2) (from application code). | accepted values `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), `S` Subtract (Op1-Op2): not run |
| CON-460 | `ADEMPIERE__PA_REPORTCOLUMN`.`COLUMNTYPE`: accepted values `C` Calculation, `R` Relative Period, `S` Segment Value (from application code). | accepted values `C` Calculation, `R` Relative Period, `S` Segment Value: not run |
| CON-461 | `ADEMPIERE__PA_REPORTCOLUMN`.`CURRENCYTYPE`: accepted values `A` Accounting Currency, `S` Source Currency (from application code). | accepted values `A` Accounting Currency, `S` Source Currency: not run |
| CON-462 | `ADEMPIERE__PA_REPORTCOLUMN`.`ELEMENTTYPE`: accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2 (from application code). | accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2: not run |
| CON-463 | `ADEMPIERE__PA_REPORTCOLUMN`.`FACTOR`: accepted values `M` Million, `k` Thousand (from application code). | accepted values `M` Million, `k` Thousand: not run |
| CON-464 | `ADEMPIERE__PA_REPORTCOLUMN`.`PAAMOUNTTYPE`: accepted values `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, `Q` Quantity (expected sign), `R` Quantity (accounted sign), `S` Balance (accounted sign) (from application code). | accepted values `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, `Q` Quantity (expected sign), `R` Quantity (accounted sign), `S` Balance (accounted sign): not run |
| CON-465 | `ADEMPIERE__PA_REPORTCOLUMN`.`PAPERIODTYPE`: accepted values `N` Natural, `P` Period, `T` Total, `Y` Year (from application code). | accepted values `N` Natural, `P` Period, `T` Total, `Y` Year: not run |
| CON-466 | `ADEMPIERE__PA_REPORTCOLUMN`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__PA_REPORTCOLUMN`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_CURRENCY_ID`, `C_ELEMENTVALUE_ID`, `C_LOCATION_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `GL_BUDGET_ID`, `M_PRODUCT_ID`, `OPER_1_ID`, `OPER_2_ID`, `ORG_ID`, `PA_REPORTCOLUMNSET_ID` (CON-6094 to CON-6108; tests: not run 15).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_REPORTCOLUMN_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_REPORTCOLUMN` — [model page](../../target/silver/tables/adempiere__pa_reportcolumn.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_reportcolumn-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
