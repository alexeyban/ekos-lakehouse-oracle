---
title: "TR-358 ADEMPIERE__C_ALLOCATIONHDR"
order: 757
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.dd8be7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-358 ADEMPIERE__C_ALLOCATIONHDR

|  |  |
|---|---|
| ID | TR-358 |
| Input | `bronze_idem_ADEMPIERE.C_ALLOCATIONHDR` (from [ADEMPIERE.C_ALLOCATIONHDR](../../source/tables/adempiere.c_allocationhdr.md)) |
| Output | `silver_ADEMPIERE.C_ALLOCATIONHDR` — [model page](../../target/silver/tables/adempiere__c_allocationhdr.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ALLOCATIONHDR`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_ALLOCATIONHDR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DESCRIPTION`, `DATETRX`, `DATEACCT`, `C_CURRENCY_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-236 | `ADEMPIERE__C_ALLOCATIONHDR`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-237 | `ADEMPIERE__C_ALLOCATIONHDR`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1210 | `silver_ADEMPIERE.C_ALLOCATIONHDR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `APPROVALAMT`, `CREATED`, `CREATEDBY`, `C_ALLOCATIONHDR_ID`, `C_CURRENCY_ID`, `DATEACCT`, `DATETRX`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISMANUAL`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-2054 | `silver_ADEMPIERE.C_ALLOCATIONHDR` has one row per `C_ALLOCATIONHDR_ID`. | unique: not run |
| CON-3816 | `ADEMPIERE__C_ALLOCATIONHDR`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3817 | `ADEMPIERE__C_ALLOCATIONHDR`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-3818 | `ADEMPIERE__C_ALLOCATIONHDR`.`REVERSAL_ID` references ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID". | relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID": not run |

## Error handling

- No row is dropped by a filter.
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ALLOCATIONHDR` — [model page](../../target/silver/tables/adempiere__c_allocationhdr.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_allocationhdr-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
