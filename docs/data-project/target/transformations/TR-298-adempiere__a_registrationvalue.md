---
title: "TR-298 ADEMPIERE__A_REGISTRATIONVALUE"
order: 697
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.5cfb8f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-298 ADEMPIERE__A_REGISTRATIONVALUE

How `silver_ADEMPIERE.A_REGISTRATIONVALUE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-298 |
| Input | `bronze_idem_ADEMPIERE.A_REGISTRATIONVALUE` (from [ADEMPIERE.A_REGISTRATIONVALUE](../../source/data-model/a/a_registrationvalue.md)) |
| Output | `silver_ADEMPIERE.A_REGISTRATIONVALUE` — [model page](../../target/silver/tables/adempiere__a_registrationvalue.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_REGISTRATIONVALUE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_REGISTRATION_ID`, `A_REGISTRATIONATTRIBUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_REGISTRATION_ID`, `A_REGISTRATIONATTRIBUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_REGISTRATION_ID`, `A_REGISTRATIONATTRIBUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `A_REGISTRATIONVALUE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1692 | `silver_ADEMPIERE.A_REGISTRATIONVALUE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_REGISTRATIONATTRIBUTE_ID`, `A_REGISTRATION_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2536 | `silver_ADEMPIERE.A_REGISTRATIONVALUE` has one row per `A_REGISTRATION_ID`, `A_REGISTRATIONATTRIBUTE_ID`. | unique combination (A_REGISTRATION_ID, A_REGISTRATIONATTRIBUTE_ID): not run |
| CON-4134 | `ADEMPIERE__A_REGISTRATIONVALUE`.`A_REGISTRATIONATTRIBUTE_ID` references ADEMPIERE__A_REGISTRATIONATTRIBUTE."A_REGISTRATIONATTRIBUTE_ID". | relationships → ADEMPIERE__A_REGISTRATIONATTRIBUTE."A_REGISTRATIONATTRIBUTE_ID": not run |
| CON-4135 | `ADEMPIERE__A_REGISTRATIONVALUE`.`A_REGISTRATION_ID` references ADEMPIERE__A_REGISTRATION."A_REGISTRATION_ID". | relationships → ADEMPIERE__A_REGISTRATION."A_REGISTRATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_REGISTRATION_ID, A_REGISTRATIONATTRIBUTE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_REGISTRATIONVALUE` — [model page](../../target/silver/tables/adempiere__a_registrationvalue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_registrationvalue-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
