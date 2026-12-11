---
title: "ADEMPIERE__C_POS"
order: 674
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.bf6205
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_POS

|  |  |
|---|---|
| Source | [ADEMPIERE.C_POS](../../../source/tables/adempiere.c_pos.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_POS` |
| Relation | `silver_ADEMPIERE.C_POS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_POS.sql` |
| Materialized | table |
| Key | C_POS_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_POS_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_POS.C_POS_ID](../../../source/tables/adempiere.c_pos.md) | `latest."c_pos_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_POS.AD_CLIENT_ID](../../../source/tables/adempiere.c_pos.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_POS.AD_ORG_ID](../../../source/tables/adempiere.c_pos.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_POS.ISACTIVE](../../../source/tables/adempiere.c_pos.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_POS.CREATED](../../../source/tables/adempiere.c_pos.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_POS.CREATEDBY](../../../source/tables/adempiere.c_pos.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_POS.UPDATED](../../../source/tables/adempiere.c_pos.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_POS.UPDATEDBY](../../../source/tables/adempiere.c_pos.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_POS.NAME](../../../source/tables/adempiere.c_pos.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_POS.DESCRIPTION](../../../source/tables/adempiere.c_pos.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.C_POS.HELP](../../../source/tables/adempiere.c_pos.md) | `latest."help"` |
| `SALESREP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_POS.SALESREP_ID](../../../source/tables/adempiere.c_pos.md) | `latest."salesrep_id"` |
| `M_PRICELIST_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.C_POS.M_PRICELIST_ID](../../../source/tables/adempiere.c_pos.md) | `latest."m_pricelist_id"` |
| `C_CASHBOOK_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.C_POS.C_CASHBOOK_ID](../../../source/tables/adempiere.c_pos.md) | `latest."c_cashbook_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.C_POS.M_WAREHOUSE_ID](../../../source/tables/adempiere.c_pos.md) | `latest."m_warehouse_id"` |
| `PRINTERNAME` | `varchar` |  |  | [ADEMPIERE.C_POS.PRINTERNAME](../../../source/tables/adempiere.c_pos.md) | `latest."printername"` |
| `C_POSKEYLAYOUT_ID` | `bigint` |  | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | [ADEMPIERE.C_POS.C_POSKEYLAYOUT_ID](../../../source/tables/adempiere.c_pos.md) | `latest."c_poskeylayout_id"` |
| `ISMODIFYPRICE` | `boolean` |  | not_null | [ADEMPIERE.C_POS.ISMODIFYPRICE](../../../source/tables/adempiere.c_pos.md) | `CASE latest."ismodifyprice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNERCASHTRX_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_POS.C_BPARTNERCASHTRX_ID](../../../source/tables/adempiere.c_pos.md) | `latest."c_bpartnercashtrx_id"` |
| `C_DOCTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_POS.C_DOCTYPE_ID](../../../source/tables/adempiere.c_pos.md) | `latest."c_doctype_id"` |
| `CASHDRAWER` | `varchar` |  |  | [ADEMPIERE.C_POS.CASHDRAWER](../../../source/tables/adempiere.c_pos.md) | `latest."cashdrawer"` |
| `C_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_POS.C_BANKACCOUNT_ID](../../../source/tables/adempiere.c_pos.md) | `latest."c_bankaccount_id"` |
| `C_POS_UU` | `varchar` |  |  | [ADEMPIERE.C_POS.C_POS_UU](../../../source/tables/adempiere.c_pos.md) | `latest."c_pos_uu"` |
| `OSK_KEYLAYOUT_ID` | `bigint` |  | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | [ADEMPIERE.C_POS.OSK_KEYLAYOUT_ID](../../../source/tables/adempiere.c_pos.md) | `latest."osk_keylayout_id"` |
| `OSNP_KEYLAYOUT_ID` | `bigint` |  | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | [ADEMPIERE.C_POS.OSNP_KEYLAYOUT_ID](../../../source/tables/adempiere.c_pos.md) | `latest."osnp_keylayout_id"` |
| `AUTOLOGOUTDELAY` | `bigint` |  |  | [ADEMPIERE.C_POS.AUTOLOGOUTDELAY](../../../source/tables/adempiere.c_pos.md) | `latest."autologoutdelay"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_POS_ID` | unique | primary-key | the source's primary key | — |
| `C_POS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CPOS | — |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_CPOS | — |
| `C_CASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CCASHBOOK_CPOS | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_CPOS | — |
| `C_POSKEYLAYOUT_ID` | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | foreign-key | foreign key CPOSKEYLAYOUT_CPOS | — |
| `ISMODIFYPRICE` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNERCASHTRX_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNERCASHTRX_CPOS | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CPOS | — |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CPOS | — |
| `OSK_KEYLAYOUT_ID` | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | foreign-key | foreign key OSKKEYLAYOUT_CPOS | — |
| `OSNP_KEYLAYOUT_ID` | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | foreign-key | foreign key OSNPKEYLAYOUT_CPOS | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_POS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_POS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_POS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_POS_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "SALESREP_ID",
    "M_PRICELIST_ID",
    "C_CASHBOOK_ID",
    "M_WAREHOUSE_ID",
    "PRINTERNAME",
    "C_POSKEYLAYOUT_ID",
    case "ISMODIFYPRICE" when 'Y' then true when 'N' then false end as "ISMODIFYPRICE",
    "C_BPARTNERCASHTRX_ID",
    "C_DOCTYPE_ID",
    "CASHDRAWER",
    "C_BANKACCOUNT_ID",
    "C_POS_UU",
    "OSK_KEYLAYOUT_ID",
    "OSNP_KEYLAYOUT_ID",
    "AUTOLOGOUTDELAY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
