---
title: "TR-379 ADEMPIERE__C_BP_RELATION"
order: 778
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c276aa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-379 ADEMPIERE__C_BP_RELATION

How `silver_ADEMPIERE.C_BP_RELATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-379 |
| Input | `bronze_idem_ADEMPIERE.C_BP_RELATION` (from [ADEMPIERE.C_BP_RELATION](../../source/data-model/c/c_bp_relation.md)) |
| Output | `silver_ADEMPIERE.C_BP_RELATION` — [model page](../../target/silver/tables/adempiere__c_bp_relation.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_RELATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BP_RELATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BP_RELATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSHIPTO` = computed as `CASE "ISSHIPTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISBILLTO` = computed as `CASE "ISBILLTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPAYFROM` = computed as `CASE "ISPAYFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISREMITTO` = computed as `CASE "ISREMITTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `C_BP_RELATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_BPARTNERRELATION_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1772 | `silver_ADEMPIERE.C_BP_RELATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNERRELATION_ID`, `C_BPARTNERRELATION_LOCATION_ID`, `C_BPARTNER_ID`, `C_BP_RELATION_ID`, `ISACTIVE`, `ISBILLTO`, `ISPAYFROM`, `ISREMITTO`, `ISSHIPTO`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2616 | `silver_ADEMPIERE.C_BP_RELATION` has one row per `C_BP_RELATION_ID`. | unique: not run |
| CON-4475 | `ADEMPIERE__C_BP_RELATION`.`C_BPARTNERRELATION_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4476 | `ADEMPIERE__C_BP_RELATION`.`C_BPARTNERRELATION_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4477 | `ADEMPIERE__C_BP_RELATION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4478 | `ADEMPIERE__C_BP_RELATION`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_RELATION_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BP_RELATION` — [model page](../../target/silver/tables/adempiere__c_bp_relation.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bp_relation-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
