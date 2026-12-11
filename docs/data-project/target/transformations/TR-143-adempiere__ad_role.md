---
title: "TR-143 ADEMPIERE__AD_ROLE"
order: 542
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e6c139
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-143 ADEMPIERE__AD_ROLE

|  |  |
|---|---|
| ID | TR-143 |
| Input | `bronze_idem_ADEMPIERE.AD_ROLE` (from [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md)) |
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
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSHOWACCT` = computed as `CASE "ISSHOWACCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPERSONALLOCK` = computed as `CASE "ISPERSONALLOCK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISPERSONALACCESS` = computed as `CASE "ISPERSONALACCESS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISCANEXPORT` = computed as `CASE "ISCANEXPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISCANREPORT` = computed as `CASE "ISCANREPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISCANAPPROVEOWNDOC` = computed as `CASE "ISCANAPPROVEOWNDOC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISACCESSALLORGS` = computed as `CASE "ISACCESSALLORGS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISCHANGELOG` = computed as `CASE "ISCHANGELOG" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `OVERWRITEPRICELIMIT` = computed as `CASE "OVERWRITEPRICELIMIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISUSEUSERORGACCESS` = computed as `CASE "ISUSEUSERORGACCESS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ALLOW_INFO_ACCOUNT` = computed as `CASE "ALLOW_INFO_ACCOUNT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ALLOW_INFO_ASSET` = computed as `CASE "ALLOW_INFO_ASSET" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ALLOW_INFO_BPARTNER` = computed as `CASE "ALLOW_INFO_BPARTNER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `ALLOW_INFO_INOUT` = computed as `CASE "ALLOW_INFO_INOUT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) `ALLOW_INFO_INVOICE` = computed as `CASE "ALLOW_INFO_INVOICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
26. (result) `ALLOW_INFO_ORDER` = computed as `CASE "ALLOW_INFO_ORDER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
27. (result) `ALLOW_INFO_PAYMENT` = computed as `CASE "ALLOW_INFO_PAYMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
28. (result) `ALLOW_INFO_PRODUCT` = computed as `CASE "ALLOW_INFO_PRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
29. (result) `ALLOW_INFO_RESOURCE` = computed as `CASE "ALLOW_INFO_RESOURCE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
30. (result) `ALLOW_INFO_SCHEDULE` = computed as `CASE "ALLOW_INFO_SCHEDULE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
31. (result) `ALLOW_INFO_MRP` = computed as `CASE "ALLOW_INFO_MRP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
32. (result) `ALLOW_INFO_CRP` = computed as `CASE "ALLOW_INFO_CRP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
33. (result) `ISDISCOUNTUPTOLIMITPRICE` = computed as `CASE "ISDISCOUNTUPTOLIMITPRICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
34. (result) `ISDISCOUNTALLOWEDONTOTAL` = computed as `CASE "ISDISCOUNTALLOWEDONTOTAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
35. (result) `ISMENUAUTOEXPAND` = computed as `CASE "ISMENUAUTOEXPAND" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
36. (result) `ISMASTERROLE` = computed as `CASE "ISMASTERROLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
37. (result) `ISACCESSADVANCED` = computed as `CASE "ISACCESSADVANCED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
38. (result) `ISCLIENTADMINISTRATOR` = computed as `CASE "ISCLIENTADMINISTRATOR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
39. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
40. (result) Pass through `AD_ROLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `NAME`, `UPDATEDBY`, `DESCRIPTION`, `USERLEVEL`, `C_CURRENCY_ID`, `AMTAPPROVAL` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-077 | `ADEMPIERE__AD_ROLE`.`PREFERENCETYPE`: accepted_values ['C', 'N', 'O', 'U'] (from application code). | accepted_values ['C', 'N', 'O', 'U']: not run |
| BR-078 | `ADEMPIERE__AD_ROLE`.`ROLETYPE`: accepted_values ['E1', 'E2', 'E3', 'E4', 'E5', 'MO', 'SS', 'SW', 'WS', 'ZK'] (from application code). | accepted_values ['E1', 'E2', 'E3', 'E4', 'E5', 'MO', 'SS', 'SW', 'WS', 'ZK']: not run |
| BR-079 | `ADEMPIERE__AD_ROLE`.`USERLEVEL`: accepted_values ['  O', ' C ', ' CO', 'S  '] (from application code). | accepted_values ['  O', ' C ', ' CO', 'S  ']: not run |
| CON-1842 | `silver_ADEMPIERE.AD_ROLE` has one row per `AD_ROLE_ID`. | unique: not run |
| CON-3035 | `ADEMPIERE__AD_ROLE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3036 | `ADEMPIERE__AD_ROLE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3037 | `ADEMPIERE__AD_ROLE`.`AD_TREE_MENU_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-3038 | `ADEMPIERE__AD_ROLE`.`AD_TREE_ORG_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-3039 | `ADEMPIERE__AD_ROLE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3040 | `ADEMPIERE__AD_ROLE`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-996 | `silver_ADEMPIERE.AD_ROLE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `ALLOW_INFO_ACCOUNT`, `ALLOW_INFO_ASSET`, `ALLOW_INFO_BPARTNER`, `ALLOW_INFO_CASHJOURNAL`, `ALLOW_INFO_CRP`, `ALLOW_INFO_INOUT`, `ALLOW_INFO_INVOICE`, `ALLOW_INFO_MRP`, `ALLOW_INFO_ORDER`, `ALLOW_INFO_PAYMENT`, `ALLOW_INFO_PRODUCT`, `ALLOW_INFO_RESOURCE`, `ALLOW_INFO_SCHEDULE`, `CONFIRMQUERYRECORDS`, `CREATED`, `CREATEDBY`, `ISACCESSALLORGS`, `ISACTIVE`, `ISCANAPPROVEOWNDOC`, `ISCANEXPORT`, `ISCANREPORT`, `ISCHANGELOG`, `ISCLIENTADMINISTRATOR`, `ISDISCOUNTALLOWEDONTOTAL`, `ISDISCOUNTUPTOLIMITPRICE`, `ISMANUAL`, `ISMASTERROLE`, `ISMENUAUTOEXPAND`, `ISPERSONALACCESS`, `ISPERSONALLOCK`, `ISSHOWACCT`, `ISUSEUSERORGACCESS`, `MAXQUERYRECORDS`, `NAME`, `OVERWRITEPRICELIMIT`, `PREFERENCETYPE`, `UPDATED`, `UPDATEDBY`, `USERLEVEL` never NULL. | not_null (42 columns): not run 42 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ROLE_ID; rows deleted in the source (tombstones).
- 49 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_ROLE` — [model page](../../target/silver/tables/adempiere__ad_role.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_role-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
