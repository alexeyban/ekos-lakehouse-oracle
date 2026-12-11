---
title: "TR-783 ADEMPIERE__QM_SPECIFICATIONLINE"
order: 1182
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.43bc72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-783 ADEMPIERE__QM_SPECIFICATIONLINE

|  |  |
|---|---|
| ID | TR-783 |
| Input | `bronze_idem_ADEMPIERE.QM_SPECIFICATIONLINE` (from [ADEMPIERE.QM_SPECIFICATIONLINE](../../source/tables/adempiere.qm_specificationline.md)) |
| Output | `silver_ADEMPIERE.QM_SPECIFICATIONLINE` — [model page](../../target/silver/tables/adempiere__qm_specificationline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.QM_SPECIFICATIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `QM_SPECIFICATIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `QM_SPECIFICATIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `QM_SPECIFICATIONLINE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SEQNO`, `M_ATTRIBUTE_ID`, `VALIDFROM`, `VALIDTO`, `ANDOR`, `VALUE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-508 | `ADEMPIERE__QM_SPECIFICATIONLINE`.`ANDOR`: accepted_values ['A', 'O'] (from application code). | accepted_values ['A', 'O']: not run |
| BR-509 | `ADEMPIERE__QM_SPECIFICATIONLINE`.`OPERATION`: accepted_values ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~'] (from application code). | accepted_values ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~']: not run |
| CON-1633 | `silver_ADEMPIERE.QM_SPECIFICATIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ANDOR`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_ATTRIBUTE_ID`, `OPERATION`, `QM_SPECIFICATIONLINE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2476 | `silver_ADEMPIERE.QM_SPECIFICATIONLINE` has one row per `QM_SPECIFICATIONLINE_ID`. | unique: not run |
| CON-5744 | `ADEMPIERE__QM_SPECIFICATIONLINE`.`M_ATTRIBUTE_ID` references ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID". | relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID": not run |
| CON-5745 | `ADEMPIERE__QM_SPECIFICATIONLINE`.`QM_SPECIFICATION_ID` references ADEMPIERE__QM_SPECIFICATION."QM_SPECIFICATION_ID". | relationships → ADEMPIERE__QM_SPECIFICATION."QM_SPECIFICATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each QM_SPECIFICATIONLINE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.QM_SPECIFICATIONLINE` — [model page](../../target/silver/tables/adempiere__qm_specificationline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__qm_specificationline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
