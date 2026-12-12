---
title: "TR-180 ADEMPIERE__AD_TREE"
order: 579
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3f0327
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-180 ADEMPIERE__AD_TREE

How `silver_ADEMPIERE.AD_TREE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-180 |
| Input | `bronze_idem_ADEMPIERE.AD_TREE` (from [ADEMPIERE.AD_TREE](../../source/data-model/ad/ad_tree.md)) |
| Output | `silver_ADEMPIERE.AD_TREE` — [model page](../../target/silver/tables/adempiere__ad_tree.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TREE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TREE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TREE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISALLNODES`, `PROCESSING`, `ISDEFAULT`, `ISTREEDRIVENBYVALUE`, `ISLOADALLNODESIMMEDIATELY`, `ISVALUEDISPLAYED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_TREE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `TREETYPE`, `AD_TREE_UU`, `AD_TABLE_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-104 | `ADEMPIERE__AD_TREE`.`TREETYPE`: accepted values `AY` Activity, `BB` BoM, `BP` BPartner, `CC` CM Container, `CM` CM Media, `CS` CM Container Stage, `CT` CM Template, `EV` Element Value, `MC` Campaign, `MM` Menu, `OO` Organization, `PC` Product Category, `PJ` Project, `PR` Product, `SR` Sales Region, `TL` Custom Table, `U1` User 1, `U2` User 2, `U3` User 3, `U4` User 4 (from application code). | accepted values `AY` Activity, `BB` BoM, `BP` BPartner, `CC` CM Container, `CM` CM Media, `CS` CM Container Stage, `CT` CM Template, `EV` Element Value, `MC` Campaign, `MM` Menu, `OO` Organization, `PC` Product Category, `PJ` Project, `PR` Product, `SR` Sales Region, `TL` Custom Table, `U1` User 1, `U2` User 2, `U3` User 3, `U4` User 4: not run |
| CON-1574 | `silver_ADEMPIERE.AD_TREE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISALLNODES`, `ISDEFAULT`, `ISLOADALLNODESIMMEDIATELY`, `ISTREEDRIVENBYVALUE`, `ISVALUEDISPLAYED`, `NAME`, `TREETYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2419 | `silver_ADEMPIERE.AD_TREE` has one row per `AD_TREE_ID`. | unique: not run |
| CON-3702 | `ADEMPIERE__AD_TREE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3703 | `ADEMPIERE__AD_TREE`.`PARENT_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TREE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TREE` — [model page](../../target/silver/tables/adempiere__ad_tree.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_tree-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
