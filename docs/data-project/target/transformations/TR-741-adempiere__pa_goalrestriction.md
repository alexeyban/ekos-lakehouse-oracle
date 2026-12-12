---
title: "TR-741 ADEMPIERE__PA_GOALRESTRICTION"
order: 1140
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cda4c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-741 ADEMPIERE__PA_GOALRESTRICTION

How `silver_ADEMPIERE.PA_GOALRESTRICTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-741 |
| Input | `bronze_idem_ADEMPIERE.PA_GOALRESTRICTION` (from [ADEMPIERE.PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md)) |
| Output | `silver_ADEMPIERE.PA_GOALRESTRICTION` — [model page](../../target/silver/tables/adempiere__pa_goalrestriction.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_GOALRESTRICTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_GOALRESTRICTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_GOALRESTRICTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_GOALRESTRICTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `GOALRESTRICTIONTYPE`, `PA_GOAL_ID`, `C_BPARTNER_ID`, `M_PRODUCT_ID` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2132 | `silver_ADEMPIERE.PA_GOALRESTRICTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GOALRESTRICTIONTYPE`, `ISACTIVE`, `NAME`, `PA_GOALRESTRICTION_ID`, `PA_GOAL_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2975 | `silver_ADEMPIERE.PA_GOALRESTRICTION` has one row per `PA_GOALRESTRICTION_ID`. | unique: not run |
| CON-452 | `ADEMPIERE__PA_GOALRESTRICTION`.`GOALRESTRICTIONTYPE`: accepted values `B` Business Partner, `C` Product Category, `G` Bus.Partner Group, `O` Organization, `P` Product (from application code). | accepted values `B` Business Partner, `C` Product Category, `G` Bus.Partner Group, `O` Organization, `P` Product: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__PA_GOALRESTRICTION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORG_ID`, `C_BPARTNER_ID`, `C_BP_GROUP_ID`, `M_PRODUCT_CATEGORY_ID`, `M_PRODUCT_ID`, `ORG_ID`, `PA_GOAL_ID` (CON-6058 to CON-6064; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_GOALRESTRICTION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_GOALRESTRICTION` — [model page](../../target/silver/tables/adempiere__pa_goalrestriction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_goalrestriction-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
