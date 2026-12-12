---
title: "ADEMPIERE__C_BP_VENDOR_ACCT"
order: 580
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.a4a859
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_BP_VENDOR_ACCT

The silver table `silver_ADEMPIERE.C_BP_VENDOR_ACCT` holds the source table `ADEMPIERE.C_BP_VENDOR_ACCT` cleaned and typed for use: 13 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BP_VENDOR_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BP_VENDOR_ACCT` |
| Relation | `silver_ADEMPIERE.C_BP_VENDOR_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BP_VENDOR_ACCT.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ID, C_BPARTNER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_BP_VENDOR_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."c_acctschema_id"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BP_VENDOR_ACCT.C_BPARTNER_ID](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."c_bpartner_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_BP_VENDOR_ACCT.AD_CLIENT_ID](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_BP_VENDOR_ACCT.AD_ORG_ID](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_BP_VENDOR_ACCT.ISACTIVE](../../../source/data-model/c/c_bp_vendor_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BP_VENDOR_ACCT.CREATED](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BP_VENDOR_ACCT.CREATEDBY](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BP_VENDOR_ACCT.UPDATED](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BP_VENDOR_ACCT.UPDATEDBY](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."updatedby"` |
| `V_LIABILITY_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_VENDOR_ACCT.V_LIABILITY_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."v_liability_acct"` |
| `V_LIABILITY_SERVICES_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_VENDOR_ACCT.V_LIABILITY_SERVICES_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."v_liability_services_acct"` |
| `V_PREPAYMENT_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_VENDOR_ACCT.V_PREPAYMENT_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."v_prepayment_acct"` |
| `C_BP_VENDOR_ACCT_UU` | `varchar` |  | [ADEMPIERE.C_BP_VENDOR_ACCT.C_BP_VENDOR_ACCT_UU](../../../source/data-model/c/c_bp_vendor_acct.md) | `bronze."c_bp_vendor_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (C_ACCTSCHEMA_ID, C_BPARTNER_ID) | primary-key | the source's primary key |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CBPVENDORACCT |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key C_BUSPARTNER_C_BP_VENDOR_ACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `V_LIABILITY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VLIABILITY_CBPVENDOR |
| `V_LIABILITY_SERVICES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VLIABILITYSERVICES_CBPVENDO |
| `V_PREPAYMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VPREPAYMENT_CBPVENDOR |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BP_VENDOR_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BP_VENDOR_ACCT') }}
)

select
    "C_ACCTSCHEMA_ID",
    "C_BPARTNER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "V_LIABILITY_ACCT",
    "V_LIABILITY_SERVICES_ACCT",
    "V_PREPAYMENT_ACCT",
    "C_BP_VENDOR_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
