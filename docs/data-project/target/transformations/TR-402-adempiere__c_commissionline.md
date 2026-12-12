---
title: "TR-402 ADEMPIERE__C_COMMISSIONLINE"
order: 801
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.de80cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-402 ADEMPIERE__C_COMMISSIONLINE

How `silver_ADEMPIERE.C_COMMISSIONLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-402 |
| Input | `bronze_idem_ADEMPIERE.C_COMMISSIONLINE` (from [ADEMPIERE.C_COMMISSIONLINE](../../source/data-model/c/c_commissionline.md)) |
| Output | `silver_ADEMPIERE.C_COMMISSIONLINE` — [model page](../../target/silver/tables/adempiere__c_commissionline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COMMISSIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COMMISSIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COMMISSIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPOSITIVEONLY` = computed as `CASE "ISPOSITIVEONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `COMMISSIONORDERS` = computed as `CASE "COMMISSIONORDERS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_COMMISSIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_COMMISSION_ID`, `LINE`, `DESCRIPTION`, `AMTSUBTRACT`, `AMTMULTIPLIER` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1795 | `silver_ADEMPIERE.C_COMMISSIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMTMULTIPLIER`, `AMTSUBTRACT`, `COMMISSIONORDERS`, `CREATED`, `CREATEDBY`, `C_COMMISSIONLINE_ID`, `C_COMMISSION_ID`, `ISACTIVE`, `ISPOSITIVEONLY`, `LINE`, `QTYMULTIPLIER`, `QTYSUBTRACT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2639 | `silver_ADEMPIERE.C_COMMISSIONLINE` has one row per `C_COMMISSIONLINE_ID`. | unique: not run |
| CON-266 | `ADEMPIERE__C_COMMISSIONLINE`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__C_COMMISSIONLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" on `C_BPARTNER_ID`, `C_BP_GROUP_ID`, `C_COMMISSION_ID`, `C_SALESREGION_ID`, `M_PRODUCT_CATEGORY_ID`, `M_PRODUCT_ID`, `ORG_ID` (CON-4565 to CON-4571; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COMMISSIONLINE_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_COMMISSIONLINE` — [model page](../../target/silver/tables/adempiere__c_commissionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_commissionline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
