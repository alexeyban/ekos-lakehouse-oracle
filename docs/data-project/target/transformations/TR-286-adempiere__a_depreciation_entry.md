---
title: "TR-286 ADEMPIERE__A_DEPRECIATION_ENTRY"
order: 685
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.5a277f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-286 ADEMPIERE__A_DEPRECIATION_ENTRY

|  |  |
|---|---|
| ID | TR-286 |
| Input | `bronze_idem_ADEMPIERE.A_DEPRECIATION_ENTRY` (from [ADEMPIERE.A_DEPRECIATION_ENTRY](../../source/tables/adempiere.a_depreciation_entry.md)) |
| Output | `silver_ADEMPIERE.A_DEPRECIATION_ENTRY` — [model page](../../target/silver/tables/adempiere__a_depreciation_entry.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_DEPRECIATION_ENTRY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_DEPRECIATION_ENTRY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_DEPRECIATION_ENTRY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `A_DEPRECIATION_ENTRY_ID`, `AD_CLIENT_ID`, `A_ENTRY_TYPE`, `C_CURRENCY_ID`, `C_PERIOD_ID`, `CREATEDBY`, `DATEDOC`, `DOCUMENTNO`, `UPDATEDBY`, `UPDATED`, `POSTINGTYPE`, `GL_CATEGORY_ID` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-212 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`A_ENTRY_TYPE`: accepted_values ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN'] (from application code). | accepted_values ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN']: not run |
| BR-213 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-214 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-215 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1139 | `silver_ADEMPIERE.A_DEPRECIATION_ENTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_DEPRECIATION_ENTRY_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `C_DOCTYPE_ID`, `C_PERIOD_ID`, `DATEACCT`, `DATEDOC`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `POSTED`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-1984 | `silver_ADEMPIERE.A_DEPRECIATION_ENTRY` has one row per `A_DEPRECIATION_ENTRY_ID`. | unique: not run |
| CON-3564 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3565 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3566 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-3567 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-3568 | `ADEMPIERE__A_DEPRECIATION_ENTRY`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_DEPRECIATION_ENTRY_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_DEPRECIATION_ENTRY` — [model page](../../target/silver/tables/adempiere__a_depreciation_entry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_depreciation_entry-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
