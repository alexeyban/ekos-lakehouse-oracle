---
title: "ADEMPIERE__HR_PERIOD"
order: 782
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.afce7c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_PERIOD

The silver table `silver_ADEMPIERE.HR_PERIOD` holds the source table `ADEMPIERE.HR_PERIOD` cleaned and typed for use: 23 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_PERIOD](../../../source/data-model/hr/hr_period.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_PERIOD` |
| Relation | `silver_ADEMPIERE.HR_PERIOD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_PERIOD.sql` |
| Materialized | table |
| Key | HR_PERIOD_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` | not_null | [ADEMPIERE.HR_PERIOD.NAME](../../../source/data-model/hr/hr_period.md) | `latest."name"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_PERIOD.AD_ORG_ID](../../../source/data-model/hr/hr_period.md) | `latest."ad_org_id"` |
| `C_PERIOD_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.HR_PERIOD.C_PERIOD_ID](../../../source/data-model/hr/hr_period.md) | `latest."c_period_id"` |
| `C_YEAR_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_YEAR."C_YEAR_ID" | [ADEMPIERE.HR_PERIOD.C_YEAR_ID](../../../source/data-model/hr/hr_period.md) | `latest."c_year_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PERIOD.CREATED](../../../source/data-model/hr/hr_period.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PERIOD.CREATEDBY](../../../source/data-model/hr/hr_period.md) | `latest."createdby"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PERIOD.DATEACCT](../../../source/data-model/hr/hr_period.md) | `latest."dateacct"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.HR_PERIOD.DESCRIPTION](../../../source/data-model/hr/hr_period.md) | `latest."description"` |
| `ENDDATE` | `timestamp(6)` |  | [ADEMPIERE.HR_PERIOD.ENDDATE](../../../source/data-model/hr/hr_period.md) | `latest."enddate"` |
| `HR_PAYROLL_ID` | `bigint` | not_null, relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | [ADEMPIERE.HR_PERIOD.HR_PAYROLL_ID](../../../source/data-model/hr/hr_period.md) | `latest."hr_payroll_id"` |
| `HR_PERIOD_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_PERIOD.HR_PERIOD_ID](../../../source/data-model/hr/hr_period.md) | `latest."hr_period_id"` |
| `HR_YEAR_ID` | `bigint` | relationships → ADEMPIERE__HR_YEAR."HR_YEAR_ID" | [ADEMPIERE.HR_PERIOD.HR_YEAR_ID](../../../source/data-model/hr/hr_period.md) | `latest."hr_year_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_PERIOD.ISACTIVE](../../../source/data-model/hr/hr_period.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PERIODACTION` | `varchar` |  | [ADEMPIERE.HR_PERIOD.PERIODACTION](../../../source/data-model/hr/hr_period.md) | `latest."periodaction"` |
| `PERIODNO` | `bigint` | not_null | [ADEMPIERE.HR_PERIOD.PERIODNO](../../../source/data-model/hr/hr_period.md) | `latest."periodno"` |
| `PERIODSTATUS` | `varchar` |  | [ADEMPIERE.HR_PERIOD.PERIODSTATUS](../../../source/data-model/hr/hr_period.md) | `latest."periodstatus"` |
| `PROCESSED` | `boolean` |  | [ADEMPIERE.HR_PERIOD.PROCESSED](../../../source/data-model/hr/hr_period.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.HR_PERIOD.PROCESSING](../../../source/data-model/hr/hr_period.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `STARTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PERIOD.STARTDATE](../../../source/data-model/hr/hr_period.md) | `latest."startdate"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PERIOD.UPDATED](../../../source/data-model/hr/hr_period.md) | `latest."updated"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_PERIOD.AD_CLIENT_ID](../../../source/data-model/hr/hr_period.md) | `latest."ad_client_id"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PERIOD.UPDATEDBY](../../../source/data-model/hr/hr_period.md) | `latest."updatedby"` |
| `HR_PERIOD_UU` | `varchar` |  | [ADEMPIERE.HR_PERIOD.HR_PERIOD_UU](../../../source/data-model/hr/hr_period.md) | `latest."hr_period_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_HRPERIOD |
| `C_YEAR_ID` | not_null | not-null | the source column is NOT NULL |
| `C_YEAR_ID` | relationships → ADEMPIERE__C_YEAR."C_YEAR_ID" | foreign-key | foreign key CYEAR_HRPERIOD |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `HR_PAYROLL_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_PAYROLL_ID` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | foreign-key | foreign key HRPAYROLL_HRPERIOD |
| `HR_PERIOD_ID` | unique | primary-key | the source's primary key |
| `HR_PERIOD_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_YEAR_ID` | relationships → ADEMPIERE__HR_YEAR."HR_YEAR_ID" | foreign-key | foreign key HRYEAR_HRPERIOD |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `PERIODNO` | not_null | not-null | the source column is NOT NULL |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_PERIOD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_PERIOD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_PERIOD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "AD_ORG_ID",
    "C_PERIOD_ID",
    "C_YEAR_ID",
    "CREATED",
    "CREATEDBY",
    "DATEACCT",
    "DESCRIPTION",
    "ENDDATE",
    "HR_PAYROLL_ID",
    "HR_PERIOD_ID",
    "HR_YEAR_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "PERIODACTION",
    "PERIODNO",
    "PERIODSTATUS",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "STARTDATE",
    "UPDATED",
    "AD_CLIENT_ID",
    "UPDATEDBY",
    "HR_PERIOD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
