---
title: "ADEMPIERE__T_REPORT"
order: 1025
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.40a66b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__T_REPORT

The silver table `silver_ADEMPIERE.T_REPORT` holds the source table `ADEMPIERE.T_REPORT` cleaned and typed for use: 40 column(s) checked by 7 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Temporary Store for Report Data

|  |  |
|---|---|
| Source | [ADEMPIERE.T_REPORT](../../../source/tables/adempiere.t_report.md) |
| Bronze | `bronze_idem_ADEMPIERE.T_REPORT` |
| Relation | `silver_ADEMPIERE.T_REPORT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__T_REPORT.sql` |
| Materialized | table |
| Key | AD_PINSTANCE_ID, PA_REPORTLINE_ID, RECORD_ID, FACT_ACCT_ID |

## Columns

| Column | Type | From source | Transform |
|---|---|---|---|
| `AD_PINSTANCE_ID` | `bigint` | [ADEMPIERE.T_REPORT.AD_PINSTANCE_ID](../../../source/tables/adempiere.t_report.md) | `bronze."ad_pinstance_id"` |
| `PA_REPORTLINE_ID` | `bigint` | [ADEMPIERE.T_REPORT.PA_REPORTLINE_ID](../../../source/tables/adempiere.t_report.md) | `bronze."pa_reportline_id"` |
| `RECORD_ID` | `bigint` | [ADEMPIERE.T_REPORT.RECORD_ID](../../../source/tables/adempiere.t_report.md) | `bronze."record_id"` |
| `FACT_ACCT_ID` | `bigint` | [ADEMPIERE.T_REPORT.FACT_ACCT_ID](../../../source/tables/adempiere.t_report.md) | `bronze."fact_acct_id"` |
| `SEQNO` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.SEQNO](../../../source/tables/adempiere.t_report.md) | `bronze."seqno"` |
| `LEVELNO` | `bigint` | [ADEMPIERE.T_REPORT.LEVELNO](../../../source/tables/adempiere.t_report.md) | `bronze."levelno"` |
| `NAME` | `varchar` | [ADEMPIERE.T_REPORT.NAME](../../../source/tables/adempiere.t_report.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` | [ADEMPIERE.T_REPORT.DESCRIPTION](../../../source/tables/adempiere.t_report.md) | `bronze."description"` |
| `COL_0` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_0](../../../source/tables/adempiere.t_report.md) | `bronze."col_0"` |
| `COL_2` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_2](../../../source/tables/adempiere.t_report.md) | `bronze."col_2"` |
| `COL_1` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_1](../../../source/tables/adempiere.t_report.md) | `bronze."col_1"` |
| `COL_3` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_3](../../../source/tables/adempiere.t_report.md) | `bronze."col_3"` |
| `COL_4` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_4](../../../source/tables/adempiere.t_report.md) | `bronze."col_4"` |
| `COL_5` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_5](../../../source/tables/adempiere.t_report.md) | `bronze."col_5"` |
| `COL_6` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_6](../../../source/tables/adempiere.t_report.md) | `bronze."col_6"` |
| `COL_7` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_7](../../../source/tables/adempiere.t_report.md) | `bronze."col_7"` |
| `COL_8` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_8](../../../source/tables/adempiere.t_report.md) | `bronze."col_8"` |
| `COL_9` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_9](../../../source/tables/adempiere.t_report.md) | `bronze."col_9"` |
| `COL_10` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_10](../../../source/tables/adempiere.t_report.md) | `bronze."col_10"` |
| `COL_11` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_11](../../../source/tables/adempiere.t_report.md) | `bronze."col_11"` |
| `COL_12` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_12](../../../source/tables/adempiere.t_report.md) | `bronze."col_12"` |
| `COL_13` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_13](../../../source/tables/adempiere.t_report.md) | `bronze."col_13"` |
| `COL_14` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_14](../../../source/tables/adempiere.t_report.md) | `bronze."col_14"` |
| `COL_15` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_15](../../../source/tables/adempiere.t_report.md) | `bronze."col_15"` |
| `COL_16` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_16](../../../source/tables/adempiere.t_report.md) | `bronze."col_16"` |
| `COL_17` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_17](../../../source/tables/adempiere.t_report.md) | `bronze."col_17"` |
| `COL_18` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_18](../../../source/tables/adempiere.t_report.md) | `bronze."col_18"` |
| `COL_19` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_19](../../../source/tables/adempiere.t_report.md) | `bronze."col_19"` |
| `COL_20` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_20](../../../source/tables/adempiere.t_report.md) | `bronze."col_20"` |
| `T_REPORT_UU` | `varchar` | [ADEMPIERE.T_REPORT.T_REPORT_UU](../../../source/tables/adempiere.t_report.md) | `bronze."t_report_uu"` |
| `COL_21` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_21](../../../source/tables/adempiere.t_report.md) | `bronze."col_21"` |
| `COL_22` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_22](../../../source/tables/adempiere.t_report.md) | `bronze."col_22"` |
| `COL_23` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_23](../../../source/tables/adempiere.t_report.md) | `bronze."col_23"` |
| `COL_24` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_24](../../../source/tables/adempiere.t_report.md) | `bronze."col_24"` |
| `COL_25` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_25](../../../source/tables/adempiere.t_report.md) | `bronze."col_25"` |
| `COL_26` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_26](../../../source/tables/adempiere.t_report.md) | `bronze."col_26"` |
| `COL_27` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_27](../../../source/tables/adempiere.t_report.md) | `bronze."col_27"` |
| `COL_28` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_28](../../../source/tables/adempiere.t_report.md) | `bronze."col_28"` |
| `COL_29` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_29](../../../source/tables/adempiere.t_report.md) | `bronze."col_29"` |
| `COL_30` | `decimal(38,10)` | [ADEMPIERE.T_REPORT.COL_30](../../../source/tables/adempiere.t_report.md) | `bronze."col_30"` |

Tests is given for 4 of 40 rows only: `AD_PINSTANCE_ID` (not_null, relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID"); `PA_REPORTLINE_ID` (not_null, relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID"); `RECORD_ID` (not_null); `FACT_ACCT_ID` (not_null).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_PINSTANCE_ID, PA_REPORTLINE_ID, RECORD_ID, FACT_ACCT_ID) | primary-key | the source's primary key |
| `AD_PINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PINSTANCE_ID` | relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID" | foreign-key | foreign key ADPINSTANCE_TREPORT |
| `PA_REPORTLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTLINE_ID` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | foreign-key | foreign key PAREPORTLINE_TREPORT |
| `RECORD_ID` | not_null | not-null | the source column is NOT NULL |
| `FACT_ACCT_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='T_REPORT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'T_REPORT') }}
)

select
    "AD_PINSTANCE_ID",
    "PA_REPORTLINE_ID",
    "RECORD_ID",
    "FACT_ACCT_ID",
    "SEQNO",
    "LEVELNO",
    "NAME",
    "DESCRIPTION",
    "COL_0",
    "COL_2",
    "COL_1",
    "COL_3",
    "COL_4",
    "COL_5",
    "COL_6",
    "COL_7",
    "COL_8",
    "COL_9",
    "COL_10",
    "COL_11",
    "COL_12",
    "COL_13",
    "COL_14",
    "COL_15",
    "COL_16",
    "COL_17",
    "COL_18",
    "COL_19",
    "COL_20",
    "T_REPORT_UU",
    "COL_21",
    "COL_22",
    "COL_23",
    "COL_24",
    "COL_25",
    "COL_26",
    "COL_27",
    "COL_28",
    "COL_29",
    "COL_30",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
