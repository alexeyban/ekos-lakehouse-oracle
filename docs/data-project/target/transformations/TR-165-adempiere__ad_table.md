---
title: "TR-165 ADEMPIERE__AD_TABLE"
order: 564
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.eea18b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-165 ADEMPIERE__AD_TABLE

How `silver_ADEMPIERE.AD_TABLE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-165 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLE` (from [ADEMPIERE.AD_TABLE](../../source/data-model/ad/ad_table.md)) |
| Output | `silver_ADEMPIERE.AD_TABLE` — [model page](../../target/silver/tables/adempiere__ad_table.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 10 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISVIEW`, `ISSECURITYENABLED`, `ISDELETEABLE`, `ISHIGHVOLUME`, `ISCHANGELOG`, `ISCENTRALLYMAINTAINED`, `PROCESSING`, `ISSHOWINDRILLOPTIONS`, `ISPARTITION`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_TABLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `TABLENAME`, `ACCESSLEVEL` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-095 | `ADEMPIERE__AD_TABLE`.`ACCESSLEVEL`: accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All (from application code). | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All: not run |
| CON-096 | `ADEMPIERE__AD_TABLE`.`REPLICATIONTYPE`: accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference (from application code). | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference: not run |
| CON-1559 | `silver_ADEMPIERE.AD_TABLE`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISCHANGELOG`, `ISDELETEABLE`, `ISHIGHVOLUME`, `ISPARTITION`, `ISSECURITYENABLED`, `ISVIEW`, `NAME`, `REPLICATIONTYPE`, `TABLENAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-2405 | `silver_ADEMPIERE.AD_TABLE` has one row per `AD_TABLE_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_TABLE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_VAL_RULE_ID`, `AD_WINDOW_ID`, `ENTITYTYPE`, `PO_WINDOW_ID` (CON-3650 to CON-3655; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TABLE` — [model page](../../target/silver/tables/adempiere__ad_table.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_table-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
