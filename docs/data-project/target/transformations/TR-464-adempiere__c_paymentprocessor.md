---
title: "TR-464 ADEMPIERE__C_PAYMENTPROCESSOR"
order: 863
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3025bf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-464 ADEMPIERE__C_PAYMENTPROCESSOR

|  |  |
|---|---|
| ID | TR-464 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENTPROCESSOR` (from [ADEMPIERE.C_PAYMENTPROCESSOR](../../source/tables/adempiere.c_paymentprocessor.md)) |
| Output | `silver_ADEMPIERE.C_PAYMENTPROCESSOR` — [model page](../../target/silver/tables/adempiere__c_paymentprocessor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYMENTPROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYMENTPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYMENTPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ACCEPTVISA` = computed as `CASE "ACCEPTVISA" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ACCEPTMC` = computed as `CASE "ACCEPTMC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ACCEPTAMEX` = computed as `CASE "ACCEPTAMEX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ACCEPTDINERS` = computed as `CASE "ACCEPTDINERS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ACCEPTDISCOVER` = computed as `CASE "ACCEPTDISCOVER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ACCEPTCORPORATE` = computed as `CASE "ACCEPTCORPORATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ACCEPTCHECK` = computed as `CASE "ACCEPTCHECK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ACCEPTATM` = computed as `CASE "ACCEPTATM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `REQUIREVV` = computed as `CASE "REQUIREVV" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ACCEPTDIRECTDEBIT` = computed as `CASE "ACCEPTDIRECTDEBIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ACCEPTDIRECTDEPOSIT` = computed as `CASE "ACCEPTDIRECTDEPOSIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
22. (result) Pass through `C_PAYMENTPROCESSOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_BANKACCOUNT_ID`, `AD_SEQUENCE_ID`, `PAYPROCESSORCLASS` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-305 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`TRXTYPE`: accepted_values ['A', 'C', 'D', 'F', 'S', 'V'] (from application code). | accepted_values ['A', 'C', 'D', 'F', 'S', 'V']: not run |
| CON-1316 | `silver_ADEMPIERE.C_PAYMENTPROCESSOR`: `ACCEPTAMEX`, `ACCEPTATM`, `ACCEPTCHECK`, `ACCEPTCORPORATE`, `ACCEPTDINERS`, `ACCEPTDIRECTDEBIT`, `ACCEPTDIRECTDEPOSIT`, `ACCEPTDISCOVER`, `ACCEPTMC`, `ACCEPTVISA`, `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMISSION`, `COSTPERTRX`, `CREATED`, `CREATEDBY`, `C_PAYMENTPROCESSOR_ID`, `ISACTIVE`, `NAME`, `REQUIREVV`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2160 | `silver_ADEMPIERE.C_PAYMENTPROCESSOR` has one row per `C_PAYMENTPROCESSOR_ID`. | unique: not run |
| CON-4346 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`AD_SEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |
| CON-4347 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4348 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYMENTPROCESSOR_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENTPROCESSOR` — [model page](../../target/silver/tables/adempiere__c_paymentprocessor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_paymentprocessor-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
