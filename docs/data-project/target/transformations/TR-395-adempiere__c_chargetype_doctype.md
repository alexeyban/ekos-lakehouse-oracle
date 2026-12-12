---
title: "TR-395 ADEMPIERE__C_CHARGETYPE_DOCTYPE"
order: 794
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0bbbd0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-395 ADEMPIERE__C_CHARGETYPE_DOCTYPE

How `silver_ADEMPIERE.C_CHARGETYPE_DOCTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-395 |
| Input | `bronze_idem_ADEMPIERE.C_CHARGETYPE_DOCTYPE` (from [ADEMPIERE.C_CHARGETYPE_DOCTYPE](../../source/data-model/c/c_chargetype_doctype.md)) |
| Output | `silver_ADEMPIERE.C_CHARGETYPE_DOCTYPE` — [model page](../../target/silver/tables/adempiere__c_chargetype_doctype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CHARGETYPE_DOCTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CHARGETYPE_ID`, `C_DOCTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CHARGETYPE_ID`, `C_DOCTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISALLOWNEGATIVE` = computed as `CASE "ISALLOWNEGATIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISALLOWPOSITIVE` = computed as `CASE "ISALLOWPOSITIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_CHARGETYPE_ID`, `C_DOCTYPE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_CHARGETYPE_DOCTYPE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1788 | `silver_ADEMPIERE.C_CHARGETYPE_DOCTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CHARGETYPE_ID`, `C_DOCTYPE_ID`, `ISACTIVE`, `ISALLOWNEGATIVE`, `ISALLOWPOSITIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2632 | `silver_ADEMPIERE.C_CHARGETYPE_DOCTYPE` has one row per `C_CHARGETYPE_ID`, `C_DOCTYPE_ID`. | unique combination (C_CHARGETYPE_ID, C_DOCTYPE_ID): not run |
| CON-4543 | `ADEMPIERE__C_CHARGETYPE_DOCTYPE`.`C_CHARGETYPE_ID` references ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID". | relationships → ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID": not run |
| CON-4544 | `ADEMPIERE__C_CHARGETYPE_DOCTYPE`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CHARGETYPE_ID, C_DOCTYPE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CHARGETYPE_DOCTYPE` — [model page](../../target/silver/tables/adempiere__c_chargetype_doctype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_chargetype_doctype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
