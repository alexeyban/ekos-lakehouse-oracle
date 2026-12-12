---
title: "TR-093 ADEMPIERE__AD_PACKAGE_IMP_INST"
order: 492
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e8c8c3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-093 ADEMPIERE__AD_PACKAGE_IMP_INST

How `silver_ADEMPIERE.AD_PACKAGE_IMP_INST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-093 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_INST` (from [ADEMPIERE.AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md)) |
| Output | `silver_ADEMPIERE.AD_PACKAGE_IMP_INST` — [model page](../../target/silver/tables/adempiere__ad_package_imp_inst.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_INST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PACKAGE_IMP_INST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PACKAGE_IMP_INST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `UNINSTALL` = computed as `CASE "UNINSTALL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_PACKAGE_IMP_INST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `PK_STATUS`, `RELEASENO`, `PK_VERSION`, `VERSION` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1487 | `silver_ADEMPIERE.AD_PACKAGE_IMP_INST`: `AD_PACKAGE_IMP_INST_ID`, `CREATED`, `UPDATED` never NULL. | not_null (3 columns): not run 3 |
| CON-2333 | `silver_ADEMPIERE.AD_PACKAGE_IMP_INST` has one row per `AD_PACKAGE_IMP_INST_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PACKAGE_IMP_INST_ID; rows deleted in the source (tombstones).
- 4 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_IMP_INST` — [model page](../../target/silver/tables/adempiere__ad_package_imp_inst.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_package_imp_inst-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
