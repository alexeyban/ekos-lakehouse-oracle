---
title: "ADEMPIERE__C_ELEMENTVALUE"
order: 630
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f882b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ELEMENTVALUE

The silver table `silver_ADEMPIERE.C_ELEMENTVALUE` holds the source table `ADEMPIERE.C_ELEMENTVALUE` cleaned and typed for use: 30 column(s) checked by 29 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Element Values

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ELEMENTVALUE` |
| Relation | `silver_ADEMPIERE.C_ELEMENTVALUE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ELEMENTVALUE.sql` |
| Materialized | table |
| Key | C_ELEMENTVALUE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ELEMENTVALUE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../../source/data-model/c/c_elementvalue.md) | `latest."c_elementvalue_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ELEMENTVALUE.AD_CLIENT_ID](../../../source/data-model/c/c_elementvalue.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ELEMENTVALUE.AD_ORG_ID](../../../source/data-model/c/c_elementvalue.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.ISACTIVE](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ELEMENTVALUE.CREATED](../../../source/data-model/c/c_elementvalue.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ELEMENTVALUE.CREATEDBY](../../../source/data-model/c/c_elementvalue.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ELEMENTVALUE.UPDATED](../../../source/data-model/c/c_elementvalue.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ELEMENTVALUE.UPDATEDBY](../../../source/data-model/c/c_elementvalue.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.C_ELEMENTVALUE.VALUE](../../../source/data-model/c/c_elementvalue.md) | `latest."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_ELEMENTVALUE.NAME](../../../source/data-model/c/c_elementvalue.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_ELEMENTVALUE.DESCRIPTION](../../../source/data-model/c/c_elementvalue.md) | `latest."description"` |
| `ACCOUNTTYPE` | `varchar` | not_null, accepted values `A` Asset, `E` Expense, `L` Liability, `M` Memo, `O` Owner&#039;s Equity, `R` Revenue | [ADEMPIERE.C_ELEMENTVALUE.ACCOUNTTYPE](../../../source/data-model/c/c_elementvalue.md) | `latest."accounttype"` |
| `ACCOUNTSIGN` | `varchar` | not_null, accepted values `C` Credit, `D` Debit, `N` Natural | [ADEMPIERE.C_ELEMENTVALUE.ACCOUNTSIGN](../../../source/data-model/c/c_elementvalue.md) | `latest."accountsign"` |
| `ISDOCCONTROLLED` | `boolean` |  | [ADEMPIERE.C_ELEMENTVALUE.ISDOCCONTROLLED](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."isdoccontrolled" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ELEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID" | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENT_ID](../../../source/data-model/c/c_elementvalue.md) | `latest."c_element_id"` |
| `ISSUMMARY` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.ISSUMMARY](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.C_ELEMENTVALUE.VALIDFROM](../../../source/data-model/c/c_elementvalue.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.C_ELEMENTVALUE.VALIDTO](../../../source/data-model/c/c_elementvalue.md) | `latest."validto"` |
| `POSTACTUAL` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.POSTACTUAL](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."postactual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTBUDGET` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.POSTBUDGET](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."postbudget" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTENCUMBRANCE` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.POSTENCUMBRANCE](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."postencumbrance" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTSTATISTICAL` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.POSTSTATISTICAL](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."poststatistical" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBANKACCOUNT` | `boolean` |  | [ADEMPIERE.C_ELEMENTVALUE.ISBANKACCOUNT](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."isbankaccount" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BANKACCOUNT_ID` | `bigint` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_ELEMENTVALUE.C_BANKACCOUNT_ID](../../../source/data-model/c/c_elementvalue.md) | `latest."c_bankaccount_id"` |
| `ISFOREIGNCURRENCY` | `boolean` |  | [ADEMPIERE.C_ELEMENTVALUE.ISFOREIGNCURRENCY](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."isforeigncurrency" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_ELEMENTVALUE.C_CURRENCY_ID](../../../source/data-model/c/c_elementvalue.md) | `latest."c_currency_id"` |
| `C_ELEMENTVALUE_UU` | `varchar` |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_UU](../../../source/data-model/c/c_elementvalue.md) | `latest."c_elementvalue_uu"` |
| `ISDETAILBPARTNER` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.ISDETAILBPARTNER](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."isdetailbpartner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDETAILPRODUCT` | `boolean` | not_null | [ADEMPIERE.C_ELEMENTVALUE.ISDETAILPRODUCT](../../../source/data-model/c/c_elementvalue.md) | `CASE latest."isdetailproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BPARTNERTYPE` | `varchar` | accepted values `C` Customer, `E` Employee, `V` Vendor | [ADEMPIERE.C_ELEMENTVALUE.BPARTNERTYPE](../../../source/data-model/c/c_elementvalue.md) | `latest."bpartnertype"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_ELEMENTVALUE_ID` | unique | primary-key | the source's primary key |
| `C_ELEMENTVALUE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CELEMENTVALUE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CELEMENTVALUE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ACCOUNTTYPE` | not_null | not-null | the source column is NOT NULL |
| `ACCOUNTTYPE` | accepted values `A` Asset, `E` Expense, `L` Liability, `M` Memo, `O` Owner&#039;s Equity, `R` Revenue | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ACCOUNTSIGN` | not_null | not-null | the source column is NOT NULL |
| `ACCOUNTSIGN` | accepted values `C` Credit, `D` Debit, `N` Natural | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_ELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ELEMENT_ID` | relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID" | foreign-key | foreign key CELEMENT_CELEMENTVALUE |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |
| `POSTACTUAL` | not_null | not-null | the source column is NOT NULL |
| `POSTBUDGET` | not_null | not-null | the source column is NOT NULL |
| `POSTENCUMBRANCE` | not_null | not-null | the source column is NOT NULL |
| `POSTSTATISTICAL` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CELEMENTVALUE |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CELEMENTVALUE |
| `ISDETAILBPARTNER` | not_null | not-null | the source column is NOT NULL |
| `ISDETAILPRODUCT` | not_null | not-null | the source column is NOT NULL |
| `BPARTNERTYPE` | accepted values `C` Customer, `E` Employee, `V` Vendor | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ELEMENTVALUE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ELEMENTVALUE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ELEMENTVALUE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ELEMENTVALUE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "ACCOUNTTYPE",
    "ACCOUNTSIGN",
    case "ISDOCCONTROLLED" when 'Y' then true when 'N' then false end as "ISDOCCONTROLLED",
    "C_ELEMENT_ID",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    "VALIDFROM",
    "VALIDTO",
    case "POSTACTUAL" when 'Y' then true when 'N' then false end as "POSTACTUAL",
    case "POSTBUDGET" when 'Y' then true when 'N' then false end as "POSTBUDGET",
    case "POSTENCUMBRANCE" when 'Y' then true when 'N' then false end as "POSTENCUMBRANCE",
    case "POSTSTATISTICAL" when 'Y' then true when 'N' then false end as "POSTSTATISTICAL",
    case "ISBANKACCOUNT" when 'Y' then true when 'N' then false end as "ISBANKACCOUNT",
    "C_BANKACCOUNT_ID",
    case "ISFOREIGNCURRENCY" when 'Y' then true when 'N' then false end as "ISFOREIGNCURRENCY",
    "C_CURRENCY_ID",
    "C_ELEMENTVALUE_UU",
    case "ISDETAILBPARTNER" when 'Y' then true when 'N' then false end as "ISDETAILBPARTNER",
    case "ISDETAILPRODUCT" when 'Y' then true when 'N' then false end as "ISDETAILPRODUCT",
    "BPARTNERTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
