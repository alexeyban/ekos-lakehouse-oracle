---
title: "ADEMPIERE__U_POSTERMINAL"
order: 1027
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.ac5e02
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__U_POSTERMINAL

|  |  |
|---|---|
| Source | [ADEMPIERE.U_POSTERMINAL](../../../source/tables/adempiere.u_posterminal.md) |
| Bronze | `bronze_idem_ADEMPIERE.U_POSTERMINAL` |
| Relation | `silver_ADEMPIERE.U_POSTERMINAL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__U_POSTERMINAL.sql` |
| Materialized | table |
| Key | U_POSTERMINAL_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.U_POSTERMINAL.AD_CLIENT_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.U_POSTERMINAL.AD_ORG_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."ad_org_id"` |
| `AUTOLOCK` | `boolean` |  | not_null | [ADEMPIERE.U_POSTERMINAL.AUTOLOCK](../../../source/tables/adempiere.u_posterminal.md) | `CASE latest."autolock" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CARD_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.U_POSTERMINAL.CARD_BANKACCOUNT_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."card_bankaccount_id"` |
| `CARDTRANSFERBANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.U_POSTERMINAL.CARDTRANSFERBANKACCOUNT_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."cardtransferbankaccount_id"` |
| `CARDTRANSFERCASHBOOK_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.U_POSTERMINAL.CARDTRANSFERCASHBOOK_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."cardtransfercashbook_id"` |
| `CARDTRANSFERTYPE` | `varchar` |  | accepted_values ['B', 'C'] | [ADEMPIERE.U_POSTERMINAL.CARDTRANSFERTYPE](../../../source/tables/adempiere.u_posterminal.md) | `latest."cardtransfertype"` |
| `CASHBOOKTRANSFERTYPE` | `varchar` |  | not_null, accepted_values ['B', 'C'] | [ADEMPIERE.U_POSTERMINAL.CASHBOOKTRANSFERTYPE](../../../source/tables/adempiere.u_posterminal.md) | `latest."cashbooktransfertype"` |
| `CASHTRANSFERBANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.U_POSTERMINAL.CASHTRANSFERBANKACCOUNT_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."cashtransferbankaccount_id"` |
| `CASHTRANSFERCASHBOOK_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.U_POSTERMINAL.CASHTRANSFERCASHBOOK_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."cashtransfercashbook_id"` |
| `C_CASHBOOK_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.U_POSTERMINAL.C_CASHBOOK_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."c_cashbook_id"` |
| `C_CASHBPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.U_POSTERMINAL.C_CASHBPARTNER_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."c_cashbpartner_id"` |
| `CHECK_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.U_POSTERMINAL.CHECK_BANKACCOUNT_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."check_bankaccount_id"` |
| `CHECKTRANSFERBANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.U_POSTERMINAL.CHECKTRANSFERBANKACCOUNT_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."checktransferbankaccount_id"` |
| `CHECKTRANSFERCASHBOOK_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.U_POSTERMINAL.CHECKTRANSFERCASHBOOK_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."checktransfercashbook_id"` |
| `CHECKTRANSFERTYPE` | `varchar` |  | accepted_values ['B', 'C'] | [ADEMPIERE.U_POSTERMINAL.CHECKTRANSFERTYPE](../../../source/tables/adempiere.u_posterminal.md) | `latest."checktransfertype"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.U_POSTERMINAL.CREATED](../../../source/tables/adempiere.u_posterminal.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.U_POSTERMINAL.CREATEDBY](../../../source/tables/adempiere.u_posterminal.md) | `latest."createdby"` |
| `C_TEMPLATEBPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.U_POSTERMINAL.C_TEMPLATEBPARTNER_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."c_templatebpartner_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.U_POSTERMINAL.DESCRIPTION](../../../source/tables/adempiere.u_posterminal.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.U_POSTERMINAL.HELP](../../../source/tables/adempiere.u_posterminal.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  |  | [ADEMPIERE.U_POSTERMINAL.ISACTIVE](../../../source/tables/adempiere.u_posterminal.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LASTLOCKTIME` | `timestamp(6)` |  |  | [ADEMPIERE.U_POSTERMINAL.LASTLOCKTIME](../../../source/tables/adempiere.u_posterminal.md) | `latest."lastlocktime"` |
| `LOCKED` | `boolean` |  |  | [ADEMPIERE.U_POSTERMINAL.LOCKED](../../../source/tables/adempiere.u_posterminal.md) | `CASE latest."locked" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LOCKTIME` | `bigint` |  |  | [ADEMPIERE.U_POSTERMINAL.LOCKTIME](../../../source/tables/adempiere.u_posterminal.md) | `latest."locktime"` |
| `M_WAREHOUSE_ID` | `bigint` |  | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.U_POSTERMINAL.M_WAREHOUSE_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."m_warehouse_id"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.U_POSTERMINAL.NAME](../../../source/tables/adempiere.u_posterminal.md) | `latest."name"` |
| `PO_PRICELIST_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.U_POSTERMINAL.PO_PRICELIST_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."po_pricelist_id"` |
| `PRINTERNAME` | `varchar` |  |  | [ADEMPIERE.U_POSTERMINAL.PRINTERNAME](../../../source/tables/adempiere.u_posterminal.md) | `latest."printername"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.U_POSTERMINAL.SALESREP_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."salesrep_id"` |
| `SO_PRICELIST_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.U_POSTERMINAL.SO_PRICELIST_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."so_pricelist_id"` |
| `UNLOCKINGTIME` | `timestamp(6)` |  |  | [ADEMPIERE.U_POSTERMINAL.UNLOCKINGTIME](../../../source/tables/adempiere.u_posterminal.md) | `latest."unlockingtime"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.U_POSTERMINAL.UPDATED](../../../source/tables/adempiere.u_posterminal.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  |  | [ADEMPIERE.U_POSTERMINAL.UPDATEDBY](../../../source/tables/adempiere.u_posterminal.md) | `latest."updatedby"` |
| `U_POSTERMINAL_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.U_POSTERMINAL.U_POSTERMINAL_ID](../../../source/tables/adempiere.u_posterminal.md) | `latest."u_posterminal_id"` |
| `VALUE` | `varchar` |  |  | [ADEMPIERE.U_POSTERMINAL.VALUE](../../../source/tables/adempiere.u_posterminal.md) | `latest."value"` |
| `U_POSTERMINAL_UU` | `varchar` |  |  | [ADEMPIERE.U_POSTERMINAL.U_POSTERMINAL_UU](../../../source/tables/adempiere.u_posterminal.md) | `latest."u_posterminal_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AUTOLOCK` | not_null | not-null | the source column is NOT NULL | — |
| `CARD_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CARDBANKACCOUNT_UPOSTERMINAL | — |
| `CARDTRANSFERBANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CARDTRANSFERBANKACCOUNT_UPOSTE | — |
| `CARDTRANSFERCASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CARDTRANSFERCASHBOOK_UPOSTERMI | — |
| `CARDTRANSFERTYPE` | accepted_values ['B', 'C'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CASHBOOKTRANSFERTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `CASHBOOKTRANSFERTYPE` | accepted_values ['B', 'C'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CASHTRANSFERBANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CASHTRANSFERBANKACCOUNT_UPOSTE | — |
| `CASHTRANSFERCASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CASHTRANSFERCASHBOOK_UPOSTERMI | — |
| `C_CASHBOOK_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CCASHBOOK_UPOSTERMINAL | — |
| `C_CASHBPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CASHBPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CCASHBPARTNER_UPOSTERMINAL | — |
| `CHECK_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CHECKBANKACCOUNT_UPOSTERMINAL | — |
| `CHECKTRANSFERBANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CHECKTRANSFERBANKACCOUNT_UPOST | — |
| `CHECKTRANSFERCASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CHECKTRANSFERCASHBOOK_UPOSTERM | — |
| `CHECKTRANSFERTYPE` | accepted_values ['B', 'C'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_TEMPLATEBPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CTEMPLATEBPARTNER_UPOSTERMINAL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_UPOSTERMINAL | — |
| `PO_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key POPRICELIST_UPOSTERMINAL | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_UPOSTERMINAL | — |
| `SO_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key SOPRICELIST_UPOSTERMINAL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `U_POSTERMINAL_ID` | unique | primary-key | the source's primary key | — |
| `U_POSTERMINAL_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='U_POSTERMINAL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'U_POSTERMINAL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "U_POSTERMINAL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "AUTOLOCK" when 'Y' then true when 'N' then false end as "AUTOLOCK",
    "CARD_BANKACCOUNT_ID",
    "CARDTRANSFERBANKACCOUNT_ID",
    "CARDTRANSFERCASHBOOK_ID",
    "CARDTRANSFERTYPE",
    "CASHBOOKTRANSFERTYPE",
    "CASHTRANSFERBANKACCOUNT_ID",
    "CASHTRANSFERCASHBOOK_ID",
    "C_CASHBOOK_ID",
    "C_CASHBPARTNER_ID",
    "CHECK_BANKACCOUNT_ID",
    "CHECKTRANSFERBANKACCOUNT_ID",
    "CHECKTRANSFERCASHBOOK_ID",
    "CHECKTRANSFERTYPE",
    "CREATED",
    "CREATEDBY",
    "C_TEMPLATEBPARTNER_ID",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LASTLOCKTIME",
    case "LOCKED" when 'Y' then true when 'N' then false end as "LOCKED",
    "LOCKTIME",
    "M_WAREHOUSE_ID",
    "NAME",
    "PO_PRICELIST_ID",
    "PRINTERNAME",
    "SALESREP_ID",
    "SO_PRICELIST_ID",
    "UNLOCKINGTIME",
    "UPDATED",
    "UPDATEDBY",
    "U_POSTERMINAL_ID",
    "VALUE",
    "U_POSTERMINAL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
