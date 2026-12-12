---
title: "TR-163 ADEMPIERE__AD_SYSTEM"
order: 562
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f142c2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-163 ADEMPIERE__AD_SYSTEM

How `silver_ADEMPIERE.AD_SYSTEM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-163 |
| Input | `bronze_idem_ADEMPIERE.AD_SYSTEM` (from [ADEMPIERE.AD_SYSTEM](../../source/data-model/ad/ad_system.md)) |
| Output | `silver_ADEMPIERE.AD_SYSTEM` — [model page](../../target/silver/tables/adempiere__ad_system.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SYSTEM`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISJUSTMIGRATED`, `ISAUTOERRORREPORT`, `PROCESSING`, `ISALLOWSTATISTICS`, `ISFAILONMISSINGMODELVALIDATOR`, `ISFAILONBUILDDIFFER`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_SYSTEM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `USERNAME`, `INFO`, `VERSION`, `RELEASENO` and 24 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-090 | `ADEMPIERE__AD_SYSTEM`.`REPLICATIONTYPE`: accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference (from application code). | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference: not run |
| CON-091 | `ADEMPIERE__AD_SYSTEM`.`SYSTEMSTATUS`: accepted values `E` Evaluation, `I` Implementation, `P` Production (from application code). | accepted values `E` Evaluation, `I` Implementation, `P` Production: not run |
| CON-1557 | `silver_ADEMPIERE.AD_SYSTEM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SYSTEM_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISALLOWSTATISTICS`, `ISAUTOERRORREPORT`, `ISFAILONBUILDDIFFER`, `ISFAILONMISSINGMODELVALIDATOR`, `NAME`, `REPLICATIONTYPE`, `SYSTEMSTATUS`, `UPDATED`, `UPDATEDBY`, `USERNAME` never NULL. | not_null (16 columns): not run 16 |
| CON-2403 | `silver_ADEMPIERE.AD_SYSTEM` has one row per `AD_SYSTEM_ID`, `AD_CLIENT_ID`. | unique combination (AD_SYSTEM_ID, AD_CLIENT_ID): not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SYSTEM` — [model page](../../target/silver/tables/adempiere__ad_system.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_system-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
