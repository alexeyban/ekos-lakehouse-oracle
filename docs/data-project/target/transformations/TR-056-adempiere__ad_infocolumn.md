---
title: "TR-056 ADEMPIERE__AD_INFOCOLUMN"
order: 455
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1c5f62
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-056 ADEMPIERE__AD_INFOCOLUMN

How `silver_ADEMPIERE.AD_INFOCOLUMN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-056 |
| Input | `bronze_idem_ADEMPIERE.AD_INFOCOLUMN` (from [ADEMPIERE.AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md)) |
| Output | `silver_ADEMPIERE.AD_INFOCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_infocolumn.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_INFOCOLUMN`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 11 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISDISPLAYED`, `ISQUERYCRITERIA`, `ISCENTRALLYMAINTAINED`, `ISIDENTIFIER`, `ISMANDATORY`, `ISKEY`, `ISREADONLY`, `ISAUTOCOMPLETE`, `ISQUERYAFTERCHANGE`, `ISRANGE`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_INFOCOLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_INFOWINDOW_ID`, `ENTITYTYPE` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-038 | `ADEMPIERE__AD_INFOCOLUMN`.`QUERYOPERATOR`: accepted values `!=` !=, `<` &lt;, `<=` &lt;=, `=` =, `>` &gt;, `>=` &gt;=, `LIKE` Full Like, `Like` Like (from application code). | accepted values `!=` !=, `<` &lt;, `<=` &lt;=, `=` =, `>` &gt;, `>=` &gt;=, `LIKE` Full Like, `Like` Like: not run |
| CON-1450 | `silver_ADEMPIERE.AD_INFOCOLUMN`: `AD_CLIENT_ID`, `AD_INFOCOLUMN_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISAUTOCOMPLETE`, `ISCENTRALLYMAINTAINED`, `ISDISPLAYED`, `ISIDENTIFIER`, `ISMANDATORY`, `ISQUERYAFTERCHANGE`, `ISQUERYCRITERIA`, `ISRANGE`, `ISREADONLY`, `NAME`, `SELECTCLAUSE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |
| CON-2296 | `silver_ADEMPIERE.AD_INFOCOLUMN` has one row per `AD_INFOCOLUMN_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_INFOCOLUMN`.`AD_ELEMENT_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" on `AD_ELEMENT_ID`, `AD_FIELDSTYLE_ID`, `AD_INFOWINDOW_ID`, `AD_REFERENCE_ID`, `AD_REFERENCE_VALUE_ID`, `AD_VAL_RULE_ID`, `ENTITYTYPE` (CON-3258 to CON-3264; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 32 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_INFOCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_infocolumn.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_infocolumn-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
