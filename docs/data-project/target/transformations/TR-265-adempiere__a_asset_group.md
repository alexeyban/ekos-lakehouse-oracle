---
title: "TR-265 ADEMPIERE__A_ASSET_GROUP"
order: 664
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d19de2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-265 ADEMPIERE__A_ASSET_GROUP

|  |  |
|---|---|
| ID | TR-265 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_GROUP` (from [ADEMPIERE.A_ASSET_GROUP](../../source/tables/adempiere.a_asset_group.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_GROUP` — [model page](../../target/silver/tables/adempiere__a_asset_group.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_GROUP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_GROUP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_GROUP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISOWNED` = computed as `CASE "ISOWNED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISDEPRECIATED` = computed as `CASE "ISDEPRECIATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISONEASSETPERUOM` = computed as `CASE "ISONEASSETPERUOM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISCREATEASACTIVE` = computed as `CASE "ISCREATEASACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISTRACKISSUES` = computed as `CASE "ISTRACKISSUES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISFIXEDASSET` = computed as `CASE "ISFIXEDASSET" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `A_ASSET_GROUP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `A_ASSET_GROUP_UU`, `A_ASSET_CLASS_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1118 | `silver_ADEMPIERE.A_ASSET_GROUP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_GROUP_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCREATEASACTIVE`, `ISDEFAULT`, `ISDEPRECIATED`, `ISONEASSETPERUOM`, `ISOWNED`, `ISTRACKISSUES`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-1963 | `silver_ADEMPIERE.A_ASSET_GROUP` has one row per `A_ASSET_GROUP_ID`. | unique: not run |
| CON-3502 | `ADEMPIERE__A_ASSET_GROUP`.`A_ASSET_CLASS_ID` references ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID". | relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID": not run |
| CON-3503 | `ADEMPIERE__A_ASSET_GROUP`.`A_ASSET_TYPE_ID` references ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID". | relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_GROUP_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_ASSET_GROUP` — [model page](../../target/silver/tables/adempiere__a_asset_group.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_group-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
