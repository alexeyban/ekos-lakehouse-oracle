---
title: "TR-538 ADEMPIERE__C_WITHHOLDING"
order: 937
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.68631b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-538 ADEMPIERE__C_WITHHOLDING

How `silver_ADEMPIERE.C_WITHHOLDING` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-538 |
| Input | `bronze_idem_ADEMPIERE.C_WITHHOLDING` (from [ADEMPIERE.C_WITHHOLDING](../../source/data-model/c/c_withholding.md)) |
| Output | `silver_ADEMPIERE.C_WITHHOLDING` — [model page](../../target/silver/tables/adempiere__c_withholding.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_WITHHOLDING`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_WITHHOLDING_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_WITHHOLDING_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTAXWITHHOLDING` = computed as `CASE "ISTAXWITHHOLDING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISTAXPRORATED` = computed as `CASE "ISTAXPRORATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPAIDTO3PARTY` = computed as `CASE "ISPAIDTO3PARTY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISPERCENTWITHHOLDING` = computed as `CASE "ISPERCENTWITHHOLDING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `C_WITHHOLDING_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_PAYMENTTERM_ID`, `BENEFICIARY`, `PERCENT` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1931 | `silver_ADEMPIERE.C_WITHHOLDING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PAYMENTTERM_ID`, `C_WITHHOLDING_ID`, `ISACTIVE`, `ISPAIDTO3PARTY`, `ISPERCENTWITHHOLDING`, `ISTAXPRORATED`, `ISTAXWITHHOLDING`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2775 | `silver_ADEMPIERE.C_WITHHOLDING` has one row per `C_WITHHOLDING_ID`. | unique: not run |
| CON-5163 | `ADEMPIERE__C_WITHHOLDING`.`BENEFICIARY` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5164 | `ADEMPIERE__C_WITHHOLDING`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_WITHHOLDING_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_WITHHOLDING` — [model page](../../target/silver/tables/adempiere__c_withholding.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_withholding-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
