---
title: "ADEMPIERE__C_ALLOCATIONHDR"
order: 557
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1565e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ALLOCATIONHDR

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ALLOCATIONHDR](../../../source/tables/adempiere.c_allocationhdr.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ALLOCATIONHDR` |
| Relation | `silver_ADEMPIERE.C_ALLOCATIONHDR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ALLOCATIONHDR.sql` |
| Materialized | table |
| Key | C_ALLOCATIONHDR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ALLOCATIONHDR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ALLOCATIONHDR.C_ALLOCATIONHDR_ID](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."c_allocationhdr_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.AD_CLIENT_ID](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.AD_ORG_ID](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.ISACTIVE](../../../source/tables/adempiere.c_allocationhdr.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.CREATED](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.CREATEDBY](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.UPDATED](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.UPDATEDBY](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.DOCUMENTNO](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."documentno"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_ALLOCATIONHDR.DESCRIPTION](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."description"` |
| `DATETRX` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.DATETRX](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."datetrx"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.DATEACCT](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."dateacct"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_ALLOCATIONHDR.C_CURRENCY_ID](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."c_currency_id"` |
| `APPROVALAMT` | `decimal(38,1)` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.APPROVALAMT](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."approvalamt"` |
| `ISMANUAL` | `boolean` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.ISMANUAL](../../../source/tables/adempiere.c_allocationhdr.md) | `CASE bronze."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` |  | not_null, accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.C_ALLOCATIONHDR.DOCSTATUS](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` |  | not_null, accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.C_ALLOCATIONHDR.DOCACTION](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."docaction"` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.ISAPPROVED](../../../source/tables/adempiere.c_allocationhdr.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_ALLOCATIONHDR.PROCESSING](../../../source/tables/adempiere.c_allocationhdr.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.PROCESSED](../../../source/tables/adempiere.c_allocationhdr.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.C_ALLOCATIONHDR.POSTED](../../../source/tables/adempiere.c_allocationhdr.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSEDON` | `decimal(38,0)` |  |  | [ADEMPIERE.C_ALLOCATIONHDR.PROCESSEDON](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."processedon"` |
| `C_ALLOCATIONHDR_UU` | `varchar` |  |  | [ADEMPIERE.C_ALLOCATIONHDR.C_ALLOCATIONHDR_UU](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."c_allocationhdr_uu"` |
| `REVERSAL_ID` | `bigint` |  | relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID" | [ADEMPIERE.C_ALLOCATIONHDR.REVERSAL_ID](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."reversal_id"` |
| `C_DOCTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_ALLOCATIONHDR.C_DOCTYPE_ID](../../../source/tables/adempiere.c_allocationhdr.md) | `bronze."c_doctype_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ALLOCATIONHDR_ID` | unique | primary-key | the source's primary key | — |
| `C_ALLOCATIONHDR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `DATETRX` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CALLOCATION | — |
| `APPROVALAMT` | not_null | not-null | the source column is NOT NULL | — |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `REVERSAL_ID` | relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID" | foreign-key | foreign key REVERSAL_CALLOCATIONHDR | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CALLOCATIONHDR | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ALLOCATIONHDR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ALLOCATIONHDR') }}
)

select
    "C_ALLOCATIONHDR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "DATETRX",
    "DATEACCT",
    "C_CURRENCY_ID",
    "APPROVALAMT",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "DOCSTATUS",
    "DOCACTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "PROCESSEDON",
    "C_ALLOCATIONHDR_UU",
    "REVERSAL_ID",
    "C_DOCTYPE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
