---
title: "TR-143 ADEMPIERE__AD_ROLE"
order: 542
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ffc592
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-143 ADEMPIERE__AD_ROLE

How `silver_ADEMPIERE.AD_ROLE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-143 |
| Input | `bronze_idem_ADEMPIERE.AD_ROLE` (from [ADEMPIERE.AD_ROLE](../../source/data-model/ad/ad_role.md)) |
| Output | `silver_ADEMPIERE.AD_ROLE` — [model page](../../target/silver/tables/adempiere__ad_role.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ROLE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ROLE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ROLE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 30 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISMANUAL`, `ISSHOWACCT`, `ISPERSONALLOCK`, `ISPERSONALACCESS`, `ISCANEXPORT`, `ISCANREPORT`, `ISCANAPPROVEOWNDOC`, `ISACCESSALLORGS`, `ISCHANGELOG`, `OVERWRITEPRICELIMIT`, `ISUSEUSERORGACCESS`, `ALLOW_INFO_ACCOUNT`, `ALLOW_INFO_ASSET`, `ALLOW_INFO_BPARTNER`, `ALLOW_INFO_INOUT`, `ALLOW_INFO_INVOICE`, `ALLOW_INFO_ORDER`, `ALLOW_INFO_PAYMENT`, `ALLOW_INFO_PRODUCT`, `ALLOW_INFO_RESOURCE`, `ALLOW_INFO_SCHEDULE`, `ALLOW_INFO_MRP`, `ALLOW_INFO_CRP`, `ISDISCOUNTUPTOLIMITPRICE`, `ISDISCOUNTALLOWEDONTOTAL`, `ISMENUAUTOEXPAND`, `ISMASTERROLE`, `ISACCESSADVANCED`, `ISCLIENTADMINISTRATOR`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_ROLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `NAME`, `UPDATEDBY`, `DESCRIPTION`, `USERLEVEL`, `C_CURRENCY_ID`, `AMTAPPROVAL` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-077 | `ADEMPIERE__AD_ROLE`.`PREFERENCETYPE`: accepted values `C` Client, `N` None, `O` Organization, `U` User (from application code). | accepted values `C` Client, `N` None, `O` Organization, `U` User: not run |
| CON-078 | `ADEMPIERE__AD_ROLE`.`ROLETYPE`: accepted values `E1` External App 1, `E2` External App 2, `E3` External App 3, `E4` External App 4, `E5` External App 5, `MO` Mobile, `SS` System Support, `SW` Swing, `WS` WebService, `ZK` WebUI (from application code). | accepted values `E1` External App 1, `E2` External App 2, `E3` External App 3, `E4` External App 4, `E5` External App 5, `MO` Mobile, `SS` System Support, `SW` Swing, `WS` WebService, `ZK` WebUI: not run |
| CON-079 | `ADEMPIERE__AD_ROLE`.`USERLEVEL`: accepted values `  O` Organization, ` C ` Client, ` CO` Client+Organization, `S  ` System (from application code). | accepted values `  O` Organization, ` C ` Client, ` CO` Client+Organization, `S  ` System: not run |
| CON-1537 | `silver_ADEMPIERE.AD_ROLE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `ALLOW_INFO_ACCOUNT`, `ALLOW_INFO_ASSET`, `ALLOW_INFO_BPARTNER`, `ALLOW_INFO_CASHJOURNAL`, `ALLOW_INFO_CRP`, `ALLOW_INFO_INOUT`, `ALLOW_INFO_INVOICE`, `ALLOW_INFO_MRP`, `ALLOW_INFO_ORDER`, `ALLOW_INFO_PAYMENT`, `ALLOW_INFO_PRODUCT`, `ALLOW_INFO_RESOURCE`, `ALLOW_INFO_SCHEDULE`, `CONFIRMQUERYRECORDS`, `CREATED`, `CREATEDBY`, `ISACCESSALLORGS`, `ISACTIVE`, `ISCANAPPROVEOWNDOC`, `ISCANEXPORT`, `ISCANREPORT`, `ISCHANGELOG`, `ISCLIENTADMINISTRATOR`, `ISDISCOUNTALLOWEDONTOTAL`, `ISDISCOUNTUPTOLIMITPRICE`, `ISMANUAL`, `ISMASTERROLE`, `ISMENUAUTOEXPAND`, `ISPERSONALACCESS`, `ISPERSONALLOCK`, `ISSHOWACCT`, `ISUSEUSERORGACCESS`, `MAXQUERYRECORDS`, `NAME`, `OVERWRITEPRICELIMIT`, `PREFERENCETYPE`, `UPDATED`, `UPDATEDBY`, `USERLEVEL` never NULL. | not_null (42 columns): not run 42 |
| CON-2383 | `silver_ADEMPIERE.AD_ROLE` has one row per `AD_ROLE_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_ROLE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_MENU_ID`, `AD_TREE_ORG_ID`, `C_CURRENCY_ID`, `SUPERVISOR_ID` (CON-3576 to CON-3581; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ROLE_ID; rows deleted in the source (tombstones).
- 49 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_ROLE` — [model page](../../target/silver/tables/adempiere__ad_role.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_role-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
