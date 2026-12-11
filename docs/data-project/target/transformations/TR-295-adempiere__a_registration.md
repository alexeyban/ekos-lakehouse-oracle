---
title: "TR-295 ADEMPIERE__A_REGISTRATION"
order: 694
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.bff5c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-295 ADEMPIERE__A_REGISTRATION

|  |  |
|---|---|
| ID | TR-295 |
| Input | `bronze_idem_ADEMPIERE.A_REGISTRATION` (from [ADEMPIERE.A_REGISTRATION](../../source/tables/adempiere.a_registration.md)) |
| Output | `silver_ADEMPIERE.A_REGISTRATION` — [model page](../../target/silver/tables/adempiere__a_registration.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_REGISTRATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_REGISTRATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_REGISTRATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISREGISTERED` = computed as `CASE "ISREGISTERED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINPRODUCTION` = computed as `CASE "ISINPRODUCTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISALLOWPUBLISH` = computed as `CASE "ISALLOWPUBLISH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `A_REGISTRATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `A_ASSET_ID`, `M_PRODUCT_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1148 | `silver_ADEMPIERE.A_REGISTRATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_REGISTRATION_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISALLOWPUBLISH`, `ISINPRODUCTION`, `ISREGISTERED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-1992 | `silver_ADEMPIERE.A_REGISTRATION` has one row per `A_REGISTRATION_ID`. | unique: not run |
| CON-3585 | `ADEMPIERE__A_REGISTRATION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3586 | `ADEMPIERE__A_REGISTRATION`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3587 | `ADEMPIERE__A_REGISTRATION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3588 | `ADEMPIERE__A_REGISTRATION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_REGISTRATION_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_REGISTRATION` — [model page](../../target/silver/tables/adempiere__a_registration.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_registration-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
