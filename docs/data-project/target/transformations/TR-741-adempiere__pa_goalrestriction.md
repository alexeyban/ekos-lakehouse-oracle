---
title: "TR-741 ADEMPIERE__PA_GOALRESTRICTION"
order: 1140
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.eb120b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-741 ADEMPIERE__PA_GOALRESTRICTION

|  |  |
|---|---|
| ID | TR-741 |
| Input | `bronze_idem_ADEMPIERE.PA_GOALRESTRICTION` (from [ADEMPIERE.PA_GOALRESTRICTION](../../source/tables/adempiere.pa_goalrestriction.md)) |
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
| BR-452 | `ADEMPIERE__PA_GOALRESTRICTION`.`GOALRESTRICTIONTYPE`: accepted_values ['B', 'C', 'G', 'O', 'P'] (from application code). | accepted_values ['B', 'C', 'G', 'O', 'P']: not run |
| CON-1591 | `silver_ADEMPIERE.PA_GOALRESTRICTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GOALRESTRICTIONTYPE`, `ISACTIVE`, `NAME`, `PA_GOALRESTRICTION_ID`, `PA_GOAL_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2434 | `silver_ADEMPIERE.PA_GOALRESTRICTION` has one row per `PA_GOALRESTRICTION_ID`. | unique: not run |
| CON-5517 | `ADEMPIERE__PA_GOALRESTRICTION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5518 | `ADEMPIERE__PA_GOALRESTRICTION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5519 | `ADEMPIERE__PA_GOALRESTRICTION`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-5520 | `ADEMPIERE__PA_GOALRESTRICTION`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-5521 | `ADEMPIERE__PA_GOALRESTRICTION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5522 | `ADEMPIERE__PA_GOALRESTRICTION`.`ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5523 | `ADEMPIERE__PA_GOALRESTRICTION`.`PA_GOAL_ID` references ADEMPIERE__PA_GOAL."PA_GOAL_ID". | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_GOALRESTRICTION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_GOALRESTRICTION` — [model page](../../target/silver/tables/adempiere__pa_goalrestriction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_goalrestriction-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
