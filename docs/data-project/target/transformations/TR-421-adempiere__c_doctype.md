---
title: "TR-421 ADEMPIERE__C_DOCTYPE"
order: 820
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.957ec1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-421 ADEMPIERE__C_DOCTYPE

How `silver_ADEMPIERE.C_DOCTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-421 |
| Input | `bronze_idem_ADEMPIERE.C_DOCTYPE` (from [ADEMPIERE.C_DOCTYPE](../../source/data-model/c/c_doctype.md)) |
| Output | `silver_ADEMPIERE.C_DOCTYPE` — [model page](../../target/silver/tables/adempiere__c_doctype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DOCTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DOCTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DOCTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 20 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSOTRX`, `HASPROFORMA`, `ISDOCNOCONTROLLED`, `HASCHARGES`, `ISDEFAULT`, `ISDEFAULTCOUNTERDOC`, `ISSHIPCONFIRM`, `ISPICKQACONFIRM`, `ISINTRANSIT`, `ISSPLITWHENDIFFERENCE`, `ISCREATECOUNTER`, `ISINDEXED`, `ISOVERWRITESEQONCOMPLETE`, `ISOVERWRITEDATEONCOMPLETE`, `ISPREPARESPLITDOCUMENT`, `ISCHARGEORPRODUCTMANDATORY`, `ISNOPRICELISTCHECK`, `ISAUTOGENERATEINOUT`, `ISAUTOGENERATEINVOICE`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_DOCTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `PRINTNAME`, `DESCRIPTION`, `DOCBASETYPE`, `DOCSUBTYPESO` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1814 | `silver_ADEMPIERE.C_DOCTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DOCBASETYPE`, `DOCUMENTCOPIES`, `GL_CATEGORY_ID`, `HASCHARGES`, `ISACTIVE`, `ISAUTOGENERATEINOUT`, `ISAUTOGENERATEINVOICE`, `ISCREATECOUNTER`, `ISDEFAULT`, `ISDEFAULTCOUNTERDOC`, `ISDOCNOCONTROLLED`, `ISINDEXED`, `ISINTRANSIT`, `ISPICKQACONFIRM`, `ISPREPARESPLITDOCUMENT`, `ISSHIPCONFIRM`, `ISSOTRX`, `ISSPLITWHENDIFFERENCE`, `NAME`, `PRINTNAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (27 columns): not run 27 |
| CON-2658 | `silver_ADEMPIERE.C_DOCTYPE` has one row per `C_DOCTYPE_ID`. | unique: not run |
| CON-271 | `ADEMPIERE__C_DOCTYPE`.`DOCBASETYPE`: accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order (from application code). | accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order: not run |
| CON-272 | `ADEMPIERE__C_DOCTYPE`.`DOCSUBTYPEINV`: accepted values `CA` Cost Adjustment, `IU` Internal Use Inventory, `PI` Physical Inventory (from application code). | accepted values `CA` Cost Adjustment, `IU` Internal Use Inventory, `PI` Physical Inventory: not run |
| CON-273 | `ADEMPIERE__C_DOCTYPE`.`DOCSUBTYPESO`: accepted values `OB` Quotation, `ON` Proposal, `PR` Prepay Order, `RM` Return Material, `SO` Standard Order, `WI` On Credit Order, `WP` Warehouse Order, `WR` POS Order (from application code). | accepted values `OB` Quotation, `ON` Proposal, `PR` Prepay Order, `RM` Return Material, `SO` Standard Order, `WI` On Credit Order, `WP` Warehouse Order, `WR` POS Order: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__C_DOCTYPE`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" on `AD_PRINTFORMAT_ID`, `C_DOCTYPEDIFFERENCE_ID`, `C_DOCTYPEINVOICE_ID`, `C_DOCTYPEPROFORMA_ID`, `C_DOCTYPESHIPMENT_ID`, `DEFINITESEQUENCE_ID`, `DOCNOSEQUENCE_ID`, `GL_CATEGORY_ID` (CON-4628 to CON-4635; tests: not run 8).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DOCTYPE_ID; rows deleted in the source (tombstones).
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_DOCTYPE` — [model page](../../target/silver/tables/adempiere__c_doctype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_doctype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
