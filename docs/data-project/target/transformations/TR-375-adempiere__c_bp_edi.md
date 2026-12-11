---
title: "TR-375 ADEMPIERE__C_BP_EDI"
order: 774
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.19642e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-375 ADEMPIERE__C_BP_EDI

|  |  |
|---|---|
| ID | TR-375 |
| Input | `bronze_idem_ADEMPIERE.C_BP_EDI` (from [ADEMPIERE.C_BP_EDI](../../source/tables/adempiere.c_bp_edi.md)) |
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
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAUDITED` = computed as `CASE "ISAUDITED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINFOSENT` = computed as `CASE "ISINFOSENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `SENDINQUIRY` = computed as `CASE "SENDINQUIRY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `RECEIVEINQUIRYREPLY` = computed as `CASE "RECEIVEINQUIRYREPLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `SENDORDER` = computed as `CASE "SENDORDER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `RECEIVEORDERREPLY` = computed as `CASE "RECEIVEORDERREPLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `C_BP_EDI_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_BPARTNER_ID`, `M_WAREHOUSE_ID`, `EDITYPE` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-258 | `ADEMPIERE__C_BP_EDI`.`EDITYPE`: accepted_values ['E', 'M', 'X'] (from application code). | accepted_values ['E', 'M', 'X']: not run |
| CON-1227 | `silver_ADEMPIERE.C_BP_EDI`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SEQUENCE_ID`, `CREATED`, `CREATEDBY`, `CUSTOMERNO`, `C_BPARTNER_ID`, `C_BP_EDI_ID`, `EDITYPE`, `EMAIL_ERROR_TO`, `EMAIL_INFO_TO`, `ISACTIVE`, `ISAUDITED`, `ISINFOSENT`, `M_WAREHOUSE_ID`, `NAME`, `RECEIVEINQUIRYREPLY`, `RECEIVEORDERREPLY`, `SENDINQUIRY`, `SENDORDER`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2071 | `silver_ADEMPIERE.C_BP_EDI` has one row per `C_BP_EDI_ID`. | unique: not run |
| CON-3906 | `ADEMPIERE__C_BP_EDI`.`AD_SEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |
| CON-3907 | `ADEMPIERE__C_BP_EDI`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3908 | `ADEMPIERE__C_BP_EDI`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_EDI_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BP_EDI` — [model page](../../target/silver/tables/adempiere__c_bp_edi.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bp_edi-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
