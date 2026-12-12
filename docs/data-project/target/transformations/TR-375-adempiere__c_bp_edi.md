---
title: "TR-375 ADEMPIERE__C_BP_EDI"
order: 774
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d66941
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-375 ADEMPIERE__C_BP_EDI

How `silver_ADEMPIERE.C_BP_EDI` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-375 |
| Input | `bronze_idem_ADEMPIERE.C_BP_EDI` (from [ADEMPIERE.C_BP_EDI](../../source/data-model/c/c_bp_edi.md)) |
| Output | `silver_ADEMPIERE.C_BP_EDI` — [model page](../../target/silver/tables/adempiere__c_bp_edi.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_EDI`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BP_EDI_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BP_EDI_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISAUDITED`, `ISINFOSENT`, `SENDINQUIRY`, `RECEIVEINQUIRYREPLY`, `SENDORDER`, `RECEIVEORDERREPLY`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_BP_EDI_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_BPARTNER_ID`, `M_WAREHOUSE_ID`, `EDITYPE` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1768 | `silver_ADEMPIERE.C_BP_EDI`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SEQUENCE_ID`, `CREATED`, `CREATEDBY`, `CUSTOMERNO`, `C_BPARTNER_ID`, `C_BP_EDI_ID`, `EDITYPE`, `EMAIL_ERROR_TO`, `EMAIL_INFO_TO`, `ISACTIVE`, `ISAUDITED`, `ISINFOSENT`, `M_WAREHOUSE_ID`, `NAME`, `RECEIVEINQUIRYREPLY`, `RECEIVEORDERREPLY`, `SENDINQUIRY`, `SENDORDER`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-258 | `ADEMPIERE__C_BP_EDI`.`EDITYPE`: accepted values `E` EDIFACT, `M` Email EDI, `X` ASC X12 (from application code). | accepted values `E` EDIFACT, `M` Email EDI, `X` ASC X12: not run |
| CON-2612 | `silver_ADEMPIERE.C_BP_EDI` has one row per `C_BP_EDI_ID`. | unique: not run |
| CON-4447 | `ADEMPIERE__C_BP_EDI`.`AD_SEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |
| CON-4448 | `ADEMPIERE__C_BP_EDI`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4449 | `ADEMPIERE__C_BP_EDI`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_EDI_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BP_EDI` — [model page](../../target/silver/tables/adempiere__c_bp_edi.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bp_edi-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
