---
title: "ADEMPIERE__C_CASHPLAN"
order: 589
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d9d491
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_CASHPLAN

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CASHPLAN](../../../source/tables/adempiere.c_cashplan.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CASHPLAN` |
| Relation | `silver_ADEMPIERE.C_CASHPLAN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CASHPLAN.sql` |
| Materialized | table |
| Key | C_CASHPLAN_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLAN.AD_CLIENT_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLAN.AD_ORG_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."ad_org_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_CASHPLAN.AD_ORGTRX_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."ad_orgtrx_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_CASHPLAN.C_ACTIVITY_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."c_activity_id"` |
| `CASHFLOWTYPE` | `varchar` |  | accepted_values ['F', 'I', 'O'] | [ADEMPIERE.C_CASHPLAN.CASHFLOWTYPE](../../../source/tables/adempiere.c_cashplan.md) | `bronze."cashflowtype"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_CASHPLAN.C_BPARTNER_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."c_bpartner_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_CASHPLAN.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."c_campaign_id"` |
| `C_CASHPLAN_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_CASHPLAN.C_CASHPLAN_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."c_cashplan_id"` |
| `COPYFROM` | `varchar` |  |  | [ADEMPIERE.C_CASHPLAN.COPYFROM](../../../source/tables/adempiere.c_cashplan.md) | `bronze."copyfrom"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_CASHPLAN.C_PROJECT_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."c_project_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CASHPLAN.CREATED](../../../source/tables/adempiere.c_cashplan.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLAN.CREATEDBY](../../../source/tables/adempiere.c_cashplan.md) | `bronze."createdby"` |
| `DATEDOC` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CASHPLAN.DATEDOC](../../../source/tables/adempiere.c_cashplan.md) | `bronze."datedoc"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_CASHPLAN.DESCRIPTION](../../../source/tables/adempiere.c_cashplan.md) | `bronze."description"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.C_CASHPLAN.DOCUMENTNO](../../../source/tables/adempiere.c_cashplan.md) | `bronze."documentno"` |
| `GENERATEPERIODIC` | `varchar` |  |  | [ADEMPIERE.C_CASHPLAN.GENERATEPERIODIC](../../../source/tables/adempiere.c_cashplan.md) | `bronze."generateperiodic"` |
| `GRANDTOTAL` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_CASHPLAN.GRANDTOTAL](../../../source/tables/adempiere.c_cashplan.md) | `bronze."grandtotal"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_CASHPLAN.ISACTIVE](../../../source/tables/adempiere.c_cashplan.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.C_CASHPLAN.ISAPPROVED](../../../source/tables/adempiere.c_cashplan.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSOTRX` | `boolean` |  | not_null | [ADEMPIERE.C_CASHPLAN.ISSOTRX](../../../source/tables/adempiere.c_cashplan.md) | `CASE bronze."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_CASHPLAN.PROCESSED](../../../source/tables/adempiere.c_cashplan.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CASHPLAN.UPDATED](../../../source/tables/adempiere.c_cashplan.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLAN.UPDATEDBY](../../../source/tables/adempiere.c_cashplan.md) | `bronze."updatedby"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_CASHPLAN.USER1_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_CASHPLAN.USER2_ID](../../../source/tables/adempiere.c_cashplan.md) | `bronze."user2_id"` |
| `C_CASHPLAN_UU` | `varchar` |  |  | [ADEMPIERE.C_CASHPLAN.C_CASHPLAN_UU](../../../source/tables/adempiere.c_cashplan.md) | `bronze."c_cashplan_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CCASHPLAN | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CCASHPLAN | — |
| `CASHFLOWTYPE` | accepted_values ['F', 'I', 'O'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CCASHPLAN | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CCASHPLAN | — |
| `C_CASHPLAN_ID` | unique | primary-key | the source's primary key | — |
| `C_CASHPLAN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CCASHPLAN | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `GRANDTOTAL` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_CCASHPLAN | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_CCASHPLAN | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CASHPLAN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CASHPLAN') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ORGTRX_ID",
    "C_ACTIVITY_ID",
    "CASHFLOWTYPE",
    "C_BPARTNER_ID",
    "C_CAMPAIGN_ID",
    "C_CASHPLAN_ID",
    "COPYFROM",
    "C_PROJECT_ID",
    "CREATED",
    "CREATEDBY",
    "DATEDOC",
    "DESCRIPTION",
    "DOCUMENTNO",
    "GENERATEPERIODIC",
    "GRANDTOTAL",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "USER2_ID",
    "C_CASHPLAN_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
