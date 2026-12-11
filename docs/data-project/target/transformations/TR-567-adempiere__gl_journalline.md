---
title: "TR-567 ADEMPIERE__GL_JOURNALLINE"
order: 966
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0e2e5b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-567 ADEMPIERE__GL_JOURNALLINE

|  |  |
|---|---|
| ID | TR-567 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNALLINE` (from [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md)) |
| Output | `silver_ADEMPIERE.GL_JOURNALLINE` — [model page](../../target/silver/tables/adempiere__gl_journalline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_JOURNALLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISGENERATED` = computed as `CASE "ISGENERATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `A_CREATEASSET` = computed as `CASE "A_CREATEASSET" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `A_PROCESSED` = computed as `CASE "A_PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `GL_JOURNALLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `GL_JOURNAL_ID`, `LINE`, `DESCRIPTION`, `AMTSOURCEDR`, `AMTSOURCECR` and 26 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1418 | `silver_ADEMPIERE.GL_JOURNALLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMTACCTCR`, `AMTACCTDR`, `AMTSOURCECR`, `AMTSOURCEDR`, `CREATED`, `CREATEDBY`, `CURRENCYRATE`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `DATEACCT`, `GL_JOURNALLINE_ID`, `GL_JOURNAL_ID`, `ISACTIVE`, `ISGENERATED`, `LINE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2261 | `silver_ADEMPIERE.GL_JOURNALLINE` has one row per `GL_JOURNALLINE_ID`. | unique: not run |
| CON-4788 | `ADEMPIERE__GL_JOURNALLINE`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4789 | `ADEMPIERE__GL_JOURNALLINE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4790 | `ADEMPIERE__GL_JOURNALLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4791 | `ADEMPIERE__GL_JOURNALLINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4792 | `ADEMPIERE__GL_JOURNALLINE`.`ALIAS_VALIDCOMBINATION_ID` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4793 | `ADEMPIERE__GL_JOURNALLINE`.`A_ASSET_GROUP_ID` references ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID". | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID": not run |
| CON-4794 | `ADEMPIERE__GL_JOURNALLINE`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-4795 | `ADEMPIERE__GL_JOURNALLINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4796 | `ADEMPIERE__GL_JOURNALLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4797 | `ADEMPIERE__GL_JOURNALLINE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4798 | `ADEMPIERE__GL_JOURNALLINE`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-4799 | `ADEMPIERE__GL_JOURNALLINE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4800 | `ADEMPIERE__GL_JOURNALLINE`.`C_LOCFROM_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4801 | `ADEMPIERE__GL_JOURNALLINE`.`C_LOCTO_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4802 | `ADEMPIERE__GL_JOURNALLINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4803 | `ADEMPIERE__GL_JOURNALLINE`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-4804 | `ADEMPIERE__GL_JOURNALLINE`.`C_SUBACCT_ID` references ADEMPIERE__C_SUBACCT."C_SUBACCT_ID". | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID": not run |
| CON-4805 | `ADEMPIERE__GL_JOURNALLINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-4806 | `ADEMPIERE__GL_JOURNALLINE`.`C_VALIDCOMBINATION_ID` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4807 | `ADEMPIERE__GL_JOURNALLINE`.`GL_JOURNAL_ID` references ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID". | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID": not run |
| CON-4808 | `ADEMPIERE__GL_JOURNALLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4809 | `ADEMPIERE__GL_JOURNALLINE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4810 | `ADEMPIERE__GL_JOURNALLINE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.GL_JOURNALLINE` — [model page](../../target/silver/tables/adempiere__gl_journalline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__gl_journalline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
