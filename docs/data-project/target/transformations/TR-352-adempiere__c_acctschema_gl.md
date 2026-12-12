---
title: "TR-352 ADEMPIERE__C_ACCTSCHEMA_GL"
order: 751
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.255b2a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-352 ADEMPIERE__C_ACCTSCHEMA_GL

How `silver_ADEMPIERE.C_ACCTSCHEMA_GL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-352 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_GL` (from [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/data-model/c/c_acctschema_gl.md)) |
| Output | `silver_ADEMPIERE.C_ACCTSCHEMA_GL` — [model page](../../target/silver/tables/adempiere__c_acctschema_gl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_GL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `USESUSPENSEBALANCING` = computed as `CASE "USESUSPENSEBALANCING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `USESUSPENSEERROR` = computed as `CASE "USESUSPENSEERROR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `USECURRENCYBALANCING` = computed as `CASE "USECURRENCYBALANCING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SUSPENSEBALANCING_ACCT`, `SUSPENSEERROR_ACCT`, `CURRENCYBALANCING_ACCT`, `RETAINEDEARNING_ACCT`, `INCOMESUMMARY_ACCT` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1745 | `silver_ADEMPIERE.C_ACCTSCHEMA_GL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMITMENTOFFSETSALES_ACCT`, `COMMITMENTOFFSET_ACCT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `INTERCOMPANYDUEFROM_ACCT`, `INTERCOMPANYDUETO_ACCT`, `ISACTIVE`, `PPVOFFSET_ACCT`, `UPDATED`, `UPDATEDBY`, `USECURRENCYBALANCING`, `USESUSPENSEBALANCING`, `USESUSPENSEERROR` never NULL. | not_null (16 columns): not run 16 |
| CON-2589 | `silver_ADEMPIERE.C_ACCTSCHEMA_GL` has one row per `C_ACCTSCHEMA_ID`. | unique: not run |

- **11 foreign key rules** of one kind, like `ADEMPIERE__C_ACCTSCHEMA_GL`.`COMMITMENTOFFSETSALES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" on `COMMITMENTOFFSETSALES_ACCT`, `COMMITMENTOFFSET_ACCT`, `CURRENCYBALANCING_ACCT`, `C_ACCTSCHEMA_ID`, `INCOMESUMMARY_ACCT`, `INTERCOMPANYDUEFROM_ACCT`, `INTERCOMPANYDUETO_ACCT`, `PPVOFFSET_ACCT`, `RETAINEDEARNING_ACCT`, `SUSPENSEBALANCING_ACCT`, `SUSPENSEERROR_ACCT` (CON-4325 to CON-4335; tests: not run 11).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ACCTSCHEMA_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ACCTSCHEMA_GL` — [model page](../../target/silver/tables/adempiere__c_acctschema_gl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_acctschema_gl-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
