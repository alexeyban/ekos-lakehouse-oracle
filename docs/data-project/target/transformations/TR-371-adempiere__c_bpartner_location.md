---
title: "TR-371 ADEMPIERE__C_BPARTNER_LOCATION"
order: 770
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6d2941
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-371 ADEMPIERE__C_BPARTNER_LOCATION

How `silver_ADEMPIERE.C_BPARTNER_LOCATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-371 |
| Input | `bronze_idem_ADEMPIERE.C_BPARTNER_LOCATION` (from [ADEMPIERE.C_BPARTNER_LOCATION](../../source/data-model/c/c_bpartner_location.md)) |
| Output | `silver_ADEMPIERE.C_BPARTNER_LOCATION` — [model page](../../target/silver/tables/adempiere__c_bpartner_location.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BPARTNER_LOCATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BPARTNER_LOCATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BPARTNER_LOCATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISBILLTO`, `ISSHIPTO`, `ISPAYFROM`, `ISREMITTO`, `ISPRESERVECUSTOMNAME`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_BPARTNER_LOCATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `PHONE`, `PHONE2`, `FAX`, `ISDN` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1764 | `silver_ADEMPIERE.C_BPARTNER_LOCATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `ISACTIVE`, `ISBILLTO`, `ISPAYFROM`, `ISPRESERVECUSTOMNAME`, `ISREMITTO`, `ISSHIPTO`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2608 | `silver_ADEMPIERE.C_BPARTNER_LOCATION` has one row per `C_BPARTNER_LOCATION_ID`. | unique: not run |
| CON-4431 | `ADEMPIERE__C_BPARTNER_LOCATION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4432 | `ADEMPIERE__C_BPARTNER_LOCATION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4433 | `ADEMPIERE__C_BPARTNER_LOCATION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4434 | `ADEMPIERE__C_BPARTNER_LOCATION`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4435 | `ADEMPIERE__C_BPARTNER_LOCATION`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BPARTNER_LOCATION_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BPARTNER_LOCATION` — [model page](../../target/silver/tables/adempiere__c_bpartner_location.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bpartner_location-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
