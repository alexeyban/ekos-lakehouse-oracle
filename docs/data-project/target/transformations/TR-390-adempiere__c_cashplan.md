---
title: "TR-390 ADEMPIERE__C_CASHPLAN"
order: 789
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a09132
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-390 ADEMPIERE__C_CASHPLAN

How `silver_ADEMPIERE.C_CASHPLAN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-390 |
| Input | `bronze_idem_ADEMPIERE.C_CASHPLAN` (from [ADEMPIERE.C_CASHPLAN](../../source/data-model/c/c_cashplan.md)) |
| Output | `silver_ADEMPIERE.C_CASHPLAN` — [model page](../../target/silver/tables/adempiere__c_cashplan.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CASHPLAN`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `CASHFLOWTYPE`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_CASHPLAN_ID`, `COPYFROM`, `C_PROJECT_ID`, `CREATED`, `CREATEDBY` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1783 | `silver_ADEMPIERE.C_CASHPLAN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CASHPLAN_ID`, `DATEDOC`, `DOCUMENTNO`, `GRANDTOTAL`, `ISACTIVE`, `ISAPPROVED`, `ISSOTRX`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2627 | `silver_ADEMPIERE.C_CASHPLAN` has one row per `C_CASHPLAN_ID`. | unique: not run |
| CON-263 | `ADEMPIERE__C_CASHPLAN`.`CASHFLOWTYPE`: accepted values `F` Financing, `I` Investment, `O` Operational (from application code). | accepted values `F` Financing, `I` Investment, `O` Operational: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__C_CASHPLAN`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_PROJECT_ID`, `USER1_ID`, `USER2_ID` (CON-4520 to CON-4526; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_CASHPLAN` — [model page](../../target/silver/tables/adempiere__c_cashplan.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_cashplan-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
