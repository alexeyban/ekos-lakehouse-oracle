---
title: "TR-380 ADEMPIERE__C_BP_SHIPPINGACCT"
order: 779
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1bee63
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-380 ADEMPIERE__C_BP_SHIPPINGACCT

How `silver_ADEMPIERE.C_BP_SHIPPINGACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-380 |
| Input | `bronze_idem_ADEMPIERE.C_BP_SHIPPINGACCT` (from [ADEMPIERE.C_BP_SHIPPINGACCT](../../source/data-model/c/c_bp_shippingacct.md)) |
| Output | `silver_ADEMPIERE.C_BP_SHIPPINGACCT` — [model page](../../target/silver/tables/adempiere__c_bp_shippingacct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_SHIPPINGACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BP_SHIPPINGACCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BP_SHIPPINGACCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_BP_SHIPPINGACCT_ID`, `C_BP_SHIPPINGACCT_UU`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `CREATED`, `CREATEDBY`, `DUTIESSHIPPERACCOUNT`, `M_SHIPPINGPROCESSOR_ID`, `SHIPPERACCOUNT`, `UPDATED` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1773 | `silver_ADEMPIERE.C_BP_SHIPPINGACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BP_SHIPPINGACCT_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2617 | `silver_ADEMPIERE.C_BP_SHIPPINGACCT` has one row per `C_BP_SHIPPINGACCT_ID`. | unique: not run |
| CON-4479 | `ADEMPIERE__C_BP_SHIPPINGACCT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4480 | `ADEMPIERE__C_BP_SHIPPINGACCT`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4481 | `ADEMPIERE__C_BP_SHIPPINGACCT`.`M_SHIPPINGPROCESSOR_ID` references ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID". | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_SHIPPINGACCT_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BP_SHIPPINGACCT` — [model page](../../target/silver/tables/adempiere__c_bp_shippingacct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bp_shippingacct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
