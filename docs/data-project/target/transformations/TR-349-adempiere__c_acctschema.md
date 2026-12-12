---
title: "TR-349 ADEMPIERE__C_ACCTSCHEMA"
order: 748
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.707b3f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-349 ADEMPIERE__C_ACCTSCHEMA

How `silver_ADEMPIERE.C_ACCTSCHEMA` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-349 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA` (from [ADEMPIERE.C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md)) |
| Output | `silver_ADEMPIERE.C_ACCTSCHEMA` — [model page](../../target/silver/tables/adempiere__c_acctschema.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ACCTSCHEMA`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 13 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISACCRUAL`, `AUTOPERIODCONTROL`, `HASALIAS`, `HASCOMBINATION`, `ISTRADEDISCOUNTPOSTED`, `ISDISCOUNTCORRECTSTAX`, `ISADJUSTCOGS`, `ISPOSTSERVICES`, `ISEXPLICITCOSTADJUSTMENT`, `PROCESSING`, `ISALLOWNEGATIVEPOSTING`, `ISPOSTIFCLEARINGEQUAL`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `GAAP`, `COSTINGMETHOD`, `C_CURRENCY_ID` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1742 | `silver_ADEMPIERE.C_ACCTSCHEMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTOPERIODCONTROL`, `COMMITMENTTYPE`, `COSTINGLEVEL`, `COSTINGMETHOD`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `GAAP`, `HASALIAS`, `HASCOMBINATION`, `ISACCRUAL`, `ISACTIVE`, `ISADJUSTCOGS`, `ISDISCOUNTCORRECTSTAX`, `ISEXPLICITCOSTADJUSTMENT`, `ISPOSTSERVICES`, `ISTRADEDISCOUNTPOSTED`, `NAME`, `SEPARATOR`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |
| CON-230 | `ADEMPIERE__C_ACCTSCHEMA`.`COMMITMENTTYPE`: accepted values `A` PO/SO Commitment &amp; Reservation, `B` PO Commitment &amp; Reservation, `C` PO Commitment only, `N` None, `O` PO/SO Commitment, `S` SO Commitment only (from application code). | accepted values `A` PO/SO Commitment &amp; Reservation, `B` PO Commitment &amp; Reservation, `C` PO Commitment only, `N` None, `O` PO/SO Commitment, `S` SO Commitment only: not run |
| CON-231 | `ADEMPIERE__C_ACCTSCHEMA`.`COSTINGLEVEL`: accepted values `B` Batch/Lot, `C` Client, `O` Organization (from application code). | accepted values `B` Batch/Lot, `C` Client, `O` Organization: not run |
| CON-232 | `ADEMPIERE__C_ACCTSCHEMA`.`COSTINGMETHOD`: accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ (from application code). | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _: not run |
| CON-233 | `ADEMPIERE__C_ACCTSCHEMA`.`GAAP`: accepted values `DE` German HGB, `FR` French Accounting Standard, `UN` International GAAP, `US` US GAAP, `XX` Custom Accounting Rules (from application code). | accepted values `DE` German HGB, `FR` French Accounting Standard, `UN` International GAAP, `US` US GAAP, `XX` Custom Accounting Rules: not run |
| CON-234 | `ADEMPIERE__C_ACCTSCHEMA`.`TAXCORRECTIONTYPE`: accepted values `B` Write-off and Discount, `D` Discount only, `N` None, `W` Write-off only (from application code). | accepted values `B` Write-off and Discount, `D` Discount only, `N` None, `W` Write-off only: not run |
| CON-2586 | `silver_ADEMPIERE.C_ACCTSCHEMA` has one row per `C_ACCTSCHEMA_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_ACCTSCHEMA`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORGONLY_ID`, `AD_ORG_ID`, `C_CURRENCY_ID`, `C_PERIOD_ID`, `M_COSTTYPE_ID` (CON-4230 to CON-4235; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ACCTSCHEMA` — [model page](../../target/silver/tables/adempiere__c_acctschema.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_acctschema-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
