---
title: "ADEMPIERE__C_ACCTSCHEMA_ELEMENT"
order: 550
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c0eab2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ACCTSCHEMA_ELEMENT

The silver table `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` holds the source table `ADEMPIERE.C_ACCTSCHEMA_ELEMENT` cleaned and typed for use: 26 column(s) checked by 30 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` |
| Relation | `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ACCTSCHEMA_ELEMENT.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ELEMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ACCTSCHEMA_ELEMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_ACCTSCHEMA_ELEMENT_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_acctschema_element_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.ISACTIVE](../../../source/data-model/c/c_acctschema_element.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.CREATED](../../../source/data-model/c/c_acctschema_element.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.CREATEDBY](../../../source/data-model/c/c_acctschema_element.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.UPDATED](../../../source/data-model/c/c_acctschema_element.md) | `bronze."updated"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.AD_ORG_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."ad_org_id"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.UPDATEDBY](../../../source/data-model/c/c_acctschema_element.md) | `bronze."updatedby"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_acctschema_id"` |
| `ELEMENTTYPE` | `varchar` | not_null, accepted values `AC` Account, `AI` Attribute Set Instance, `AS` Asset, `AY` Activity, `BP` BPartner, `CC` Cost Center, `CH` Charge, `DP` Department, `EP` Employee, `F1` Custom Field 1, `F2` Custom Field 2, `F3` Custom Field 3, `F4` Custom Field 4, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `WH` Warehouse, `X1` User Column 1, `X2` User Column 2 | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.ELEMENTTYPE](../../../source/data-model/c/c_acctschema_element.md) | `bronze."elementtype"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.NAME](../../../source/data-model/c/c_acctschema_element.md) | `bronze."name"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.SEQNO](../../../source/data-model/c/c_acctschema_element.md) | `bronze."seqno"` |
| `C_ELEMENT_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_ELEMENT_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_element_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.AD_CLIENT_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."ad_client_id"` |
| `ISMANDATORY` | `boolean` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.ISMANDATORY](../../../source/data-model/c/c_acctschema_element.md) | `CASE bronze."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBALANCED` | `boolean` | not_null | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.ISBALANCED](../../../source/data-model/c/c_acctschema_element.md) | `CASE bronze."isbalanced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ORG_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.ORG_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."org_id"` |
| `C_ELEMENTVALUE_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_ELEMENTVALUE_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_elementvalue_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.M_PRODUCT_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."m_product_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_BPARTNER_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_bpartner_id"` |
| `C_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_LOCATION_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_location_id"` |
| `C_SALESREGION_ID` | `bigint` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_SALESREGION_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_salesregion_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_PROJECT_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_CAMPAIGN_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_ACTIVITY_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_activity_id"` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.AD_COLUMN_ID](../../../source/data-model/c/c_acctschema_element.md) | `bronze."ad_column_id"` |
| `C_ACCTSCHEMA_ELEMENT_UU` | `varchar` |  | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT.C_ACCTSCHEMA_ELEMENT_UU](../../../source/data-model/c/c_acctschema_element.md) | `bronze."c_acctschema_element_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_ACCTSCHEMA_ELEMENT_ID` | unique | primary-key | the source's primary key |
| `C_ACCTSCHEMA_ELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGID_C_ASCHEMAELEMENT |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CASCHEMAELEMENT |
| `ELEMENTTYPE` | not_null | not-null | the source column is NOT NULL |
| `ELEMENTTYPE` | accepted values `AC` Account, `AI` Attribute Set Instance, `AS` Asset, `AY` Activity, `BP` BPartner, `CC` Cost Center, `CH` Charge, `DP` Department, `EP` Employee, `F1` Custom Field 1, `F2` Custom Field 2, `F3` Custom Field 3, `F4` Custom Field 4, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `WH` Warehouse, `X1` User Column 1, `X2` User Column 2 | code-list | the application model's list (code-declared; the dictionary can add values) |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `C_ELEMENT_ID` | relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID" | foreign-key | foreign key CELEMENT_CASCHEMAELEMENT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CASCHEMAELEMENT |
| `ISMANDATORY` | not_null | not-null | the source column is NOT NULL |
| `ISBALANCED` | not_null | not-null | the source column is NOT NULL |
| `ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CASCHEMAELEMENT |
| `C_ELEMENTVALUE_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUE_CASCHEMAELEMENT |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CASCHEMAELEMENT |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBUSPARTNER_CASCHEMAELEMENT |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_CASCHEMAELEMENT |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_CASCHEMAELEMENT |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CASCHEMAELEMENT |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key SOCAMPAIGN_CASCHEMAELEMENT |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CACCTSCHEMAELEMENT |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_CACCTSCHEMAELEMENT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ACCTSCHEMA_ELEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ACCTSCHEMA_ELEMENT') }}
)

select
    "C_ACCTSCHEMA_ELEMENT_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "AD_ORG_ID",
    "UPDATEDBY",
    "C_ACCTSCHEMA_ID",
    "ELEMENTTYPE",
    "NAME",
    "SEQNO",
    "C_ELEMENT_ID",
    "AD_CLIENT_ID",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    case "ISBALANCED" when 'Y' then true when 'N' then false end as "ISBALANCED",
    "ORG_ID",
    "C_ELEMENTVALUE_ID",
    "M_PRODUCT_ID",
    "C_BPARTNER_ID",
    "C_LOCATION_ID",
    "C_SALESREGION_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "AD_COLUMN_ID",
    "C_ACCTSCHEMA_ELEMENT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
