---
title: "ADEMPIERE__C_BP_GROUP_ACCT"
order: 577
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d77519
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BP_GROUP_ACCT

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BP_GROUP_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BP_GROUP_ACCT` |
| Relation | `silver_ADEMPIERE.C_BP_GROUP_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BP_GROUP_ACCT.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ID, C_BP_GROUP_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."c_acctschema_id"` |
| `C_BP_GROUP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.C_BP_GROUP_ID](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."c_bp_group_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP_ACCT.AD_CLIENT_ID](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP_ACCT.AD_ORG_ID](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BP_GROUP_ACCT.ISACTIVE](../../../source/tables/adempiere.c_bp_group_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_GROUP_ACCT.CREATED](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP_ACCT.CREATEDBY](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_GROUP_ACCT.UPDATED](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP_ACCT.UPDATEDBY](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."updatedby"` |
| `C_RECEIVABLE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.C_RECEIVABLE_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."c_receivable_acct"` |
| `C_PREPAYMENT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.C_PREPAYMENT_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."c_prepayment_acct"` |
| `V_LIABILITY_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.V_LIABILITY_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."v_liability_acct"` |
| `V_LIABILITY_SERVICES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.V_LIABILITY_SERVICES_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."v_liability_services_acct"` |
| `V_PREPAYMENT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.V_PREPAYMENT_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."v_prepayment_acct"` |
| `PAYDISCOUNT_EXP_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.PAYDISCOUNT_EXP_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."paydiscount_exp_acct"` |
| `PAYDISCOUNT_REV_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.PAYDISCOUNT_REV_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."paydiscount_rev_acct"` |
| `WRITEOFF_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.WRITEOFF_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."writeoff_acct"` |
| `NOTINVOICEDRECEIPTS_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.NOTINVOICEDRECEIPTS_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."notinvoicedreceipts_acct"` |
| `UNEARNEDREVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.UNEARNEDREVENUE_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."unearnedrevenue_acct"` |
| `NOTINVOICEDREVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.NOTINVOICEDREVENUE_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."notinvoicedrevenue_acct"` |
| `NOTINVOICEDRECEIVABLES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.NOTINVOICEDRECEIVABLES_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."notinvoicedreceivables_acct"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_BP_GROUP_ACCT.PROCESSING](../../../source/tables/adempiere.c_bp_group_acct.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_RECEIVABLE_SERVICES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BP_GROUP_ACCT.C_RECEIVABLE_SERVICES_ACCT](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."c_receivable_services_acct"` |
| `C_BP_GROUP_ACCT_UU` | `varchar` |  |  | [ADEMPIERE.C_BP_GROUP_ACCT.C_BP_GROUP_ACCT_UU](../../../source/tables/adempiere.c_bp_group_acct.md) | `bronze."c_bp_group_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (C_ACCTSCHEMA_ID, C_BP_GROUP_ID) | primary-key | the source's primary key | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CBPGROUPACCT | — |
| `C_BP_GROUP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_CBPGROUPACCT | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_RECEIVABLE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_RECEIVABLE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CRECEIVABLE_CBPGROUP | — |
| `C_PREPAYMENT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PREPAYMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CPREPAYMENT_CBPGROUP | — |
| `V_LIABILITY_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `V_LIABILITY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VLIABILITY_CBPGROUP | — |
| `V_LIABILITY_SERVICES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VLIABILITYSERVICES_CBPGROUP | — |
| `V_PREPAYMENT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `V_PREPAYMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VPREPAYMENT_CBPGROUP | — |
| `PAYDISCOUNT_EXP_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `PAYDISCOUNT_EXP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PAYDISCOUNTEXP_CBPGROUP | — |
| `PAYDISCOUNT_REV_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `PAYDISCOUNT_REV_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PAYDISCOUNTREV_CBPGROUP | — |
| `WRITEOFF_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `WRITEOFF_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WRITEOFF_CBPGROUP | — |
| `NOTINVOICEDRECEIPTS_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `NOTINVOICEDRECEIPTS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_NOTINVOICEDRECEIPTS_CBPGROU | — |
| `UNEARNEDREVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_UNEARNEDREVENUE_CBPGROUP | — |
| `NOTINVOICEDREVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_NOTINVOICEDREVENUE_CBPGROUP | — |
| `NOTINVOICEDRECEIVABLES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_NOTINVOICEDREC_CBPGROUP | — |
| `C_RECEIVABLE_SERVICES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key CRECEIVABLESERVICES_CBPGROUPAC | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BP_GROUP_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BP_GROUP_ACCT') }}
)

select
    "C_ACCTSCHEMA_ID",
    "C_BP_GROUP_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_RECEIVABLE_ACCT",
    "C_PREPAYMENT_ACCT",
    "V_LIABILITY_ACCT",
    "V_LIABILITY_SERVICES_ACCT",
    "V_PREPAYMENT_ACCT",
    "PAYDISCOUNT_EXP_ACCT",
    "PAYDISCOUNT_REV_ACCT",
    "WRITEOFF_ACCT",
    "NOTINVOICEDRECEIPTS_ACCT",
    "UNEARNEDREVENUE_ACCT",
    "NOTINVOICEDREVENUE_ACCT",
    "NOTINVOICEDRECEIVABLES_ACCT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_RECEIVABLE_SERVICES_ACCT",
    "C_BP_GROUP_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
