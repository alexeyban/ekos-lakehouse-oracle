---
title: "ADEMPIERE__PA_REPORTLINE"
order: 951
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fb9f43
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_REPORTLINE

The silver table `silver_ADEMPIERE.PA_REPORTLINE` holds the source table `ADEMPIERE.PA_REPORTLINE` cleaned and typed for use: 31 column(s) checked by 28 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_REPORTLINE` |
| Relation | `silver_ADEMPIERE.PA_REPORTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_REPORTLINE.sql` |
| Materialized | table |
| Key | PA_REPORTLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_REPORTLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINE_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."pa_reportline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTLINE.AD_CLIENT_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTLINE.AD_ORG_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_REPORTLINE.ISACTIVE](../../../source/data-model/pa/pa_reportline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTLINE.CREATED](../../../source/data-model/pa/pa_reportline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTLINE.CREATEDBY](../../../source/data-model/pa/pa_reportline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTLINE.UPDATED](../../../source/data-model/pa/pa_reportline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTLINE.UPDATEDBY](../../../source/data-model/pa/pa_reportline.md) | `latest."updatedby"` |
| `PA_REPORTLINESET_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID" | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINESET_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."pa_reportlineset_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_REPORTLINE.NAME](../../../source/data-model/pa/pa_reportline.md) | `latest."name"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.PA_REPORTLINE.SEQNO](../../../source/data-model/pa/pa_reportline.md) | `latest."seqno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_REPORTLINE.DESCRIPTION](../../../source/data-model/pa/pa_reportline.md) | `latest."description"` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.PA_REPORTLINE.ISPRINTED](../../../source/data-model/pa/pa_reportline.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PARENT_ID` | `bigint` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | [ADEMPIERE.PA_REPORTLINE.PARENT_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."parent_id"` |
| `ISSUMMARY` | `varchar` | not_null | [ADEMPIERE.PA_REPORTLINE.ISSUMMARY](../../../source/data-model/pa/pa_reportline.md) | `latest."issummary"` |
| `LINETYPE` | `varchar` | not_null, accepted values `B` Blank line, `C` Calculation, `S` Segment Value | [ADEMPIERE.PA_REPORTLINE.LINETYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."linetype"` |
| `CALCULATIONTYPE` | `varchar` | accepted values `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), `S` Subtract (Op1-Op2) | [ADEMPIERE.PA_REPORTLINE.CALCULATIONTYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."calculationtype"` |
| `OPER_1_ID` | `bigint` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | [ADEMPIERE.PA_REPORTLINE.OPER_1_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."oper_1_id"` |
| `OPER_2_ID` | `bigint` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | [ADEMPIERE.PA_REPORTLINE.OPER_2_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."oper_2_id"` |
| `POSTINGTYPE` | `varchar` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.PA_REPORTLINE.POSTINGTYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."postingtype"` |
| `GL_BUDGET_ID` | `bigint` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | [ADEMPIERE.PA_REPORTLINE.GL_BUDGET_ID](../../../source/data-model/pa/pa_reportline.md) | `latest."gl_budget_id"` |
| `AMOUNTTYPE` | `varchar` |  | [ADEMPIERE.PA_REPORTLINE.AMOUNTTYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."amounttype"` |
| `PAAMOUNTTYPE` | `varchar` | accepted values `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, `Q` Quantity (expected sign), `R` Quantity (accounted sign), `S` Balance (accounted sign) | [ADEMPIERE.PA_REPORTLINE.PAAMOUNTTYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."paamounttype"` |
| `PAPERIODTYPE` | `varchar` | accepted values `N` Natural, `P` Period, `T` Total, `Y` Year | [ADEMPIERE.PA_REPORTLINE.PAPERIODTYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."paperiodtype"` |
| `PA_REPORTLINE_UU` | `varchar` |  | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINE_UU](../../../source/data-model/pa/pa_reportline.md) | `latest."pa_reportline_uu"` |
| `ISINVERSEDEBITCREDITONLY` | `boolean` | not_null | [ADEMPIERE.PA_REPORTLINE.ISINVERSEDEBITCREDITONLY](../../../source/data-model/pa/pa_reportline.md) | `CASE latest."isinversedebitcreditonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHOWOPPOSITESIGN` | `boolean` |  | [ADEMPIERE.PA_REPORTLINE.ISSHOWOPPOSITESIGN](../../../source/data-model/pa/pa_reportline.md) | `CASE latest."isshowoppositesign" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `OVERLINESTROKETYPE` | `varchar` | accepted values `DDS` Double Dashed, `DDT` Double Dotted, `DS` Dashed, `DSD` Double Solid, `DT` Dotted, `SD` Solid | [ADEMPIERE.PA_REPORTLINE.OVERLINESTROKETYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."overlinestroketype"` |
| `UNDERLINESTROKETYPE` | `varchar` | accepted values `DDS` Double Dashed, `DDT` Double Dotted, `DS` Dashed, `DSD` Double Solid, `DT` Dotted, `SD` Solid | [ADEMPIERE.PA_REPORTLINE.UNDERLINESTROKETYPE](../../../source/data-model/pa/pa_reportline.md) | `latest."underlinestroketype"` |
| `ROUNDFACTOR` | `bigint` |  | [ADEMPIERE.PA_REPORTLINE.ROUNDFACTOR](../../../source/data-model/pa/pa_reportline.md) | `latest."roundfactor"` |
| `MULTIPLIER` | `decimal(38,10)` |  | [ADEMPIERE.PA_REPORTLINE.MULTIPLIER](../../../source/data-model/pa/pa_reportline.md) | `latest."multiplier"` |

Description is given for 1 of 31 rows only: `LINETYPE` ((C)alculation (S)egmentValue).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_REPORTLINE_ID` | unique | primary-key | the source's primary key |
| `PA_REPORTLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTLINESET_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTLINESET_ID` | relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID" | foreign-key | foreign key PAREPORTLINESET_LINE |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `PARENT_ID` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | foreign-key | foreign key PAREPORTLINE_PARENT |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |
| `LINETYPE` | not_null | not-null | the source column is NOT NULL |
| `LINETYPE` | accepted values `B` Blank line, `C` Calculation, `S` Segment Value | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CALCULATIONTYPE` | accepted values `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), `S` Subtract (Op1-Op2) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `OPER_1_ID` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | foreign-key | foreign key PAREPORTLINE_OPER1 |
| `OPER_2_ID` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | foreign-key | foreign key PAREPORTLINE_OPER2 |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `GL_BUDGET_ID` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | foreign-key | foreign key GLBUDGET_PAREPORTLINE |
| `PAAMOUNTTYPE` | accepted values `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, `Q` Quantity (expected sign), `R` Quantity (accounted sign), `S` Balance (accounted sign) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PAPERIODTYPE` | accepted values `N` Natural, `P` Period, `T` Total, `Y` Year | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISINVERSEDEBITCREDITONLY` | not_null | not-null | the source column is NOT NULL |
| `OVERLINESTROKETYPE` | accepted values `DDS` Double Dashed, `DDT` Double Dotted, `DS` Dashed, `DSD` Double Solid, `DT` Dotted, `SD` Solid | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UNDERLINESTROKETYPE` | accepted values `DDS` Double Dashed, `DDT` Double Dotted, `DS` Dashed, `DSD` Double Solid, `DT` Dotted, `SD` Solid | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_REPORTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_REPORTLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_REPORTLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_REPORTLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "PA_REPORTLINESET_ID",
    "NAME",
    "SEQNO",
    "DESCRIPTION",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "PARENT_ID",
    "ISSUMMARY",
    "LINETYPE",
    "CALCULATIONTYPE",
    "OPER_1_ID",
    "OPER_2_ID",
    "POSTINGTYPE",
    "GL_BUDGET_ID",
    "AMOUNTTYPE",
    "PAAMOUNTTYPE",
    "PAPERIODTYPE",
    "PA_REPORTLINE_UU",
    case "ISINVERSEDEBITCREDITONLY" when 'Y' then true when 'N' then false end as "ISINVERSEDEBITCREDITONLY",
    case "ISSHOWOPPOSITESIGN" when 'Y' then true when 'N' then false end as "ISSHOWOPPOSITESIGN",
    "OVERLINESTROKETYPE",
    "UNDERLINESTROKETYPE",
    "ROUNDFACTOR",
    "MULTIPLIER",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
