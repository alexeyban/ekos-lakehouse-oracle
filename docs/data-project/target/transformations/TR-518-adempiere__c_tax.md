---
title: "TR-518 ADEMPIERE__C_TAX"
order: 917
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.89375a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-518 ADEMPIERE__C_TAX

How `silver_ADEMPIERE.C_TAX` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-518 |
| Input | `bronze_idem_ADEMPIERE.C_TAX` (from [ADEMPIERE.C_TAX](../../source/data-model/c/c_tax.md)) |
| Output | `silver_ADEMPIERE.C_TAX` — [model page](../../target/silver/tables/adempiere__c_tax.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAX`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAX_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAX_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISDOCUMENTLEVEL`, `ISSUMMARY`, `REQUIRESTAXCERTIFICATE`, `ISDEFAULT`, `ISTAXEXEMPT`, `ISSALESTAX`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_TAX_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `NAME`, `UPDATEDBY`, `DESCRIPTION`, `TAXINDICATOR`, `VALIDFROM`, `RATE` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1911 | `silver_ADEMPIERE.C_TAX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_TAX_ID`, `ISACTIVE`, `ISDEFAULT`, `ISDOCUMENTLEVEL`, `ISSALESTAX`, `ISSUMMARY`, `ISTAXEXEMPT`, `NAME`, `RATE`, `REQUIRESTAXCERTIFICATE`, `SOPOTYPE`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (19 columns): not run 19 |
| CON-2755 | `silver_ADEMPIERE.C_TAX` has one row per `C_TAX_ID`. | unique: not run |
| CON-339 | `ADEMPIERE__C_TAX`.`SOPOTYPE`: accepted values `B` Both, `P` Purchase Tax, `S` Sales Tax (from application code). | accepted values `B` Both, `P` Purchase Tax, `S` Sales Tax: not run |
| CON-340 | `ADEMPIERE__C_TAX`.`TAXPOSTINGINDICATOR`: accepted values `0` Separate Tax Posting, `1` Distribute Tax with Relevant Expense (from application code). | accepted values `0` Separate Tax Posting, `1` Distribute Tax with Relevant Expense: not run |

- **10 foreign key rules** of one kind, like `ADEMPIERE__C_TAX`.`AD_RULE_ID` references ADEMPIERE__AD_RULE."AD_RULE_ID" on `AD_RULE_ID`, `C_COUNTRYGROUPFROM_ID`, `C_COUNTRYGROUPTO_ID`, `C_COUNTRY_ID`, `C_REGION_ID`, `C_TAXCATEGORY_ID`, `C_TAXPROVIDER_ID`, `PARENT_TAX_ID`, `TO_COUNTRY_ID`, `TO_REGION_ID` (CON-5085 to CON-5094; tests: not run 10).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAX_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_TAX` — [model page](../../target/silver/tables/adempiere__c_tax.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_tax-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
