---
title: "ADEMPIERE__AD_PACKAGE_EXP_COMMON"
order: 287
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.2853d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PACKAGE_EXP_COMMON

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_EXP_COMMON](../../../source/tables/adempiere.ad_package_exp_common.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_COMMON` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_EXP_COMMON.sql` |
| Materialized | table |
| Key | AD_PACKAGE_EXP_COMMON_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PACKAGE_EXP_COMMON_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_PACKAGE_EXP_COMMON_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_package_exp_common_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_CLIENT_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_ORG_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `varchar` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.ISACTIVE](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."isactive"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.CREATED](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.CREATEDBY](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.UPDATED](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.UPDATEDBY](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."updatedby"` |
| `AD_FORM_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_FORM_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_form_id"` |
| `AD_IMPFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_IMPFORMAT_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_impformat_id"` |
| `AD_REPORTVIEW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_REPORTVIEW_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_reportview_id"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_TABLE_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_table_id"` |
| `AD_WORKBENCH_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_WORKBENCH_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_workbench_id"` |
| `DBTYPE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.DBTYPE](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."dbtype"` |
| `PROCESSED` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.PROCESSED](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."processed"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.NAME](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."name"` |
| `NAME2` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.NAME2](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."name2"` |
| `LINE` | `decimal(38,10)` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.LINE](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."line"` |
| `FILE_DIRECTORY` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.FILE_DIRECTORY](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."file_directory"` |
| `FILENAME` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.FILENAME](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."filename"` |
| `DESTINATION_DIRECTORY` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.DESTINATION_DIRECTORY](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."destination_directory"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.DESCRIPTION](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."description"` |
| `TYPE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.TYPE](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."type"` |
| `TARGET_DIRECTORY` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.TARGET_DIRECTORY](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."target_directory"` |
| `SQLSTATEMENT` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.SQLSTATEMENT](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."sqlstatement"` |
| `PROCESSING` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.PROCESSING](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."processing"` |
| `AD_WORKFLOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_WORKFLOW_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_workflow_id"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_WINDOW_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_window_id"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_ROLE_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_role_id"` |
| `AD_PROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_PROCESS_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_process_id"` |
| `AD_MENU_ID` | `bigint` |  | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID" | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_MENU_ID](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_menu_id"` |
| `AD_PACKAGE_EXP_COMMON_UU` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_COMMON.AD_PACKAGE_EXP_COMMON_UU](../../../source/tables/adempiere.ad_package_exp_common.md) | `latest."ad_package_exp_common_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PACKAGE_EXP_COMMON_ID` | unique | primary-key | the source's primary key | — |
| `AD_PACKAGE_EXP_COMMON_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADPACKAGEEXPCOMMON | — |
| `AD_IMPFORMAT_ID` | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID" | foreign-key | foreign key ADIMPFORMAT_ADPACKAGEEXPCOMMON | — |
| `AD_REPORTVIEW_ID` | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | foreign-key | foreign key ADREPORTVIEW_ADPACKAGEEXPCOMMO | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADPACKAGEEXPCOMMON | — |
| `AD_WORKBENCH_ID` | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | foreign-key | foreign key ADWORKBENCH_ADPACKAGEEXPCOMMON | — |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ADPACKAGEEXPCOMMON | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADPACKAGEEXPCOMMON | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADPACKAGEEXPCOMMON | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADPACKAGEEXPCOMMON | — |
| `AD_MENU_ID` | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID" | foreign-key | foreign key ADMENU_ADPACKAGEEXPCOMMON | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_EXP_COMMON') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_EXP_COMMON') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PACKAGE_EXP_COMMON_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PACKAGE_EXP_COMMON_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_FORM_ID",
    "AD_IMPFORMAT_ID",
    "AD_REPORTVIEW_ID",
    "AD_TABLE_ID",
    "AD_WORKBENCH_ID",
    "DBTYPE",
    "PROCESSED",
    "NAME",
    "NAME2",
    "LINE",
    "FILE_DIRECTORY",
    "FILENAME",
    "DESTINATION_DIRECTORY",
    "DESCRIPTION",
    "TYPE",
    "TARGET_DIRECTORY",
    "SQLSTATEMENT",
    "PROCESSING",
    "AD_WORKFLOW_ID",
    "AD_WINDOW_ID",
    "AD_ROLE_ID",
    "AD_PROCESS_ID",
    "AD_MENU_ID",
    "AD_PACKAGE_EXP_COMMON_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
