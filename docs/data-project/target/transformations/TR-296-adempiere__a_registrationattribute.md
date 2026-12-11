---
title: "TR-296 ADEMPIERE__A_REGISTRATIONATTRIBUTE"
order: 695
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.905883
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-296 ADEMPIERE__A_REGISTRATIONATTRIBUTE

|  |  |
|---|---|
| ID | TR-296 |
| Input | `bronze_idem_ADEMPIERE.A_REGISTRATIONATTRIBUTE` (from [ADEMPIERE.A_REGISTRATIONATTRIBUTE](../../source/tables/adempiere.a_registrationattribute.md)) |
| Output | `silver_ADEMPIERE.A_REGISTRATIONATTRIBUTE` — [model page](../../target/silver/tables/adempiere__a_registrationattribute.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_REGISTRATIONATTRIBUTE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_REGISTRATIONATTRIBUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_REGISTRATIONATTRIBUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `A_REGISTRATIONATTRIBUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `SEQNO`, `AD_REFERENCE_ID`, `COLUMNNAME` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1149 | `silver_ADEMPIERE.A_REGISTRATIONATTRIBUTE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `A_REGISTRATIONATTRIBUTE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSELFSERVICE`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-1993 | `silver_ADEMPIERE.A_REGISTRATIONATTRIBUTE` has one row per `A_REGISTRATIONATTRIBUTE_ID`. | unique: not run |
| CON-3589 | `ADEMPIERE__A_REGISTRATIONATTRIBUTE`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3590 | `ADEMPIERE__A_REGISTRATIONATTRIBUTE`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_REGISTRATIONATTRIBUTE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_REGISTRATIONATTRIBUTE` — [model page](../../target/silver/tables/adempiere__a_registrationattribute.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_registrationattribute-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
