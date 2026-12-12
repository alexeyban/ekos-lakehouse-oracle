---
title: "TR-567 ADEMPIERE__GL_JOURNALLINE"
order: 966
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b96b44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-567 ADEMPIERE__GL_JOURNALLINE

How `silver_ADEMPIERE.GL_JOURNALLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-567 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNALLINE` (from [ADEMPIERE.GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md)) |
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
| CON-1959 | `silver_ADEMPIERE.GL_JOURNALLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMTACCTCR`, `AMTACCTDR`, `AMTSOURCECR`, `AMTSOURCEDR`, `CREATED`, `CREATEDBY`, `CURRENCYRATE`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `DATEACCT`, `GL_JOURNALLINE_ID`, `GL_JOURNAL_ID`, `ISACTIVE`, `ISGENERATED`, `LINE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2802 | `silver_ADEMPIERE.GL_JOURNALLINE` has one row per `GL_JOURNALLINE_ID`. | unique: not run |

- **23 foreign key rules** of one kind, like `ADEMPIERE__GL_JOURNALLINE`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" on `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `ALIAS_VALIDCOMBINATION_ID`, `A_ASSET_GROUP_ID`, `A_ASSET_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `C_LOCFROM_ID`, `C_LOCTO_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `C_SUBACCT_ID`, `C_UOM_ID`, `C_VALIDCOMBINATION_ID`, `GL_JOURNAL_ID`, `M_PRODUCT_ID`, `USER1_ID`, `USER2_ID` (CON-5329 to CON-5351; tests: not run 23).

## Error handling

- No row is dropped by a filter.
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.GL_JOURNALLINE` — [model page](../../target/silver/tables/adempiere__gl_journalline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_journalline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
