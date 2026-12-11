---
title: "ADEMPIERE__TEST"
order: 1021
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.56dead
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__TEST

|  |  |
|---|---|
| Source | [ADEMPIERE.TEST](../../../source/tables/adempiere.test.md) |
| Bronze | `bronze_idem_ADEMPIERE.TEST` |
| Relation | `silver_ADEMPIERE.TEST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__TEST.sql` |
| Materialized | table |
| Key | TEST_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `TEST_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.TEST.TEST_ID](../../../source/tables/adempiere.test.md) | `bronze."test_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.TEST.AD_CLIENT_ID](../../../source/tables/adempiere.test.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.TEST.AD_ORG_ID](../../../source/tables/adempiere.test.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.TEST.ISACTIVE](../../../source/tables/adempiere.test.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.TEST.CREATED](../../../source/tables/adempiere.test.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.TEST.CREATEDBY](../../../source/tables/adempiere.test.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.TEST.UPDATED](../../../source/tables/adempiere.test.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.TEST.UPDATEDBY](../../../source/tables/adempiere.test.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.TEST.NAME](../../../source/tables/adempiere.test.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.TEST.DESCRIPTION](../../../source/tables/adempiere.test.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.TEST.HELP](../../../source/tables/adempiere.test.md) | `bronze."help"` |
| `T_INTEGER` | `bigint` |  |  | [ADEMPIERE.TEST.T_INTEGER](../../../source/tables/adempiere.test.md) | `bronze."t_integer"` |
| `T_NUMBER` | `decimal(38,10)` |  |  | [ADEMPIERE.TEST.T_NUMBER](../../../source/tables/adempiere.test.md) | `bronze."t_number"` |
| `T_DATE` | `timestamp(6)` |  |  | [ADEMPIERE.TEST.T_DATE](../../../source/tables/adempiere.test.md) | `bronze."t_date"` |
| `T_DATETIME` | `timestamp(6)` |  |  | [ADEMPIERE.TEST.T_DATETIME](../../../source/tables/adempiere.test.md) | `bronze."t_datetime"` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.TEST.C_UOM_ID](../../../source/tables/adempiere.test.md) | `bronze."c_uom_id"` |
| `T_QTY` | `decimal(38,10)` |  |  | [ADEMPIERE.TEST.T_QTY](../../../source/tables/adempiere.test.md) | `bronze."t_qty"` |
| `C_CURRENCY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.TEST.C_CURRENCY_ID](../../../source/tables/adempiere.test.md) | `bronze."c_currency_id"` |
| `T_AMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.TEST.T_AMOUNT](../../../source/tables/adempiere.test.md) | `bronze."t_amount"` |
| `C_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.TEST.C_LOCATION_ID](../../../source/tables/adempiere.test.md) | `bronze."c_location_id"` |
| `ACCOUNT_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.TEST.ACCOUNT_ACCT](../../../source/tables/adempiere.test.md) | `bronze."account_acct"` |
| `C_PAYMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.TEST.C_PAYMENT_ID](../../../source/tables/adempiere.test.md) | `bronze."c_payment_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.TEST.M_PRODUCT_ID](../../../source/tables/adempiere.test.md) | `bronze."m_product_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.TEST.C_BPARTNER_ID](../../../source/tables/adempiere.test.md) | `bronze."c_bpartner_id"` |
| `M_LOCATOR_ID` | `bigint` |  | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.TEST.M_LOCATOR_ID](../../../source/tables/adempiere.test.md) | `bronze."m_locator_id"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.TEST.PROCESSING](../../../source/tables/adempiere.test.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BINARYDATA` | `varbinary` |  |  | [ADEMPIERE.TEST.BINARYDATA](../../../source/tables/adempiere.test.md) | `bronze."binarydata"` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.TEST.PROCESSED](../../../source/tables/adempiere.test.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CHARACTERDATA` | `varchar` |  |  | [ADEMPIERE.TEST.CHARACTERDATA](../../../source/tables/adempiere.test.md) | `bronze."characterdata"` |
| `TEST_UU` | `varchar` |  |  | [ADEMPIERE.TEST.TEST_UU](../../../source/tables/adempiere.test.md) | `bronze."test_uu"` |
| `COLOR` | `varchar` |  |  | [ADEMPIERE.TEST.COLOR](../../../source/tables/adempiere.test.md) | `bronze."color"` |
| `T_TIMESTAMP` | `timestamp(6) with time zone` |  |  | [ADEMPIERE.TEST.T_TIMESTAMP](../../../source/tables/adempiere.test.md) | `bronze."t_timestamp"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.TEST.AD_TABLE_ID](../../../source/tables/adempiere.test.md) | `bronze."ad_table_id"` |
| `RECORD_ID` | `bigint` |  |  | [ADEMPIERE.TEST.RECORD_ID](../../../source/tables/adempiere.test.md) | `bronze."record_id"` |
| `RECORD_UU` | `varchar` |  |  | [ADEMPIERE.TEST.RECORD_UU](../../../source/tables/adempiere.test.md) | `bronze."record_uu"` |
| `JSONDATA` | `varchar` |  |  | [ADEMPIERE.TEST.JSONDATA](../../../source/tables/adempiere.test.md) | `bronze."jsondata"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `TEST_ID` | unique | primary-key | the source's primary key | — |
| `TEST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | code-reference | the application model references C_UOM (code-declared; no foreign key in the database) | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | code-reference | the application model references C_Currency (code-declared; no foreign key in the database) | — |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | code-reference | the application model references C_Location (code-declared; no foreign key in the database) | — |
| `ACCOUNT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_ACCOUNT_TEST | — |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | code-reference | the application model references C_Payment (code-declared; no foreign key in the database) | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | code-reference | the application model references M_Product (code-declared; no foreign key in the database) | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | code-reference | the application model references C_BPartner (code-declared; no foreign key in the database) | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | code-reference | the application model references M_Locator (code-declared; no foreign key in the database) | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_TEST | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='TEST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'TEST') }}
)

select
    "TEST_ID",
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
    "T_INTEGER",
    "T_NUMBER",
    "T_DATE",
    "T_DATETIME",
    "C_UOM_ID",
    "T_QTY",
    "C_CURRENCY_ID",
    "T_AMOUNT",
    "C_LOCATION_ID",
    "ACCOUNT_ACCT",
    "C_PAYMENT_ID",
    "M_PRODUCT_ID",
    "C_BPARTNER_ID",
    "M_LOCATOR_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "BINARYDATA",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "CHARACTERDATA",
    "TEST_UU",
    "COLOR",
    "T_TIMESTAMP",
    "AD_TABLE_ID",
    "RECORD_ID",
    "RECORD_UU",
    "JSONDATA",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
