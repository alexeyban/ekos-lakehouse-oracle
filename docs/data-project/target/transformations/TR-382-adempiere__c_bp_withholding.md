---
title: "TR-382 ADEMPIERE__C_BP_WITHHOLDING"
order: 781
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0f7d91
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-382 ADEMPIERE__C_BP_WITHHOLDING

How `silver_ADEMPIERE.C_BP_WITHHOLDING` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-382 |
| Input | `bronze_idem_ADEMPIERE.C_BP_WITHHOLDING` (from [ADEMPIERE.C_BP_WITHHOLDING](../../source/data-model/c/c_bp_withholding.md)) |
| Output | `silver_ADEMPIERE.C_BP_WITHHOLDING` — [model page](../../target/silver/tables/adempiere__c_bp_withholding.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_WITHHOLDING`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISMANDATORYWITHHOLDING` = computed as `CASE "ISMANDATORYWITHHOLDING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISTEMPORARYEXEMPT` = computed as `CASE "ISTEMPORARYEXEMPT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_BPARTNER_ID`, `C_WITHHOLDING_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `EXEMPTREASON`, `C_BP_WITHHOLDING_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1775 | `silver_ADEMPIERE.C_BP_WITHHOLDING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_WITHHOLDING_ID`, `ISACTIVE`, `ISMANDATORYWITHHOLDING`, `ISTEMPORARYEXEMPT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2619 | `silver_ADEMPIERE.C_BP_WITHHOLDING` has one row per `C_BPARTNER_ID`, `C_WITHHOLDING_ID`. | unique combination (C_BPARTNER_ID, C_WITHHOLDING_ID): not run |
| CON-4487 | `ADEMPIERE__C_BP_WITHHOLDING`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4488 | `ADEMPIERE__C_BP_WITHHOLDING`.`C_WITHHOLDING_ID` references ADEMPIERE__C_WITHHOLDING."C_WITHHOLDING_ID". | relationships → ADEMPIERE__C_WITHHOLDING."C_WITHHOLDING_ID": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BP_WITHHOLDING` — [model page](../../target/silver/tables/adempiere__c_bp_withholding.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bp_withholding-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
