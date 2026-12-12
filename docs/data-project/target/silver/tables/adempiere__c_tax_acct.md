---
title: "ADEMPIERE__C_TAX_ACCT"
order: 730
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.56c17c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_TAX_ACCT

The silver table `silver_ADEMPIERE.C_TAX_ACCT` holds the source table `ADEMPIERE.C_TAX_ACCT` cleaned and typed for use: 15 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_TAX_ACCT](../../../source/data-model/c/c_tax_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_TAX_ACCT` |
| Relation | `silver_ADEMPIERE.C_TAX_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_TAX_ACCT.sql` |
| Materialized | table |
| Key | C_TAX_ID, C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_TAX_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_TAX_ACCT.C_TAX_ID](../../../source/data-model/c/c_tax_acct.md) | `bronze."c_tax_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_TAX_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_tax_acct.md) | `bronze."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_TAX_ACCT.AD_CLIENT_ID](../../../source/data-model/c/c_tax_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_TAX_ACCT.AD_ORG_ID](../../../source/data-model/c/c_tax_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_TAX_ACCT.ISACTIVE](../../../source/data-model/c/c_tax_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_TAX_ACCT.CREATED](../../../source/data-model/c/c_tax_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_TAX_ACCT.CREATEDBY](../../../source/data-model/c/c_tax_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_TAX_ACCT.UPDATED](../../../source/data-model/c/c_tax_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_TAX_ACCT.UPDATEDBY](../../../source/data-model/c/c_tax_acct.md) | `bronze."updatedby"` |
| `T_DUE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_TAX_ACCT.T_DUE_ACCT](../../../source/data-model/c/c_tax_acct.md) | `bronze."t_due_acct"` |
| `T_LIABILITY_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_TAX_ACCT.T_LIABILITY_ACCT](../../../source/data-model/c/c_tax_acct.md) | `bronze."t_liability_acct"` |
| `T_CREDIT_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_TAX_ACCT.T_CREDIT_ACCT](../../../source/data-model/c/c_tax_acct.md) | `bronze."t_credit_acct"` |
| `T_RECEIVABLES_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_TAX_ACCT.T_RECEIVABLES_ACCT](../../../source/data-model/c/c_tax_acct.md) | `bronze."t_receivables_acct"` |
| `T_EXPENSE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_TAX_ACCT.T_EXPENSE_ACCT](../../../source/data-model/c/c_tax_acct.md) | `bronze."t_expense_acct"` |
| `C_TAX_ACCT_UU` | `varchar` |  | [ADEMPIERE.C_TAX_ACCT.C_TAX_ACCT_UU](../../../source/data-model/c/c_tax_acct.md) | `bronze."c_tax_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (C_TAX_ID, C_ACCTSCHEMA_ID) | primary-key | the source's primary key |
| `C_TAX_ID` | not_null | not-null | the source column is NOT NULL |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_CTAXACCT |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CTAXACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `T_DUE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `T_DUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TDUE_CTAX |
| `T_LIABILITY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TLIABILITY_CTAX |
| `T_CREDIT_ACCT` | not_null | not-null | the source column is NOT NULL |
| `T_CREDIT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TCREDIT_CTAX |
| `T_RECEIVABLES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TREC_CTAX |
| `T_EXPENSE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `T_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TEXPENSE_CTAX |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_TAX_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_TAX_ACCT') }}
)

select
    "C_TAX_ID",
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "T_DUE_ACCT",
    "T_LIABILITY_ACCT",
    "T_CREDIT_ACCT",
    "T_RECEIVABLES_ACCT",
    "T_EXPENSE_ACCT",
    "C_TAX_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
