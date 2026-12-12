---
title: "ADEMPIERE__PA_REPORTCOLUMN"
order: 947
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4bda24
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_REPORTCOLUMN

The silver table `silver_ADEMPIERE.PA_REPORTCOLUMN` holds the source table `ADEMPIERE.PA_REPORTCOLUMN` cleaned and typed for use: 59 column(s) checked by 50 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_REPORTCOLUMN` |
| Relation | `silver_ADEMPIERE.PA_REPORTCOLUMN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_REPORTCOLUMN.sql` |
| Materialized | table |
| Key | PA_REPORTCOLUMN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_REPORTCOLUMN_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_REPORTCOLUMN.PA_REPORTCOLUMN_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."pa_reportcolumn_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.AD_CLIENT_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.AD_ORG_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISACTIVE](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.CREATED](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.CREATEDBY](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.UPDATED](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.UPDATEDBY](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."updatedby"` |
| `PA_REPORTCOLUMNSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID" | [ADEMPIERE.PA_REPORTCOLUMN.PA_REPORTCOLUMNSET_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."pa_reportcolumnset_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.NAME](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."name"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.SEQNO](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."seqno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_REPORTCOLUMN.DESCRIPTION](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."description"` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISPRINTED](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.PA_REPORTCOLUMN.POSTINGTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."postingtype"` |
| `GL_BUDGET_ID` | `bigint` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | [ADEMPIERE.PA_REPORTCOLUMN.GL_BUDGET_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."gl_budget_id"` |
| `COLUMNTYPE` | `varchar` | not_null, accepted values `C` Calculation, `R` Relative Period, `S` Segment Value | [ADEMPIERE.PA_REPORTCOLUMN.COLUMNTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."columntype"` |
| `RELATIVEPERIOD` | `bigint` |  | [ADEMPIERE.PA_REPORTCOLUMN.RELATIVEPERIOD](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."relativeperiod"` |
| `CURRENCYTYPE` | `varchar` | accepted values `A` Accounting Currency, `S` Source Currency | [ADEMPIERE.PA_REPORTCOLUMN.CURRENCYTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."currencytype"` |
| `CALCULATIONTYPE` | `varchar` | accepted values `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), `S` Subtract (Op1-Op2) | [ADEMPIERE.PA_REPORTCOLUMN.CALCULATIONTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."calculationtype"` |
| `AMOUNTTYPE` | `varchar` |  | [ADEMPIERE.PA_REPORTCOLUMN.AMOUNTTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."amounttype"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_CURRENCY_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_currency_id"` |
| `ISADHOCCONVERSION` | `boolean` |  | [ADEMPIERE.PA_REPORTCOLUMN.ISADHOCCONVERSION](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isadhocconversion" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `OPER_1_ID` | `bigint` | relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID" | [ADEMPIERE.PA_REPORTCOLUMN.OPER_1_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."oper_1_id"` |
| `OPER_2_ID` | `bigint` | relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID" | [ADEMPIERE.PA_REPORTCOLUMN.OPER_2_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."oper_2_id"` |
| `ELEMENTTYPE` | `varchar` | accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2 | [ADEMPIERE.PA_REPORTCOLUMN.ELEMENTTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."elementtype"` |
| `ORG_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_REPORTCOLUMN.ORG_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."org_id"` |
| `C_ELEMENTVALUE_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_ELEMENTVALUE_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_elementvalue_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_PROJECT_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_project_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_BPARTNER_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_bpartner_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PA_REPORTCOLUMN.M_PRODUCT_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."m_product_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_CAMPAIGN_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_campaign_id"` |
| `C_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_LOCATION_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_location_id"` |
| `C_SALESREGION_ID` | `bigint` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_SALESREGION_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_salesregion_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.PA_REPORTCOLUMN.C_ACTIVITY_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."c_activity_id"` |
| `USERELEMENT1_ID` | `bigint` |  | [ADEMPIERE.PA_REPORTCOLUMN.USERELEMENT1_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."userelement1_id"` |
| `USERELEMENT2_ID` | `bigint` |  | [ADEMPIERE.PA_REPORTCOLUMN.USERELEMENT2_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."userelement2_id"` |
| `ISINCLUDENULLSORG` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSORG](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsorg" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSELEMENTVALUE` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSELEMENTVALUE](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullselementvalue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSBPARTNER` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSBPARTNER](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsbpartner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSPRODUCT` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSPRODUCT](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSLOCATION` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSLOCATION](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullslocation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSPROJECT` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSPROJECT](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsproject" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSSALESREGION` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSSALESREGION](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullssalesregion" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSACTIVITY` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSACTIVITY](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsactivity" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSCAMPAIGN` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSCAMPAIGN](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullscampaign" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSUSERELEMENT1` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSUSERELEMENT1](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsuserelement1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSUSERELEMENT2` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSUSERELEMENT2](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsuserelement2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `FACTOR` | `varchar` | accepted values `M` Million, `k` Thousand | [ADEMPIERE.PA_REPORTCOLUMN.FACTOR](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."factor"` |
| `FORMATPATTERN` | `varchar` |  | [ADEMPIERE.PA_REPORTCOLUMN.FORMATPATTERN](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."formatpattern"` |
| `ISINCLUDENULLSORGTRX` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCOLUMN.ISINCLUDENULLSORGTRX](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isincludenullsorgtrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_REPORTCOLUMN.AD_ORGTRX_ID](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."ad_orgtrx_id"` |
| `PAPERIODTYPE` | `varchar` | accepted values `N` Natural, `P` Period, `T` Total, `Y` Year | [ADEMPIERE.PA_REPORTCOLUMN.PAPERIODTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."paperiodtype"` |
| `PAAMOUNTTYPE` | `varchar` | accepted values `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, `Q` Quantity (expected sign), `R` Quantity (accounted sign), `S` Balance (accounted sign) | [ADEMPIERE.PA_REPORTCOLUMN.PAAMOUNTTYPE](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."paamounttype"` |
| `PA_REPORTCOLUMN_UU` | `varchar` |  | [ADEMPIERE.PA_REPORTCOLUMN.PA_REPORTCOLUMN_UU](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."pa_reportcolumn_uu"` |
| `OPER_2_LINENAME` | `varchar` |  | [ADEMPIERE.PA_REPORTCOLUMN.OPER_2_LINENAME](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."oper_2_linename"` |
| `ISALLOWOPPOSITESIGN` | `boolean` |  | [ADEMPIERE.PA_REPORTCOLUMN.ISALLOWOPPOSITESIGN](../../../source/data-model/pa/pa_reportcolumn.md) | `CASE latest."isallowoppositesign" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RELATIVEPERIODTO` | `decimal(38,10)` |  | [ADEMPIERE.PA_REPORTCOLUMN.RELATIVEPERIODTO](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."relativeperiodto"` |
| `ROUNDFACTOR` | `bigint` |  | [ADEMPIERE.PA_REPORTCOLUMN.ROUNDFACTOR](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."roundfactor"` |
| `MULTIPLIER` | `decimal(38,10)` |  | [ADEMPIERE.PA_REPORTCOLUMN.MULTIPLIER](../../../source/data-model/pa/pa_reportcolumn.md) | `latest."multiplier"` |

Description is given for 4 of 59 rows only: `COLUMNTYPE` ((R)elativePeriod - (C)alculation - (S)egmentElementType); `CURRENCYTYPE` ((S)ource or (A)ccounted); `CALCULATIONTYPE` ((A)dd - (S)ubtract - (P)ercentage); `AMOUNTTYPE` ((D)r only - (C)r only - (B)alance).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_REPORTCOLUMN_ID` | unique | primary-key | the source's primary key |
| `PA_REPORTCOLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTCOLUMNSET_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTCOLUMNSET_ID` | relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID" | foreign-key | foreign key PAREPORTCOLUMNSET_COLUMN |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `GL_BUDGET_ID` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | foreign-key | foreign key GLBUDGET_PAREPORTCOLUMN |
| `COLUMNTYPE` | not_null | not-null | the source column is NOT NULL |
| `COLUMNTYPE` | accepted values `C` Calculation, `R` Relative Period, `S` Segment Value | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CURRENCYTYPE` | accepted values `A` Accounting Currency, `S` Source Currency | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CALCULATIONTYPE` | accepted values `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), `S` Subtract (Op1-Op2) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_PAREPORTCOLUMN |
| `OPER_1_ID` | relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID" | foreign-key | foreign key PAREPORTCOLUMN_OPER1 |
| `OPER_2_ID` | relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID" | foreign-key | foreign key PAREPORTCOLUMN_OPER2 |
| `ELEMENTTYPE` | accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2 | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_PAREPORTCOLUMN |
| `C_ELEMENTVALUE_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUE_PAREPORTCOLUMN |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_PAREPORTCOLUMN |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_PAREPORTCOLUMN |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PAREPORTCOLUMN |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_PAREPORTCOLUMN |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_PAREPORTCOLUMN |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_PAREPORTCOLUMN |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_PAREPORTCOLUMN |
| `ISINCLUDENULLSORG` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSELEMENTVALUE` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSBPARTNER` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSPRODUCT` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSLOCATION` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSPROJECT` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSSALESREGION` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSACTIVITY` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSCAMPAIGN` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSUSERELEMENT1` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSUSERELEMENT2` | not_null | not-null | the source column is NOT NULL |
| `FACTOR` | accepted values `M` Million, `k` Thousand | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISINCLUDENULLSORGTRX` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_PAREPORTCOLUMN |
| `PAPERIODTYPE` | accepted values `N` Natural, `P` Period, `T` Total, `Y` Year | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PAAMOUNTTYPE` | accepted values `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, `Q` Quantity (expected sign), `R` Quantity (accounted sign), `S` Balance (accounted sign) | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_REPORTCOLUMN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_REPORTCOLUMN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_REPORTCOLUMN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_REPORTCOLUMN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "PA_REPORTCOLUMNSET_ID",
    "NAME",
    "SEQNO",
    "DESCRIPTION",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "POSTINGTYPE",
    "GL_BUDGET_ID",
    "COLUMNTYPE",
    "RELATIVEPERIOD",
    "CURRENCYTYPE",
    "CALCULATIONTYPE",
    "AMOUNTTYPE",
    "C_CURRENCY_ID",
    case "ISADHOCCONVERSION" when 'Y' then true when 'N' then false end as "ISADHOCCONVERSION",
    "OPER_1_ID",
    "OPER_2_ID",
    "ELEMENTTYPE",
    "ORG_ID",
    "C_ELEMENTVALUE_ID",
    "C_PROJECT_ID",
    "C_BPARTNER_ID",
    "M_PRODUCT_ID",
    "C_CAMPAIGN_ID",
    "C_LOCATION_ID",
    "C_SALESREGION_ID",
    "C_ACTIVITY_ID",
    "USERELEMENT1_ID",
    "USERELEMENT2_ID",
    case "ISINCLUDENULLSORG" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSORG",
    case "ISINCLUDENULLSELEMENTVALUE" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSELEMENTVALUE",
    case "ISINCLUDENULLSBPARTNER" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSBPARTNER",
    case "ISINCLUDENULLSPRODUCT" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSPRODUCT",
    case "ISINCLUDENULLSLOCATION" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSLOCATION",
    case "ISINCLUDENULLSPROJECT" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSPROJECT",
    case "ISINCLUDENULLSSALESREGION" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSSALESREGION",
    case "ISINCLUDENULLSACTIVITY" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSACTIVITY",
    case "ISINCLUDENULLSCAMPAIGN" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSCAMPAIGN",
    case "ISINCLUDENULLSUSERELEMENT1" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSUSERELEMENT1",
    case "ISINCLUDENULLSUSERELEMENT2" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSUSERELEMENT2",
    "FACTOR",
    "FORMATPATTERN",
    case "ISINCLUDENULLSORGTRX" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSORGTRX",
    "AD_ORGTRX_ID",
    "PAPERIODTYPE",
    "PAAMOUNTTYPE",
    "PA_REPORTCOLUMN_UU",
    "OPER_2_LINENAME",
    case "ISALLOWOPPOSITESIGN" when 'Y' then true when 'N' then false end as "ISALLOWOPPOSITESIGN",
    "RELATIVEPERIODTO",
    "ROUNDFACTOR",
    "MULTIPLIER",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
