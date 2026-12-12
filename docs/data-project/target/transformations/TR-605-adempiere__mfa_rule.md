---
title: "TR-605 ADEMPIERE__MFA_RULE"
order: 1004
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.21d1a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-605 ADEMPIERE__MFA_RULE

How `silver_ADEMPIERE.MFA_RULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-605 |
| Input | `bronze_idem_ADEMPIERE.MFA_RULE` (from [ADEMPIERE.MFA_RULE](../../source/data-model/mfa/mfa_rule.md)) |
| Output | `silver_ADEMPIERE.MFA_RULE` — [model page](../../target/silver/tables/adempiere__mfa_rule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.MFA_RULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `MFA_RULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `MFA_RULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `MFA_RULE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HELP`, `MFA_RULE_UU`, `UPDATED`, `UPDATEDBY`, `MFA_METHOD_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1996 | `silver_ADEMPIERE.MFA_RULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MFA_METHOD_ID`, `MFA_RULE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2839 | `silver_ADEMPIERE.MFA_RULE` has one row per `MFA_RULE_ID`. | unique: not run |
| CON-5462 | `ADEMPIERE__MFA_RULE`.`MFA_METHOD_ID` references ADEMPIERE__MFA_METHOD."MFA_METHOD_ID". | relationships → ADEMPIERE__MFA_METHOD."MFA_METHOD_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each MFA_RULE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.MFA_RULE` — [model page](../../target/silver/tables/adempiere__mfa_rule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__mfa_rule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
