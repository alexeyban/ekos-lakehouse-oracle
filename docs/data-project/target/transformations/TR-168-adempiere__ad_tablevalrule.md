---
title: "TR-168 ADEMPIERE__AD_TABLEVALRULE"
order: 567
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2839dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-168 ADEMPIERE__AD_TABLEVALRULE

How `silver_ADEMPIERE.AD_TABLEVALRULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-168 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLEVALRULE` (from [ADEMPIERE.AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md)) |
| Output | `silver_ADEMPIERE.AD_TABLEVALRULE` — [model page](../../target/silver/tables/adempiere__ad_tablevalrule.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLEVALRULE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TABLEVALRULE_UU`, `DESCRIPTION`, `AD_TABLE_ID`, `CODE`, `AD_ROLE_ID`, `AD_USER_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1562 | `silver_ADEMPIERE.AD_TABLEVALRULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CODE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_TABLEVALRULE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_TABLE_ID`, `AD_USER_ID`, `CREATEDBY`, `UPDATEDBY` (CON-3662 to CON-3668; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TABLEVALRULE` — [model page](../../target/silver/tables/adempiere__ad_tablevalrule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_tablevalrule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
