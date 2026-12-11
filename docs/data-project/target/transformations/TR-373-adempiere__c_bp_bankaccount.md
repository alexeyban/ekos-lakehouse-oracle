---
title: "TR-373 ADEMPIERE__C_BP_BANKACCOUNT"
order: 772
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f82cba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-373 ADEMPIERE__C_BP_BANKACCOUNT

|  |  |
|---|---|
| ID | TR-373 |
| Input | `bronze_idem_ADEMPIERE.C_BP_BANKACCOUNT` (from [ADEMPIERE.C_BP_BANKACCOUNT](../../source/tables/adempiere.c_bp_bankaccount.md)) |
| Output | `silver_ADEMPIERE.C_BP_BANKACCOUNT` — [model page](../../target/silver/tables/adempiere__c_bp_bankaccount.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_BANKACCOUNT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BP_BANKACCOUNT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BP_BANKACCOUNT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISACH` = computed as `CASE "ISACH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_BP_BANKACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `UPDATED`, `CREATEDBY`, `UPDATEDBY`, `C_BPARTNER_ID`, `C_BANK_ID`, `BANKACCOUNTTYPE`, `ROUTINGNO`, `ACCOUNTNO` and 22 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-253 | `ADEMPIERE__C_BP_BANKACCOUNT`.`BANKACCOUNTTYPE`: accepted_values ['B', 'C', 'D', 'S'] (from application code). | accepted_values ['B', 'C', 'D', 'S']: not run |
| BR-254 | `ADEMPIERE__C_BP_BANKACCOUNT`.`BPBANKACCTUSE`: accepted_values ['B', 'D', 'N', 'T'] (from application code). | accepted_values ['B', 'D', 'N', 'T']: not run |
| BR-255 | `ADEMPIERE__C_BP_BANKACCOUNT`.`CREDITCARDTYPE`: accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] (from application code). | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V']: not run |
| BR-256 | `ADEMPIERE__C_BP_BANKACCOUNT`.`R_AVSADDR`: accepted_values ['N', 'X', 'Y'] (from application code). | accepted_values ['N', 'X', 'Y']: not run |
| BR-257 | `ADEMPIERE__C_BP_BANKACCOUNT`.`R_AVSZIP`: accepted_values ['N', 'X', 'Y'] (from application code). | accepted_values ['N', 'X', 'Y']: not run |
| CON-1225 | `silver_ADEMPIERE.C_BP_BANKACCOUNT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BP_BANKACCOUNT_ID`, `ISACH`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2069 | `silver_ADEMPIERE.C_BP_BANKACCOUNT` has one row per `C_BP_BANKACCOUNT_ID`. | unique: not run |
| CON-3897 | `ADEMPIERE__C_BP_BANKACCOUNT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3898 | `ADEMPIERE__C_BP_BANKACCOUNT`.`C_BANK_ID` references ADEMPIERE__C_BANK."C_BANK_ID". | relationships → ADEMPIERE__C_BANK."C_BANK_ID": not run |
| CON-3899 | `ADEMPIERE__C_BP_BANKACCOUNT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3900 | `ADEMPIERE__C_BP_BANKACCOUNT`.`C_PAYMENTPROCESSOR_ID` references ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID". | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_BANKACCOUNT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BP_BANKACCOUNT` — [model page](../../target/silver/tables/adempiere__c_bp_bankaccount.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bp_bankaccount-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
