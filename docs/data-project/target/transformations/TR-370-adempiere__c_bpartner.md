---
title: "TR-370 ADEMPIERE__C_BPARTNER"
order: 769
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.743df6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-370 ADEMPIERE__C_BPARTNER

How `silver_ADEMPIERE.C_BPARTNER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-370 |
| Input | `bronze_idem_ADEMPIERE.C_BPARTNER` (from [ADEMPIERE.C_BPARTNER](../../source/data-model/c/c_bpartner.md)) |
| Output | `silver_ADEMPIERE.C_BPARTNER` — [model page](../../target/silver/tables/adempiere__c_bpartner.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BPARTNER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BPARTNER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BPARTNER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 14 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSUMMARY`, `ISONETIME`, `ISPROSPECT`, `ISVENDOR`, `ISCUSTOMER`, `ISEMPLOYEE`, `ISSALESREP`, `ISTAXEXEMPT`, `ISDISCOUNTPRINTED`, `SENDEMAIL`, `ISPOTAXEXEMPT`, `ISMANUFACTURER`, `IS1099VENDOR`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_BPARTNER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `NAME2`, `DESCRIPTION`, `C_BP_GROUP_ID` and 48 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1763 | `silver_ADEMPIERE.C_BPARTNER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BP_GROUP_ID`, `IS1099VENDOR`, `ISACTIVE`, `ISCUSTOMER`, `ISEMPLOYEE`, `ISONETIME`, `ISPOTAXEXEMPT`, `ISPROSPECT`, `ISSALESREP`, `ISSUMMARY`, `ISVENDOR`, `NAME`, `SENDEMAIL`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (21 columns): not run 21 |
| CON-246 | `ADEMPIERE__C_BPARTNER`.`DELIVERYRULE`: accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment (from application code). | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment: not run |
| CON-247 | `ADEMPIERE__C_BPARTNER`.`DELIVERYVIARULE`: accepted values `D` Delivery, `P` Pickup, `S` Shipper (from application code). | accepted values `D` Delivery, `P` Pickup, `S` Shipper: not run |
| CON-248 | `ADEMPIERE__C_BPARTNER`.`FREIGHTCOSTRULE`: accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account (from application code). | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account: not run |
| CON-249 | `ADEMPIERE__C_BPARTNER`.`INVOICERULE`: accepted values `D` After Delivery, `I` Immediate, `O` After Order delivered, `S` Customer Schedule after Delivery (from application code). | accepted values `D` After Delivery, `I` Immediate, `O` After Order delivered, `S` Customer Schedule after Delivery: not run |
| CON-250 | `ADEMPIERE__C_BPARTNER`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |
| CON-251 | `ADEMPIERE__C_BPARTNER`.`PAYMENTRULEPO`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |
| CON-252 | `ADEMPIERE__C_BPARTNER`.`SOCREDITSTATUS`: accepted values `H` Credit Hold, `O` Credit OK, `S` Credit Stop, `W` Credit Watch, `X` No Credit Check (from application code). | accepted values `H` Credit Hold, `O` Credit OK, `S` Credit Stop, `W` Credit Watch, `X` No Credit Check: not run |
| CON-2607 | `silver_ADEMPIERE.C_BPARTNER` has one row per `C_BPARTNER_ID`. | unique: not run |

- **20 foreign key rules** of one kind, like `ADEMPIERE__C_BPARTNER`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORGBP_ID`, `AD_ORG_ID`, `BPARTNER_PARENT_ID`, `C_BP_GROUP_ID`, `C_DUNNING_ID`, `C_GREETING_ID`, `C_INVOICESCHEDULE_ID`, `C_PAYMENTTERM_ID`, `C_TAXGROUP_ID`, `DEFAULT1099BOX_ID`, `INVOICE_PRINTFORMAT_ID`, `LOGO_ID`, `M_DISCOUNTSCHEMA_ID`, `M_PRICELIST_ID`, `PO_DISCOUNTSCHEMA_ID`, `PO_PAYMENTTERM_ID`, `PO_PRICELIST_ID`, `SALESREP_ID` (CON-4411 to CON-4430; tests: not run 20).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BPARTNER_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BPARTNER` — [model page](../../target/silver/tables/adempiere__c_bpartner.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bpartner-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
