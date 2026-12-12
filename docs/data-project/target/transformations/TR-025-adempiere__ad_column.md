---
title: "TR-025 ADEMPIERE__AD_COLUMN"
order: 424
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.aacc7b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-025 ADEMPIERE__AD_COLUMN

How `silver_ADEMPIERE.AD_COLUMN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-025 |
| Input | `bronze_idem_ADEMPIERE.AD_COLUMN` (from [ADEMPIERE.AD_COLUMN](../../source/data-model/ad/ad_column.md)) |
| Output | `silver_ADEMPIERE.AD_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_column.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_COLUMN`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 17 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISKEY`, `ISPARENT`, `ISMANDATORY`, `ISUPDATEABLE`, `ISIDENTIFIER`, `ISTRANSLATED`, `ISENCRYPTED`, `ISSELECTIONCOLUMN`, `ISSYNCDATABASE`, `ISALWAYSUPDATEABLE`, `ISAUTOCOMPLETE`, `ISALLOWLOGGING`, `ISALLOWCOPY`, `ISSECURE`, `ISHTML`, `ISPARTITIONKEY`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_COLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `UPDATED`, `CREATEDBY`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `VERSION`, `ENTITYTYPE` and 34 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-018 | `ADEMPIERE__AD_COLUMN`.`FKCONSTRAINTTYPE`: accepted values `C` Cascade, `D` Do Not Create - Ignore, `M` Model Cascade, `N` No Action - Forbid Deletion, `O` Model No Action - Forbid Deletion, `S` Set Null, `T` Model Set Null (from application code). | accepted values `C` Cascade, `D` Do Not Create - Ignore, `M` Model Cascade, `N` No Action - Forbid Deletion, `O` Model No Action - Forbid Deletion, `S` Set Null, `T` Model Set Null: not run |
| CON-019 | `ADEMPIERE__AD_COLUMN`.`ISTOOLBARBUTTON`: accepted values `B` Both, `N` Window, `Y` Toolbar (from application code). | accepted values `B` Both, `N` Window, `Y` Toolbar: not run |
| CON-020 | `ADEMPIERE__AD_COLUMN`.`PARTITIONINGMETHOD`: accepted values `L` List, `R` Range (from application code). | accepted values `L` List, `R` Range: not run |
| CON-1419 | `silver_ADEMPIERE.AD_COLUMN`: `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_TABLE_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISALLOWCOPY`, `ISALWAYSUPDATEABLE`, `ISAUTOCOMPLETE`, `ISENCRYPTED`, `ISIDENTIFIER`, `ISKEY`, `ISMANDATORY`, `ISPARENT`, `ISPARTITIONKEY`, `ISSECURE`, `ISSELECTIONCOLUMN`, `ISTRANSLATED`, `ISUPDATEABLE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VERSION` never NULL. | not_null (27 columns): not run 27 |
| CON-2265 | `silver_ADEMPIERE.AD_COLUMN` has one row per `AD_COLUMN_ID`. | unique: not run |

- **14 foreign key rules** of one kind, like `ADEMPIERE__AD_COLUMN`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID" on `AD_CHART_ID`, `AD_CLIENT_ID`, `AD_ELEMENT_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_REFERENCE_ID`, `AD_REFERENCE_VALUE_ID`, `AD_TABLE_ID`, `AD_VAL_RULE_ID`, `AD_VAL_RULE_LOOKUP_ID`, `ENTITYTYPE`, `FKCONSTRAINTMSG_ID`, `PA_DASHBOARDCONTENT_ID` (CON-3167 to CON-3180; tests: not run 14).

## Error handling

- No row is dropped by a filter.
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_column.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_column-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
