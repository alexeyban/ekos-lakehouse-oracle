---
title: "ADEMPIERE__AD_PACKAGE_EXP_DETAIL"
order: 288
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.4cb3b0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PACKAGE_EXP_DETAIL

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL](../../../source/tables/adempiere.ad_package_exp_detail.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_EXP_DETAIL.sql` |
| Materialized | table |
| Key | AD_PACKAGE_EXP_DETAIL_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PACKAGE_EXP_DETAIL_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_PACKAGE_EXP_DETAIL_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_package_exp_detail_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_CLIENT_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_ORG_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.ISACTIVE](../../../source/tables/adempiere.ad_package_exp_detail.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.CREATED](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."created"` |
| `CREATEDBY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.CREATEDBY](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.UPDATED](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."updated"` |
| `UPDATEDBY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.UPDATEDBY](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."updatedby"` |
| `AD_FORM_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_FORM_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_form_id"` |
| `AD_IMPFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_IMPFORMAT_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_impformat_id"` |
| `AD_MENU_ID` | `bigint` |  | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_MENU_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_menu_id"` |
| `AD_PROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_PROCESS_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_process_id"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_ROLE_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_role_id"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_WINDOW_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_window_id"` |
| `AD_WORKFLOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_WORKFLOW_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_workflow_id"` |
| `FILE_DIRECTORY` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.FILE_DIRECTORY](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."file_directory"` |
| `FILENAME` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.FILENAME](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."filename"` |
| `DESTINATION_FILENAME` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.DESTINATION_FILENAME](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."destination_filename"` |
| `DESTINATION_DIRECTORY` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.DESTINATION_DIRECTORY](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."destination_directory"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.DESCRIPTION](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."description"` |
| `DBTYPE` | `varchar` |  | accepted_values ['ALL', 'DB2', 'Firebird', 'MySQL', 'Oracle', 'Postgres', 'SQL', 'Sybase'] | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.DBTYPE](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."dbtype"` |
| `TYPE` | `varchar` |  | not_null, accepted_values ['B', 'C', 'D', 'DS', 'ET', 'F', 'IMP', 'IW', 'M', 'MSG', 'MV', 'P', 'PFT', 'R', 'REF', 'S', 'SCJ', 'SH', 'SNI', 'SQL', 'SQM', 'T', 'V', 'W', 'X'] | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.TYPE](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."type"` |
| `TARGET_DIRECTORY` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.TARGET_DIRECTORY](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."target_directory"` |
| `RELEASENO` | `varchar` |  | accepted_values ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all'] | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.RELEASENO](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."releaseno"` |
| `PROCESSING` | `boolean` |  | not_null | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.PROCESSING](../../../source/tables/adempiere.ad_package_exp_detail.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.PROCESSED](../../../source/tables/adempiere.ad_package_exp_detail.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME2` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.NAME2](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."name2"` |
| `LINE` | `decimal(38,10)` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.LINE](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."line"` |
| `AD_WORKBENCH_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_WORKBENCH_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_workbench_id"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_TABLE_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_table_id"` |
| `AD_REPORTVIEW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_REPORTVIEW_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_reportview_id"` |
| `AD_PACKAGE_EXP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PACKAGE_EXP."AD_PACKAGE_EXP_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_PACKAGE_EXP_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_package_exp_id"` |
| `AD_PACKAGE_CODE_NEW` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_PACKAGE_CODE_NEW](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_package_code_new"` |
| `AD_PACKAGE_CODE_OLD` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_PACKAGE_CODE_OLD](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_package_code_old"` |
| `AD_VAL_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_VAL_RULE_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_val_rule_id"` |
| `AD_MESSAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_MESSAGE_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_message_id"` |
| `AD_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_printformat_id"` |
| `AD_REFERENCE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_REFERENCE_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_reference_id"` |
| `AD_MODELVALIDATOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_MODELVALIDATOR."AD_MODELVALIDATOR_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_MODELVALIDATOR_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_modelvalidator_id"` |
| `AD_ENTITYTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ENTITYTYPE."AD_ENTITYTYPE_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_ENTITYTYPE_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_entitytype_id"` |
| `AD_PACKAGE_EXP_DETAIL_UU` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_PACKAGE_EXP_DETAIL_UU](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_package_exp_detail_uu"` |
| `SQLSTATEMENT` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.SQLSTATEMENT](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."sqlstatement"` |
| `AD_INFOWINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.AD_INFOWINDOW_ID](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."ad_infowindow_id"` |
| `EXECCODE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL.EXECCODE](../../../source/tables/adempiere.ad_package_exp_detail.md) | `latest."execcode"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PACKAGE_EXP_DETAIL_ID` | unique | primary-key | the source's primary key | — |
| `AD_PACKAGE_EXP_DETAIL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADPACKAGEEXPDETAIL | — |
| `AD_IMPFORMAT_ID` | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID" | foreign-key | foreign key ADIMPFORMAT_ADPACKAGEEXPDETAIL | — |
| `AD_MENU_ID` | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID" | foreign-key | foreign key ADMENU_ADPACKAGEEXPDETAIL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADPACKAGEEXPDETAIL | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADPACKAGEEXPDETAIL | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADPACKAGEEXPDETAIL | — |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ADPACKAGEEXPDETAIL | — |
| `DBTYPE` | accepted_values ['ALL', 'DB2', 'Firebird', 'MySQL', 'Oracle', 'Postgres', 'SQL', 'Sybase'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `TYPE` | not_null | not-null | the source column is NOT NULL | — |
| `TYPE` | accepted_values ['B', 'C', 'D', 'DS', 'ET', 'F', 'IMP', 'IW', 'M', 'MSG', 'MV', 'P', 'PFT', 'R', 'REF', 'S', 'SCJ', 'SH', 'SNI', 'SQL', 'SQM', 'T', 'V', 'W', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `RELEASENO` | accepted_values ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WORKBENCH_ID` | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | foreign-key | foreign key ADWORKBENCH_ADPACKAGEEXPDETAIL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADPACKAGEEXPDETAIL | — |
| `AD_REPORTVIEW_ID` | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | foreign-key | foreign key ADREPORTVIEW_ADPACKAGEEXPDETAI | — |
| `AD_PACKAGE_EXP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PACKAGE_EXP_ID` | relationships → ADEMPIERE__AD_PACKAGE_EXP."AD_PACKAGE_EXP_ID" | foreign-key | foreign key ADPACKAGEEXP_ADPACKAGEEXPDETAI | — |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_ADPACKAGEEXPDETAIL | — |
| `AD_MESSAGE_ID` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | foreign-key | foreign key ADMESSAGE_ADPACKAGEEXPDETAIL | — |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_ADPACKAGEEXPDETA | — |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADPACKAGEEXPDETAIL | — |
| `AD_MODELVALIDATOR_ID` | relationships → ADEMPIERE__AD_MODELVALIDATOR."AD_MODELVALIDATOR_ID" | foreign-key | foreign key ADMODVAL_ADPACKAGEEXPDETAIL | — |
| `AD_ENTITYTYPE_ID` | relationships → ADEMPIERE__AD_ENTITYTYPE."AD_ENTITYTYPE_ID" | foreign-key | foreign key ADENTITYTYPE_ADPACKAGEEXPDETAI | — |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADPACKAGEEXPDETAI | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_EXP_DETAIL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_EXP_DETAIL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PACKAGE_EXP_DETAIL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PACKAGE_EXP_DETAIL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_FORM_ID",
    "AD_IMPFORMAT_ID",
    "AD_MENU_ID",
    "AD_PROCESS_ID",
    "AD_ROLE_ID",
    "AD_WINDOW_ID",
    "AD_WORKFLOW_ID",
    "FILE_DIRECTORY",
    "FILENAME",
    "DESTINATION_FILENAME",
    "DESTINATION_DIRECTORY",
    "DESCRIPTION",
    "DBTYPE",
    "TYPE",
    "TARGET_DIRECTORY",
    "RELEASENO",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "NAME2",
    "LINE",
    "AD_WORKBENCH_ID",
    "AD_TABLE_ID",
    "AD_REPORTVIEW_ID",
    "AD_PACKAGE_EXP_ID",
    "AD_PACKAGE_CODE_NEW",
    "AD_PACKAGE_CODE_OLD",
    "AD_VAL_RULE_ID",
    "AD_MESSAGE_ID",
    "AD_PRINTFORMAT_ID",
    "AD_REFERENCE_ID",
    "AD_MODELVALIDATOR_ID",
    "AD_ENTITYTYPE_ID",
    "AD_PACKAGE_EXP_DETAIL_UU",
    "SQLSTATEMENT",
    "AD_INFOWINDOW_ID",
    "EXECCODE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
