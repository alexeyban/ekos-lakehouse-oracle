---
title: "TR-558 ADEMPIERE__GL_DISTRIBUTION"
order: 957
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1e9fba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-558 ADEMPIERE__GL_DISTRIBUTION

How `silver_ADEMPIERE.GL_DISTRIBUTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-558 |
| Input | `bronze_idem_ADEMPIERE.GL_DISTRIBUTION` (from [ADEMPIERE.GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md)) |
| Output | `silver_ADEMPIERE.GL_DISTRIBUTION` — [model page](../../target/silver/tables/adempiere__gl_distribution.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_DISTRIBUTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_DISTRIBUTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_DISTRIBUTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 17 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ANYORG`, `ANYACCT`, `ANYPRODUCT`, `ANYBPARTNER`, `ANYPROJECT`, `ANYCAMPAIGN`, `ANYACTIVITY`, `ANYSALESREGION`, `ANYORGTRX`, `ANYLOCTO`, `ANYLOCFROM`, `ANYUSER1`, `ANYUSER2`, `ISVALID`, `PROCESSING`, `ISCREATEREVERSAL`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `GL_DISTRIBUTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `POSTINGTYPE`, `C_DOCTYPE_ID` and 19 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1950 | `silver_ADEMPIERE.GL_DISTRIBUTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ANYACCT`, `ANYACTIVITY`, `ANYBPARTNER`, `ANYCAMPAIGN`, `ANYLOCFROM`, `ANYLOCTO`, `ANYORG`, `ANYORGTRX`, `ANYPRODUCT`, `ANYPROJECT`, `ANYSALESREGION`, `ANYUSER1`, `ANYUSER2`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `GL_DISTRIBUTION_ID`, `ISACTIVE`, `ISCREATEREVERSAL`, `ISVALID`, `NAME`, `PERCENTTOTAL`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (27 columns): not run 27 |
| CON-2793 | `silver_ADEMPIERE.GL_DISTRIBUTION` has one row per `GL_DISTRIBUTION_ID`. | unique: not run |
| CON-355 | `ADEMPIERE__GL_DISTRIBUTION`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |

- **16 foreign key rules** of one kind, like `ADEMPIERE__GL_DISTRIBUTION`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" on `ACCOUNT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `C_ACCTSCHEMA_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPE_ID`, `C_LOCFROM_ID`, `C_LOCTO_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `M_PRODUCT_ID`, `ORG_ID`, `USER1_ID`, `USER2_ID` (CON-5269 to CON-5284; tests: not run 16).

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_DISTRIBUTION_ID; rows deleted in the source (tombstones).
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_DISTRIBUTION` — [model page](../../target/silver/tables/adempiere__gl_distribution.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_distribution-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
