---
title: "ADEMPIERE__C_DOCTYPE"
order: 620
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.a26450
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_DOCTYPE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DOCTYPE](../../../source/tables/adempiere.c_doctype.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DOCTYPE` |
| Relation | `silver_ADEMPIERE.C_DOCTYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DOCTYPE.sql` |
| Materialized | table |
| Key | C_DOCTYPE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_DOCTYPE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."c_doctype_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPE.AD_CLIENT_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPE.AD_ORG_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISACTIVE](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DOCTYPE.CREATED](../../../source/tables/adempiere.c_doctype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPE.CREATEDBY](../../../source/tables/adempiere.c_doctype.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DOCTYPE.UPDATED](../../../source/tables/adempiere.c_doctype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPE.UPDATEDBY](../../../source/tables/adempiere.c_doctype.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_DOCTYPE.NAME](../../../source/tables/adempiere.c_doctype.md) | `latest."name"` |
| `PRINTNAME` | `varchar` |  | not_null | [ADEMPIERE.C_DOCTYPE.PRINTNAME](../../../source/tables/adempiere.c_doctype.md) | `latest."printname"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_DOCTYPE.DESCRIPTION](../../../source/tables/adempiere.c_doctype.md) | `latest."description"` |
| `DOCBASETYPE` | `varchar` |  | not_null, accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] | [ADEMPIERE.C_DOCTYPE.DOCBASETYPE](../../../source/tables/adempiere.c_doctype.md) | `latest."docbasetype"` |
| `ISSOTRX` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISSOTRX](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSUBTYPESO` | `varchar` |  | accepted_values ['OB', 'ON', 'PR', 'RM', 'SO', 'WI', 'WP', 'WR'] | [ADEMPIERE.C_DOCTYPE.DOCSUBTYPESO](../../../source/tables/adempiere.c_doctype.md) | `latest."docsubtypeso"` |
| `HASPROFORMA` | `boolean` |  |  | [ADEMPIERE.C_DOCTYPE.HASPROFORMA](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."hasproforma" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPEPROFORMA_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_DOCTYPE.C_DOCTYPEPROFORMA_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."c_doctypeproforma_id"` |
| `C_DOCTYPESHIPMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_DOCTYPE.C_DOCTYPESHIPMENT_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."c_doctypeshipment_id"` |
| `C_DOCTYPEINVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_DOCTYPE.C_DOCTYPEINVOICE_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."c_doctypeinvoice_id"` |
| `ISDOCNOCONTROLLED` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISDOCNOCONTROLLED](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isdocnocontrolled" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCNOSEQUENCE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | [ADEMPIERE.C_DOCTYPE.DOCNOSEQUENCE_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."docnosequence_id"` |
| `GL_CATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.C_DOCTYPE.GL_CATEGORY_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."gl_category_id"` |
| `HASCHARGES` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.HASCHARGES](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."hascharges" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNOTE` | `varchar` |  |  | [ADEMPIERE.C_DOCTYPE.DOCUMENTNOTE](../../../source/tables/adempiere.c_doctype.md) | `latest."documentnote"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISDEFAULT](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTCOPIES` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPE.DOCUMENTCOPIES](../../../source/tables/adempiere.c_doctype.md) | `latest."documentcopies"` |
| `AD_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.C_DOCTYPE.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."ad_printformat_id"` |
| `ISDEFAULTCOUNTERDOC` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISDEFAULTCOUNTERDOC](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isdefaultcounterdoc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHIPCONFIRM` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISSHIPCONFIRM](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isshipconfirm" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPICKQACONFIRM` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISPICKQACONFIRM](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."ispickqaconfirm" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINTRANSIT` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISINTRANSIT](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isintransit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSPLITWHENDIFFERENCE` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISSPLITWHENDIFFERENCE](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."issplitwhendifference" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPEDIFFERENCE_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_DOCTYPE.C_DOCTYPEDIFFERENCE_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."c_doctypedifference_id"` |
| `ISCREATECOUNTER` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISCREATECOUNTER](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."iscreatecounter" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINDEXED` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISINDEXED](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isindexed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISOVERWRITESEQONCOMPLETE` | `boolean` |  |  | [ADEMPIERE.C_DOCTYPE.ISOVERWRITESEQONCOMPLETE](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isoverwriteseqoncomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DEFINITESEQUENCE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | [ADEMPIERE.C_DOCTYPE.DEFINITESEQUENCE_ID](../../../source/tables/adempiere.c_doctype.md) | `latest."definitesequence_id"` |
| `ISOVERWRITEDATEONCOMPLETE` | `boolean` |  |  | [ADEMPIERE.C_DOCTYPE.ISOVERWRITEDATEONCOMPLETE](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isoverwritedateoncomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPREPARESPLITDOCUMENT` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISPREPARESPLITDOCUMENT](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."ispreparesplitdocument" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPE_UU` | `varchar` |  |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_UU](../../../source/tables/adempiere.c_doctype.md) | `latest."c_doctype_uu"` |
| `ISCHARGEORPRODUCTMANDATORY` | `boolean` |  |  | [ADEMPIERE.C_DOCTYPE.ISCHARGEORPRODUCTMANDATORY](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."ischargeorproductmandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSUBTYPEINV` | `varchar` |  | accepted_values ['CA', 'IU', 'PI'] | [ADEMPIERE.C_DOCTYPE.DOCSUBTYPEINV](../../../source/tables/adempiere.c_doctype.md) | `latest."docsubtypeinv"` |
| `ISNOPRICELISTCHECK` | `boolean` |  |  | [ADEMPIERE.C_DOCTYPE.ISNOPRICELISTCHECK](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isnopricelistcheck" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAUTOGENERATEINOUT` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISAUTOGENERATEINOUT](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isautogenerateinout" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAUTOGENERATEINVOICE` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPE.ISAUTOGENERATEINVOICE](../../../source/tables/adempiere.c_doctype.md) | `CASE latest."isautogenerateinvoice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_DOCTYPE_ID` | unique | primary-key | the source's primary key | — |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `PRINTNAME` | not_null | not-null | the source column is NOT NULL | — |
| `DOCBASETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `DOCBASETYPE` | accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSUBTYPESO` | accepted_values ['OB', 'ON', 'PR', 'RM', 'SO', 'WI', 'WP', 'WR'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_DOCTYPEPROFORMA_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_PROFORMA | — |
| `C_DOCTYPESHIPMENT_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_SHIPMENT | — |
| `C_DOCTYPEINVOICE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_INVOICE | — |
| `ISDOCNOCONTROLLED` | not_null | not-null | the source column is NOT NULL | — |
| `DOCNOSEQUENCE_ID` | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | foreign-key | foreign key AD_SEQUENCE_DOCTYPEDOC | — |
| `GL_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_CDOCTYPE | — |
| `HASCHARGES` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTCOPIES` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_CDOCTYPE | — |
| `ISDEFAULTCOUNTERDOC` | not_null | not-null | the source column is NOT NULL | — |
| `ISSHIPCONFIRM` | not_null | not-null | the source column is NOT NULL | — |
| `ISPICKQACONFIRM` | not_null | not-null | the source column is NOT NULL | — |
| `ISINTRANSIT` | not_null | not-null | the source column is NOT NULL | — |
| `ISSPLITWHENDIFFERENCE` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPEDIFFERENCE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPEDIFFERENCE_CDOCTYPE | — |
| `ISCREATECOUNTER` | not_null | not-null | the source column is NOT NULL | — |
| `ISINDEXED` | not_null | not-null | the source column is NOT NULL | — |
| `DEFINITESEQUENCE_ID` | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | foreign-key | foreign key DEFINITESEQUENCE_CDOCTYPE | — |
| `ISPREPARESPLITDOCUMENT` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSUBTYPEINV` | accepted_values ['CA', 'IU', 'PI'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISAUTOGENERATEINOUT` | not_null | not-null | the source column is NOT NULL | — |
| `ISAUTOGENERATEINVOICE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DOCTYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DOCTYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_DOCTYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_DOCTYPE_ID",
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
    "DOCBASETYPE",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "DOCSUBTYPESO",
    case "HASPROFORMA" when 'Y' then true when 'N' then false end as "HASPROFORMA",
    "C_DOCTYPEPROFORMA_ID",
    "C_DOCTYPESHIPMENT_ID",
    "C_DOCTYPEINVOICE_ID",
    case "ISDOCNOCONTROLLED" when 'Y' then true when 'N' then false end as "ISDOCNOCONTROLLED",
    "DOCNOSEQUENCE_ID",
    "GL_CATEGORY_ID",
    case "HASCHARGES" when 'Y' then true when 'N' then false end as "HASCHARGES",
    "DOCUMENTNOTE",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "DOCUMENTCOPIES",
    "AD_PRINTFORMAT_ID",
    case "ISDEFAULTCOUNTERDOC" when 'Y' then true when 'N' then false end as "ISDEFAULTCOUNTERDOC",
    case "ISSHIPCONFIRM" when 'Y' then true when 'N' then false end as "ISSHIPCONFIRM",
    case "ISPICKQACONFIRM" when 'Y' then true when 'N' then false end as "ISPICKQACONFIRM",
    case "ISINTRANSIT" when 'Y' then true when 'N' then false end as "ISINTRANSIT",
    case "ISSPLITWHENDIFFERENCE" when 'Y' then true when 'N' then false end as "ISSPLITWHENDIFFERENCE",
    "C_DOCTYPEDIFFERENCE_ID",
    case "ISCREATECOUNTER" when 'Y' then true when 'N' then false end as "ISCREATECOUNTER",
    case "ISINDEXED" when 'Y' then true when 'N' then false end as "ISINDEXED",
    case "ISOVERWRITESEQONCOMPLETE" when 'Y' then true when 'N' then false end as "ISOVERWRITESEQONCOMPLETE",
    "DEFINITESEQUENCE_ID",
    case "ISOVERWRITEDATEONCOMPLETE" when 'Y' then true when 'N' then false end as "ISOVERWRITEDATEONCOMPLETE",
    case "ISPREPARESPLITDOCUMENT" when 'Y' then true when 'N' then false end as "ISPREPARESPLITDOCUMENT",
    "C_DOCTYPE_UU",
    case "ISCHARGEORPRODUCTMANDATORY" when 'Y' then true when 'N' then false end as "ISCHARGEORPRODUCTMANDATORY",
    "DOCSUBTYPEINV",
    case "ISNOPRICELISTCHECK" when 'Y' then true when 'N' then false end as "ISNOPRICELISTCHECK",
    case "ISAUTOGENERATEINOUT" when 'Y' then true when 'N' then false end as "ISAUTOGENERATEINOUT",
    case "ISAUTOGENERATEINVOICE" when 'Y' then true when 'N' then false end as "ISAUTOGENERATEINVOICE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
