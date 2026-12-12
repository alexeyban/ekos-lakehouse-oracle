---
title: "TR-751 ADEMPIERE__PA_REPORTCUBE"
order: 1150
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0c296a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-751 ADEMPIERE__PA_REPORTCUBE

How `silver_ADEMPIERE.PA_REPORTCUBE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-751 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORTCUBE` (from [ADEMPIERE.PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md)) |
| Output | `silver_ADEMPIERE.PA_REPORTCUBE` — [model page](../../target/silver/tables/adempiere__pa_reportcube.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_REPORTCUBE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 19 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISACTIVITYDIM`, `ISBPARTNERDIM`, `ISCAMPAIGNDIM`, `ISGLBUDGETDIM`, `ISLOCFROMDIM`, `ISLOCTODIM`, `ISORGTRXDIM`, `ISPRODUCTDIM`, `ISPROJECTDIM`, `ISPROJECTPHASEDIM`, `ISPROJECTTASKDIM`, `ISSALESREGIONDIM`, `ISSUBACCTDIM`, `ISUSER1DIM`, `ISUSER2DIM`, `PROCESSING`, `ISUSERELEMENT2DIM`, `ISUSERELEMENT1DIM`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_CALENDAR_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `PA_REPORTCUBE_ID`, `UPDATED`, `UPDATEDBY`, `LASTRECALCULATED`, `PA_REPORTCUBE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2142 | `silver_ADEMPIERE.PA_REPORTCUBE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CALENDAR_ID`, `NAME`, `PA_REPORTCUBE_ID`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2985 | `silver_ADEMPIERE.PA_REPORTCUBE` has one row per `PA_REPORTCUBE_ID`. | unique: not run |
| CON-6111 | `ADEMPIERE__PA_REPORTCUBE`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |

## Error handling

- No row is dropped by a filter.
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_REPORTCUBE` — [model page](../../target/silver/tables/adempiere__pa_reportcube.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_reportcube-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
