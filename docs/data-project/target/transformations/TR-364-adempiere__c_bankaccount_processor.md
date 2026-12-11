---
title: "TR-364 ADEMPIERE__C_BANKACCOUNT_PROCESSOR"
order: 763
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.5d8d72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-364 ADEMPIERE__C_BANKACCOUNT_PROCESSOR

|  |  |
|---|---|
| ID | TR-364 |
| Input | `bronze_idem_ADEMPIERE.C_BANKACCOUNT_PROCESSOR` (from [ADEMPIERE.C_BANKACCOUNT_PROCESSOR](../../source/tables/adempiere.c_bankaccount_processor.md)) |
| Output | `silver_ADEMPIERE.C_BANKACCOUNT_PROCESSOR` — [model page](../../target/silver/tables/adempiere__c_bankaccount_processor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKACCOUNT_PROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BANKACCOUNT_ID`, `C_PAYMENTPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BANKACCOUNT_ID`, `C_PAYMENTPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ACCEPTAMEX` = computed as `CASE "ACCEPTAMEX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ACCEPTATM` = computed as `CASE "ACCEPTATM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ACCEPTCHECK` = computed as `CASE "ACCEPTCHECK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ACCEPTCORPORATE` = computed as `CASE "ACCEPTCORPORATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ACCEPTDINERS` = computed as `CASE "ACCEPTDINERS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ACCEPTDIRECTDEBIT` = computed as `CASE "ACCEPTDIRECTDEBIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ACCEPTDIRECTDEPOSIT` = computed as `CASE "ACCEPTDIRECTDEPOSIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ACCEPTDISCOVER` = computed as `CASE "ACCEPTDISCOVER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ACCEPTMC` = computed as `CASE "ACCEPTMC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ACCEPTVISA` = computed as `CASE "ACCEPTVISA" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `REQUIREVV` = computed as `CASE "REQUIREVV" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
22. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_BANKACCOUNT_ID`, `C_BANKACCOUNT_PROCESSOR_UU`, `C_PAYMENTPROCESSOR_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PARTNERID`, `VENDORID`, `USERID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1216 | `silver_ADEMPIERE.C_BANKACCOUNT_PROCESSOR`: `ACCEPTAMEX`, `ACCEPTATM`, `ACCEPTCHECK`, `ACCEPTCORPORATE`, `ACCEPTDINERS`, `ACCEPTDIRECTDEBIT`, `ACCEPTDIRECTDEPOSIT`, `ACCEPTDISCOVER`, `ACCEPTMC`, `ACCEPTVISA`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BANKACCOUNT_ID`, `C_PAYMENTPROCESSOR_ID`, `ISACTIVE`, `PASSWORD`, `REQUIREVV`, `UPDATED`, `UPDATEDBY`, `USERID` never NULL. | not_null (22 columns): not run 22 |
| CON-2060 | `silver_ADEMPIERE.C_BANKACCOUNT_PROCESSOR` has one row per `C_BANKACCOUNT_ID`, `C_PAYMENTPROCESSOR_ID`. | unique combination (C_BANKACCOUNT_ID, C_PAYMENTPROCESSOR_ID): not run |
| CON-3846 | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-3847 | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3848 | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR`.`C_PAYMENTPROCESSOR_ID` references ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID". | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BANKACCOUNT_ID, C_PAYMENTPROCESSOR_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BANKACCOUNT_PROCESSOR` — [model page](../../target/silver/tables/adempiere__c_bankaccount_processor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bankaccount_processor-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
