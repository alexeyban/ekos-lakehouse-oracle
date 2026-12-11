---
title: "ADEMPIERE__GL_BUDGETCONTROL"
order: 754
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.3f8ac7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__GL_BUDGETCONTROL

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_BUDGETCONTROL](../../../source/tables/adempiere.gl_budgetcontrol.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_BUDGETCONTROL` |
| Relation | `silver_ADEMPIERE.GL_BUDGETCONTROL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_BUDGETCONTROL.sql` |
| Materialized | table |
| Key | GL_BUDGETCONTROL_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `GL_BUDGETCONTROL_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.GL_BUDGETCONTROL.GL_BUDGETCONTROL_ID](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."gl_budgetcontrol_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.AD_CLIENT_ID](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.AD_ORG_ID](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.ISACTIVE](../../../source/tables/adempiere.gl_budgetcontrol.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.CREATED](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.CREATEDBY](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.UPDATED](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.UPDATEDBY](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.NAME](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.GL_BUDGETCONTROL.DESCRIPTION](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.GL_BUDGETCONTROL.HELP](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."help"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.GL_BUDGETCONTROL.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."c_acctschema_id"` |
| `GL_BUDGET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | [ADEMPIERE.GL_BUDGETCONTROL.GL_BUDGET_ID](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."gl_budget_id"` |
| `COMMITMENTTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'C', 'N', 'O', 'S'] | [ADEMPIERE.GL_BUDGETCONTROL.COMMITMENTTYPE](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."commitmenttype"` |
| `ISBEFOREAPPROVAL` | `boolean` |  | not_null | [ADEMPIERE.GL_BUDGETCONTROL.ISBEFOREAPPROVAL](../../../source/tables/adempiere.gl_budgetcontrol.md) | `CASE latest."isbeforeapproval" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BUDGETCONTROLSCOPE` | `varchar` |  | not_null, accepted_values ['P', 'T', 'Y'] | [ADEMPIERE.GL_BUDGETCONTROL.BUDGETCONTROLSCOPE](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."budgetcontrolscope"` |
| `GL_BUDGETCONTROL_UU` | `varchar` |  |  | [ADEMPIERE.GL_BUDGETCONTROL.GL_BUDGETCONTROL_UU](../../../source/tables/adempiere.gl_budgetcontrol.md) | `latest."gl_budgetcontrol_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `GL_BUDGETCONTROL_ID` | unique | primary-key | the source's primary key | — |
| `GL_BUDGETCONTROL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_GLBUDGETCONTROL | — |
| `GL_BUDGET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `GL_BUDGET_ID` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | foreign-key | foreign key GLBUDGET_GLBUDGETCONTROL | — |
| `COMMITMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `COMMITMENTTYPE` | accepted_values ['A', 'B', 'C', 'N', 'O', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISBEFOREAPPROVAL` | not_null | not-null | the source column is NOT NULL | — |
| `BUDGETCONTROLSCOPE` | not_null | not-null | the source column is NOT NULL | — |
| `BUDGETCONTROLSCOPE` | accepted_values ['P', 'T', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_BUDGETCONTROL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_BUDGETCONTROL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "GL_BUDGETCONTROL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "GL_BUDGETCONTROL_ID",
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
    "C_ACCTSCHEMA_ID",
    "GL_BUDGET_ID",
    "COMMITMENTTYPE",
    case "ISBEFOREAPPROVAL" when 'Y' then true when 'N' then false end as "ISBEFOREAPPROVAL",
    "BUDGETCONTROLSCOPE",
    "GL_BUDGETCONTROL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
