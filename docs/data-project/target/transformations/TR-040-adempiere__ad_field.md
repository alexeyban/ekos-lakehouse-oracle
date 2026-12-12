---
title: "TR-040 ADEMPIERE__AD_FIELD"
order: 439
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.28418a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-040 ADEMPIERE__AD_FIELD

How `silver_ADEMPIERE.AD_FIELD` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-040 |
| Input | `bronze_idem_ADEMPIERE.AD_FIELD` (from [ADEMPIERE.AD_FIELD](../../source/data-model/ad/ad_field.md)) |
| Output | `silver_ADEMPIERE.AD_FIELD` — [model page](../../target/silver/tables/adempiere__ad_field.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FIELD`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 13 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISCENTRALLYMAINTAINED`, `ISDISPLAYED`, `ISREADONLY`, `ISSAMELINE`, `ISHEADING`, `ISFIELDONLY`, `ISENCRYPTED`, `ISDISPLAYEDGRID`, `ISQUICKENTRY`, `ISADVANCEDFIELD`, `ISDEFAULTFOCUS`, `ISQUICKFORM`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_FIELD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TAB_ID`, `AD_COLUMN_ID` and 35 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-027 | `ADEMPIERE__AD_FIELD`.`ISTOOLBARBUTTON`: accepted values `B` Both, `N` Window, `Y` Toolbar (from application code). | accepted values `B` Both, `N` Window, `Y` Toolbar: not run |
| CON-029 | `ADEMPIERE__AD_FIELD`.`OBSCURETYPE`: accepted values `904` Obscure Digits but last 4, `944` Obscure Digits but first/last 4, `A04` Obscure AlphaNumeric but last 4, `A44` Obscure AlphaNumeric but first/last 4 (from application code). | accepted values `904` Obscure Digits but last 4, `944` Obscure Digits but first/last 4, `A04` Obscure AlphaNumeric but last 4, `A44` Obscure AlphaNumeric but first/last 4: not run |
| CON-1434 | `silver_ADEMPIERE.AD_FIELD`: `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_ORG_ID`, `AD_TAB_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISCENTRALLYMAINTAINED`, `ISDEFAULTFOCUS`, `ISDISPLAYED`, `ISENCRYPTED`, `ISFIELDONLY`, `ISHEADING`, `ISQUICKENTRY`, `ISQUICKFORM`, `ISREADONLY`, `ISSAMELINE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-2280 | `silver_ADEMPIERE.AD_FIELD` has one row per `AD_FIELD_ID`. | unique: not run |

- **6 code assumption rules** of one kind, like `ADEMPIERE__AD_FIELD`.`ISALLOWCOPY`: accepted values `N` No, `Y` Yes (from application code) on `ISALLOWCOPY`, `ISALWAYSUPDATEABLE`, `ISHTML`, `ISMANDATORY`, `ISSELECTIONCOLUMN`, `ISUPDATEABLE` (CON-022 to CON-028; tests: not run 6).
- **14 foreign key rules** of one kind, like `ADEMPIERE__AD_FIELD`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID" on `AD_CHART_ID`, `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_FIELDGROUP_ID`, `AD_FIELDSTYLE_ID`, `AD_LABELSTYLE_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_REFERENCE_VALUE_ID`, `AD_TAB_ID`, `AD_VAL_RULE_ID`, `AD_VAL_RULE_LOOKUP_ID`, `ENTITYTYPE`, `INCLUDED_TAB_ID` (CON-3207 to CON-3220; tests: not run 14).

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_FIELD` — [model page](../../target/silver/tables/adempiere__ad_field.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_field-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
