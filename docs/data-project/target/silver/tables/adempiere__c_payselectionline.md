---
title: "ADEMPIERE__C_PAYSELECTIONLINE"
order: 670
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b4a9d2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PAYSELECTIONLINE

The silver table `silver_ADEMPIERE.C_PAYSELECTIONLINE` holds the source table `ADEMPIERE.C_PAYSELECTIONLINE` cleaned and typed for use: 23 column(s) checked by 25 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYSELECTIONLINE](../../../source/data-model/c/c_payselectionline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYSELECTIONLINE` |
| Relation | `silver_ADEMPIERE.C_PAYSELECTIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYSELECTIONLINE.sql` |
| Materialized | table |
| Key | C_PAYSELECTIONLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PAYSELECTIONLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PAYSELECTIONLINE.C_PAYSELECTIONLINE_ID](../../../source/data-model/c/c_payselectionline.md) | `latest."c_payselectionline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.AD_CLIENT_ID](../../../source/data-model/c/c_payselectionline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.AD_ORG_ID](../../../source/data-model/c/c_payselectionline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.ISACTIVE](../../../source/data-model/c/c_payselectionline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.CREATED](../../../source/data-model/c/c_payselectionline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.CREATEDBY](../../../source/data-model/c/c_payselectionline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.UPDATED](../../../source/data-model/c/c_payselectionline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.UPDATEDBY](../../../source/data-model/c/c_payselectionline.md) | `latest."updatedby"` |
| `C_PAYSELECTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID" | [ADEMPIERE.C_PAYSELECTIONLINE.C_PAYSELECTION_ID](../../../source/data-model/c/c_payselectionline.md) | `latest."c_payselection_id"` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.LINE](../../../source/data-model/c/c_payselectionline.md) | `latest."line"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_PAYSELECTIONLINE.DESCRIPTION](../../../source/data-model/c/c_payselectionline.md) | `latest."description"` |
| `PAYMENTRULE` | `varchar` | not_null, accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | [ADEMPIERE.C_PAYSELECTIONLINE.PAYMENTRULE](../../../source/data-model/c/c_payselectionline.md) | `latest."paymentrule"` |
| `ISMANUAL` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.ISMANUAL](../../../source/data-model/c/c_payselectionline.md) | `CASE latest."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_PAYSELECTIONLINE.C_INVOICE_ID](../../../source/data-model/c/c_payselectionline.md) | `latest."c_invoice_id"` |
| `PAYAMT` | `decimal(38,1)` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.PAYAMT](../../../source/data-model/c/c_payselectionline.md) | `latest."payamt"` |
| `DIFFERENCEAMT` | `decimal(38,1)` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.DIFFERENCEAMT](../../../source/data-model/c/c_payselectionline.md) | `latest."differenceamt"` |
| `C_PAYSELECTIONCHECK_ID` | `bigint` | relationships → ADEMPIERE__C_PAYSELECTIONCHECK."C_PAYSELECTIONCHECK_ID" | [ADEMPIERE.C_PAYSELECTIONLINE.C_PAYSELECTIONCHECK_ID](../../../source/data-model/c/c_payselectionline.md) | `latest."c_payselectioncheck_id"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.PROCESSED](../../../source/data-model/c/c_payselectionline.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISCOUNTAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.DISCOUNTAMT](../../../source/data-model/c/c_payselectionline.md) | `latest."discountamt"` |
| `OPENAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.OPENAMT](../../../source/data-model/c/c_payselectionline.md) | `latest."openamt"` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.ISSOTRX](../../../source/data-model/c/c_payselectionline.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYSELECTIONLINE_UU` | `varchar` |  | [ADEMPIERE.C_PAYSELECTIONLINE.C_PAYSELECTIONLINE_UU](../../../source/data-model/c/c_payselectionline.md) | `latest."c_payselectionline_uu"` |
| `WRITEOFFAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSELECTIONLINE.WRITEOFFAMT](../../../source/data-model/c/c_payselectionline.md) | `latest."writeoffamt"` |

Description is given for 2 of 23 rows only: `PAYAMT` (Payment Amount in bank account currency); `DIFFERENCEAMT` (Amount in bank account currency between converted Invoice amount and payment amount).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PAYSELECTIONLINE_ID` | unique | primary-key | the source's primary key |
| `C_PAYSELECTIONLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_PAYSELECTION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYSELECTION_ID` | relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID" | foreign-key | foreign key CPAYSEL_CPAYSELLINE |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CPAYSELECTLINE |
| `PAYAMT` | not_null | not-null | the source column is NOT NULL |
| `DIFFERENCEAMT` | not_null | not-null | the source column is NOT NULL |
| `C_PAYSELECTIONCHECK_ID` | relationships → ADEMPIERE__C_PAYSELECTIONCHECK."C_PAYSELECTIONCHECK_ID" | foreign-key | foreign key CPAYSELCHECK_CPAYSELLINE |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `DISCOUNTAMT` | not_null | not-null | the source column is NOT NULL |
| `OPENAMT` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `WRITEOFFAMT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYSELECTIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYSELECTIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PAYSELECTIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PAYSELECTIONLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PAYSELECTION_ID",
    "LINE",
    "DESCRIPTION",
    "PAYMENTRULE",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "C_INVOICE_ID",
    "PAYAMT",
    "DIFFERENCEAMT",
    "C_PAYSELECTIONCHECK_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "DISCOUNTAMT",
    "OPENAMT",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "C_PAYSELECTIONLINE_UU",
    "WRITEOFFAMT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
