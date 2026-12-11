---
title: "TR-365 ADEMPIERE__C_BANKSTATEMENT"
order: 764
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ad9da1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-365 ADEMPIERE__C_BANKSTATEMENT

|  |  |
|---|---|
| ID | TR-365 |
| Input | `bronze_idem_ADEMPIERE.C_BANKSTATEMENT` (from [ADEMPIERE.C_BANKSTATEMENT](../../source/tables/adempiere.c_bankstatement.md)) |
| Output | `silver_ADEMPIERE.C_BANKSTATEMENT` — [model page](../../target/silver/tables/adempiere__c_bankstatement.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKSTATEMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `CREATEFROM` = computed as `CASE "CREATEFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_BANKSTATEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BANKACCOUNT_ID`, `NAME`, `DESCRIPTION`, `STATEMENTDATE`, `BEGINNINGBALANCE` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-240 | `ADEMPIERE__C_BANKSTATEMENT`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-241 | `ADEMPIERE__C_BANKSTATEMENT`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1217 | `silver_ADEMPIERE.C_BANKSTATEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BANKACCOUNT_ID`, `C_BANKSTATEMENT_ID`, `C_DOCTYPE_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ENDINGBALANCE`, `ISACTIVE`, `ISAPPROVED`, `ISMANUAL`, `NAME`, `POSTED`, `PROCESSED`, `STATEMENTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-2061 | `silver_ADEMPIERE.C_BANKSTATEMENT` has one row per `C_BANKSTATEMENT_ID`. | unique: not run |
| CON-3849 | `ADEMPIERE__C_BANKSTATEMENT`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-3850 | `ADEMPIERE__C_BANKSTATEMENT`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BANKSTATEMENT` — [model page](../../target/silver/tables/adempiere__c_bankstatement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bankstatement-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
