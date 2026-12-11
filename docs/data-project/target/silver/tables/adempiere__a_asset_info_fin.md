---
title: "ADEMPIERE__A_ASSET_INFO_FIN"
order: 467
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.3193e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_INFO_FIN

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_INFO_FIN](../../../source/tables/adempiere.a_asset_info_fin.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_INFO_FIN` |
| Relation | `silver_ADEMPIERE.A_ASSET_INFO_FIN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_INFO_FIN.sql` |
| Materialized | table |
| Key | A_ASSET_INFO_FIN_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_INFO_FIN_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_INFO_FIN.A_ASSET_INFO_FIN_ID](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_asset_info_fin_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_FIN.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_FIN.AD_ORG_ID](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."ad_org_id"` |
| `A_DUE_ON` | `varchar` |  | accepted_values ['15T', '1st', 'BEG', 'YER'] | [ADEMPIERE.A_ASSET_INFO_FIN.A_DUE_ON](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_due_on"` |
| `A_FINANCE_METH` | `varchar` |  | accepted_values ['CL', 'NL', 'OW', 'RE'] | [ADEMPIERE.A_ASSET_INFO_FIN.A_FINANCE_METH](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_finance_meth"` |
| `A_PURCHASE_OPTION` | `boolean` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_PURCHASE_OPTION](../../../source/tables/adempiere.a_asset_info_fin.md) | `CASE latest."a_purchase_option" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_PURCHASE_OPTION_CREDIT_PER` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_PURCHASE_OPTION_CREDIT_PER](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_purchase_option_credit_per"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.A_ASSET_INFO_FIN.C_BPARTNER_ID](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."c_bpartner_id"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_FIN.CREATEDBY](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."createdby"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_FIN.UPDATEDBY](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_INFO_FIN.UPDATED](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."updated"` |
| `TEXTMSG` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.TEXTMSG](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."textmsg"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_INFO_FIN.ISACTIVE](../../../source/tables/adempiere.a_asset_info_fin.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_INFO_FIN.CREATED](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."created"` |
| `A_PURCHASE_PRICE` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_PURCHASE_PRICE](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_purchase_price"` |
| `A_PURCHASE_OPTION_CREDIT` | `bigint` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_PURCHASE_OPTION_CREDIT](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_purchase_option_credit"` |
| `A_MONTHLY_PAYMENT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_MONTHLY_PAYMENT](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_monthly_payment"` |
| `A_EXPIRED_DATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_EXPIRED_DATE](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_expired_date"` |
| `A_CONTRACT_DATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_CONTRACT_DATE](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_contract_date"` |
| `A_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_INFO_FIN.A_ASSET_ID](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_asset_id"` |
| `A_ASSET_INFO_FIN_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.A_ASSET_INFO_FIN_UU](../../../source/tables/adempiere.a_asset_info_fin.md) | `latest."a_asset_info_fin_uu"` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.A_ASSET_INFO_FIN.PROCESSED](../../../source/tables/adempiere.a_asset_info_fin.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_INFO_FIN_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_INFO_FIN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_DUE_ON` | accepted_values ['15T', '1st', 'BEG', 'YER'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_FINANCE_METH` | accepted_values ['CL', 'NL', 'OW', 'RE'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_AASSETINFOFIN | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETINFOFIN | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_INFO_FIN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_INFO_FIN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_INFO_FIN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_INFO_FIN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_DUE_ON",
    "A_FINANCE_METH",
    case "A_PURCHASE_OPTION" when 'Y' then true when 'N' then false end as "A_PURCHASE_OPTION",
    "A_PURCHASE_OPTION_CREDIT_PER",
    "C_BPARTNER_ID",
    "CREATEDBY",
    "UPDATEDBY",
    "UPDATED",
    "TEXTMSG",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "A_PURCHASE_PRICE",
    "A_PURCHASE_OPTION_CREDIT",
    "A_MONTHLY_PAYMENT",
    "A_EXPIRED_DATE",
    "A_CONTRACT_DATE",
    "A_ASSET_ID",
    "A_ASSET_INFO_FIN_UU",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
