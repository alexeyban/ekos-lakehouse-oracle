---
title: "ADEMPIERE__C_VALIDCOMBINATION"
order: 736
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.9e4b87
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_VALIDCOMBINATION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_VALIDCOMBINATION](../../../source/tables/adempiere.c_validcombination.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_VALIDCOMBINATION` |
| Relation | `silver_ADEMPIERE.C_VALIDCOMBINATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_VALIDCOMBINATION.sql` |
| Materialized | table |
| Key | C_VALIDCOMBINATION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_VALIDCOMBINATION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_validcombination_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_VALIDCOMBINATION.AD_CLIENT_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_VALIDCOMBINATION.AD_ORG_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_VALIDCOMBINATION.ISACTIVE](../../../source/tables/adempiere.c_validcombination.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_VALIDCOMBINATION.CREATED](../../../source/tables/adempiere.c_validcombination.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_VALIDCOMBINATION.CREATEDBY](../../../source/tables/adempiere.c_validcombination.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_VALIDCOMBINATION.UPDATED](../../../source/tables/adempiere.c_validcombination.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_VALIDCOMBINATION.UPDATEDBY](../../../source/tables/adempiere.c_validcombination.md) | `bronze."updatedby"` |
| `ALIAS` | `varchar` |  |  | [ADEMPIERE.C_VALIDCOMBINATION.ALIAS](../../../source/tables/adempiere.c_validcombination.md) | `bronze."alias"` |
| `COMBINATION` | `varchar` |  |  | [ADEMPIERE.C_VALIDCOMBINATION.COMBINATION](../../../source/tables/adempiere.c_validcombination.md) | `bronze."combination"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_VALIDCOMBINATION.DESCRIPTION](../../../source/tables/adempiere.c_validcombination.md) | `bronze."description"` |
| `ISFULLYQUALIFIED` | `boolean` |  | not_null | [ADEMPIERE.C_VALIDCOMBINATION.ISFULLYQUALIFIED](../../../source/tables/adempiere.c_validcombination.md) | `CASE bronze."isfullyqualified" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_acctschema_id"` |
| `ACCOUNT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_VALIDCOMBINATION.ACCOUNT_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."account_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_VALIDCOMBINATION.M_PRODUCT_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."m_product_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_BPARTNER_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_bpartner_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_VALIDCOMBINATION.AD_ORGTRX_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."ad_orgtrx_id"` |
| `C_LOCFROM_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_LOCFROM_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_locfrom_id"` |
| `C_LOCTO_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_LOCTO_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_locto_id"` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_SALESREGION_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_salesregion_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_PROJECT_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_ACTIVITY_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_VALIDCOMBINATION.USER1_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_VALIDCOMBINATION.USER2_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."user2_id"` |
| `C_SUBACCT_ID` | `bigint` |  | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | [ADEMPIERE.C_VALIDCOMBINATION.C_SUBACCT_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_subacct_id"` |
| `USERELEMENT1_ID` | `bigint` |  |  | [ADEMPIERE.C_VALIDCOMBINATION.USERELEMENT1_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."userelement1_id"` |
| `USERELEMENT2_ID` | `bigint` |  |  | [ADEMPIERE.C_VALIDCOMBINATION.USERELEMENT2_ID](../../../source/tables/adempiere.c_validcombination.md) | `bronze."userelement2_id"` |
| `C_VALIDCOMBINATION_UU` | `varchar` |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_UU](../../../source/tables/adempiere.c_validcombination.md) | `bronze."c_validcombination_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_VALIDCOMBINATION_ID` | unique | primary-key | the source's primary key | — |
| `C_VALIDCOMBINATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_VC | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_VC | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISFULLYQUALIFIED` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CVALIDCOMBINATION | — |
| `ACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ACCOUNT_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEACCOUNT_VC | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_VC | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_VC | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_VC | — |
| `C_LOCFROM_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key MLOCATIONFROM_VC | — |
| `C_LOCTO_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key MLOCATIONTO_VC | — |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_VC | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_VC | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key SOCAMPAIGN_VC | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CVALIDCOMBINATION | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_VC | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_VC | — |
| `C_SUBACCT_ID` | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | foreign-key | foreign key CSUBACCT_CVALIDCOMBINATION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_VALIDCOMBINATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_VALIDCOMBINATION') }}
)

select
    "C_VALIDCOMBINATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "ALIAS",
    "COMBINATION",
    "DESCRIPTION",
    case "ISFULLYQUALIFIED" when 'Y' then true when 'N' then false end as "ISFULLYQUALIFIED",
    "C_ACCTSCHEMA_ID",
    "ACCOUNT_ID",
    "M_PRODUCT_ID",
    "C_BPARTNER_ID",
    "AD_ORGTRX_ID",
    "C_LOCFROM_ID",
    "C_LOCTO_ID",
    "C_SALESREGION_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "C_SUBACCT_ID",
    "USERELEMENT1_ID",
    "USERELEMENT2_ID",
    "C_VALIDCOMBINATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
