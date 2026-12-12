---
title: "TR-123 ADEMPIERE__AD_PROCESS_PARA"
order: 522
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1c85cf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-123 ADEMPIERE__AD_PROCESS_PARA

How `silver_ADEMPIERE.AD_PROCESS_PARA` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-123 |
| Input | `bronze_idem_ADEMPIERE.AD_PROCESS_PARA` (from [ADEMPIERE.AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md)) |
| Output | `silver_ADEMPIERE.AD_PROCESS_PARA` — [model page](../../target/silver/tables/adempiere__ad_process_para.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PROCESS_PARA`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISCENTRALLYMAINTAINED`, `ISMANDATORY`, `ISRANGE`, `ISENCRYPTED`, `ISAUTOCOMPLETE`, `ISSHOWNEGATEBUTTON`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_PROCESS_PARA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_PROCESS_ID`, `SEQNO` and 21 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-069 | `ADEMPIERE__AD_PROCESS_PARA`.`DATERANGEOPTION`: accepted values `D` Date Editor and Range Picker, `T` Text and Range Picker (from application code). | accepted values `D` Date Editor and Range Picker, `T` Text and Range Picker: not run |
| CON-1517 | `silver_ADEMPIERE.AD_PROCESS_PARA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_PROCESS_PARA_ID`, `AD_REFERENCE_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `DATERANGEOPTION`, `ENTITYTYPE`, `FIELDLENGTH`, `ISACTIVE`, `ISAUTOCOMPLETE`, `ISCENTRALLYMAINTAINED`, `ISENCRYPTED`, `ISMANDATORY`, `ISRANGE`, `ISSHOWNEGATEBUTTON`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2363 | `silver_ADEMPIERE.AD_PROCESS_PARA` has one row per `AD_PROCESS_PARA_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_PROCESS_PARA`.`AD_ELEMENT_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" on `AD_ELEMENT_ID`, `AD_FIELDGROUP_ID`, `AD_PROCESS_ID`, `AD_REFERENCE_ID`, `AD_REFERENCE_VALUE_ID`, `AD_VAL_RULE_ID`, `ENTITYTYPE` (CON-3511 to CON-3517; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PROCESS_PARA` — [model page](../../target/silver/tables/adempiere__ad_process_para.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_process_para-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
