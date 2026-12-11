---
title: "ADEMPIERE__AD_ELEMENT_TRL"
order: 236
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.cf264d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_ELEMENT_TRL

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ELEMENT_TRL](../../../source/tables/adempiere.ad_element_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL` |
| Relation | `silver_ADEMPIERE.AD_ELEMENT_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ELEMENT_TRL.sql` |
| Materialized | table |
| Key | AD_ELEMENT_ID, AD_LANGUAGE |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_ELEMENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | [ADEMPIERE.AD_ELEMENT_TRL.AD_ELEMENT_ID](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."ad_element_id"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_ELEMENT_TRL.AD_LANGUAGE](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."ad_language"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.AD_CLIENT_ID](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.AD_ORG_ID](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.ISACTIVE](../../../source/tables/adempiere.ad_element_trl.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.CREATED](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.CREATEDBY](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.UPDATED](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.UPDATEDBY](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.NAME](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."name"` |
| `PRINTNAME` | `varchar` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.PRINTNAME](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."printname"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.DESCRIPTION](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.HELP](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."help"` |
| `PO_NAME` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.PO_NAME](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."po_name"` |
| `PO_PRINTNAME` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.PO_PRINTNAME](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."po_printname"` |
| `PO_DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.PO_DESCRIPTION](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."po_description"` |
| `PO_HELP` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.PO_HELP](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."po_help"` |
| `ISTRANSLATED` | `boolean` |  | not_null | [ADEMPIERE.AD_ELEMENT_TRL.ISTRANSLATED](../../../source/tables/adempiere.ad_element_trl.md) | `CASE bronze."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ELEMENT_TRL_UU` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.AD_ELEMENT_TRL_UU](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."ad_element_trl_uu"` |
| `PLACEHOLDER` | `varchar` |  |  | [ADEMPIERE.AD_ELEMENT_TRL.PLACEHOLDER](../../../source/tables/adempiere.ad_element_trl.md) | `bronze."placeholder"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (AD_ELEMENT_ID, AD_LANGUAGE) | primary-key | the source's primary key | — |
| `AD_ELEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ELEMENT_ID` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | foreign-key | foreign key ADELEMENT_ADELEMENTTRL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key AD_LANGUAGE_AD_ELEMENT_TRL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `PRINTNAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ELEMENT_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ELEMENT_TRL') }}
)

select
    "AD_ELEMENT_ID",
    "AD_LANGUAGE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "PRINTNAME",
    "DESCRIPTION",
    "HELP",
    "PO_NAME",
    "PO_PRINTNAME",
    "PO_DESCRIPTION",
    "PO_HELP",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "AD_ELEMENT_TRL_UU",
    "PLACEHOLDER",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
