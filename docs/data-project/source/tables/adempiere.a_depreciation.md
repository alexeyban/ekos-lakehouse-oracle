---
title: "ADEMPIERE.A_DEPRECIATION"
order: 382
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f2e620
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_DEPRECIATION

<!-- ekos:manual id="source-adempiere.a_depreciation" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_DEPRECIATION_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(510 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `DEPRECIATIONTYPE` | `VARCHAR2(10 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `SCRIPT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `TEXT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `A_DEPRECIATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_DEPRECIATION_F_ID → A_DEPRECIATION_ID | ADEPRECIATIONF_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_DEPRECIATION_ID → A_DEPRECIATION_ID | ADEPRECIATION_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_DEPRECIATION_F_ID → A_DEPRECIATION_ID | ADEPRECIATIONF_AASSETGROUPACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_DEPRECIATION_ID → A_DEPRECIATION_ID | ADEPRECIATION_AASSETGROUPACCT |

```mermaid
erDiagram
  ADEMPIERE_A_DEPRECIATION {
    NUMBER A_DEPRECIATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 DEPRECIATIONTYPE
    VARCHAR2 SCRIPT
    CHAR PROCESSED
    VARCHAR2 TEXT
    VARCHAR2 A_DEPRECIATION_UU
  }
  ADEMPIERE_A_ASSET_ACCT {
    NUMBER A_ASSET_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_DEPRECIATION_ID FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_ASSET_ACCT_ID PK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER A_DEPRECIATION_METHOD_ID FK
    NUMBER A_DEPRECIATION_CONV_ID FK
    NUMBER A_ASSET_SPREAD_ID FK
    NUMBER A_DISPOSAL_GAIN_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_CUR_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
    NUMBER A_REVAL_DEPEXP_OFFSET_ACCT FK
    NUMBER A_DEPRECIATION_METHOD_F_ID FK
    NUMBER A_DEPRECIATION_F_ID FK
    NUMBER A_DEPRECIATION_CONV_F_ID FK
  }
  ADEMPIERE_A_ASSET_GROUP_ACCT {
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_DEPRECIATION_ID FK
    NUMBER A_ASSET_GROUP_ACCT_ID PK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER A_REVAL_DEPEXP_OFFSET_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_CUR_ACCT FK
    NUMBER A_DISPOSAL_GAIN_ACCT FK
    NUMBER A_DEPRECIATION_METHOD_ID FK
    NUMBER A_DEPRECIATION_CONV_F_ID FK
    NUMBER A_DEPRECIATION_CONV_ID FK
    NUMBER A_DEPRECIATION_METHOD_F_ID FK
    NUMBER A_DEPRECIATION_F_ID FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
  }
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_A_DEPRECIATION : "A_DEPRECIATION_F_ID"
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_A_DEPRECIATION : "A_DEPRECIATION_ID"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--|| ADEMPIERE_A_DEPRECIATION : "A_DEPRECIATION_F_ID"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--|| ADEMPIERE_A_DEPRECIATION : "A_DEPRECIATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_DEPRECIATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_DEPRECIATION](../../target/silver/tables/adempiere__a_depreciation.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_DEPRECIATION_ID` | `ADEMPIERE__A_DEPRECIATION.A_DEPRECIATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_DEPRECIATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_DEPRECIATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_DEPRECIATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_DEPRECIATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_DEPRECIATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_DEPRECIATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_DEPRECIATION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__A_DEPRECIATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_DEPRECIATION.DESCRIPTION` |  |  |
| `DEPRECIATIONTYPE` | `ADEMPIERE__A_DEPRECIATION.DEPRECIATIONTYPE` |  |  |
| `SCRIPT` | `ADEMPIERE__A_DEPRECIATION.SCRIPT` |  |  |
| `PROCESSED` | `ADEMPIERE__A_DEPRECIATION.PROCESSED` |  |  |
| `TEXT` | `ADEMPIERE__A_DEPRECIATION.TEXT` |  |  |
| `A_DEPRECIATION_UU` | `ADEMPIERE__A_DEPRECIATION.A_DEPRECIATION_UU` |  |  |
