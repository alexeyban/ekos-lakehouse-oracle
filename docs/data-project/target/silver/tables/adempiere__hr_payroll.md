---
title: "ADEMPIERE__HR_PAYROLL"
order: 780
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.107a6c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_PAYROLL

The silver table `silver_ADEMPIERE.HR_PAYROLL` holds the source table `ADEMPIERE.HR_PAYROLL` cleaned and typed for use: 18 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_PAYROLL` |
| Relation | `silver_ADEMPIERE.HR_PAYROLL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_PAYROLL.sql` |
| Materialized | table |
| Key | HR_PAYROLL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` | not_null | [ADEMPIERE.HR_PAYROLL.NAME](../../../source/data-model/hr/hr_payroll.md) | `latest."name"` |
| `VALUE` | `varchar` |  | [ADEMPIERE.HR_PAYROLL.VALUE](../../../source/data-model/hr/hr_payroll.md) | `latest."value"` |
| `AD_PRINTFORMAT_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.HR_PAYROLL.AD_PRINTFORMAT_ID](../../../source/data-model/hr/hr_payroll.md) | `latest."ad_printformat_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.HR_PAYROLL.C_CHARGE_ID](../../../source/data-model/hr/hr_payroll.md) | `latest."c_charge_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PAYROLL.CREATED](../../../source/data-model/hr/hr_payroll.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLL.CREATEDBY](../../../source/data-model/hr/hr_payroll.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.HR_PAYROLL.DESCRIPTION](../../../source/data-model/hr/hr_payroll.md) | `latest."description"` |
| `HR_CONTRACT_ID` | `bigint` | not_null, relationships → ADEMPIERE__HR_CONTRACT."HR_CONTRACT_ID" | [ADEMPIERE.HR_PAYROLL.HR_CONTRACT_ID](../../../source/data-model/hr/hr_payroll.md) | `latest."hr_contract_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLL.AD_CLIENT_ID](../../../source/data-model/hr/hr_payroll.md) | `latest."ad_client_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_PAYROLL.ISACTIVE](../../../source/data-model/hr/hr_payroll.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PAYMENTRULE` | `varchar` | not_null, accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | [ADEMPIERE.HR_PAYROLL.PAYMENTRULE](../../../source/data-model/hr/hr_payroll.md) | `latest."paymentrule"` |
| `PROCESSED` | `boolean` |  | [ADEMPIERE.HR_PAYROLL.PROCESSED](../../../source/data-model/hr/hr_payroll.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.HR_PAYROLL.PROCESSING](../../../source/data-model/hr/hr_payroll.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PAYROLL.UPDATED](../../../source/data-model/hr/hr_payroll.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLL.UPDATEDBY](../../../source/data-model/hr/hr_payroll.md) | `latest."updatedby"` |
| `HR_PAYROLL_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../../source/data-model/hr/hr_payroll.md) | `latest."hr_payroll_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLL.AD_ORG_ID](../../../source/data-model/hr/hr_payroll.md) | `latest."ad_org_id"` |
| `HR_PAYROLL_UU` | `varchar` |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_UU](../../../source/data-model/hr/hr_payroll.md) | `latest."hr_payroll_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_HRPAYROLL |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_HRPAYROLL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_CONTRACT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_CONTRACT_ID` | relationships → ADEMPIERE__HR_CONTRACT."HR_CONTRACT_ID" | foreign-key | foreign key HRCONTRACT_HRPAYROLL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_PAYROLL_ID` | unique | primary-key | the source's primary key |
| `HR_PAYROLL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_PAYROLL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_PAYROLL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_PAYROLL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "VALUE",
    "AD_PRINTFORMAT_ID",
    "C_CHARGE_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HR_CONTRACT_ID",
    "AD_CLIENT_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "PAYMENTRULE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "HR_PAYROLL_ID",
    "AD_ORG_ID",
    "HR_PAYROLL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
