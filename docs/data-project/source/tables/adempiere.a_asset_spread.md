---
title: "ADEMPIERE.A_ASSET_SPREAD"
order: 378
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6327c8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_SPREAD

<!-- ekos:manual id="source-adempiere.a_asset_spread" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_SPREAD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_ASSET_SPREAD_TYPE` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 5 | `A_PERIOD_10` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 6 | `A_PERIOD_12` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 7 | `A_PERIOD_14` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 8 | `A_PERIOD_3` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 9 | `A_PERIOD_5` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 10 | `A_PERIOD_7` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `A_PERIOD_9` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 17 | `A_PERIOD_8` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 18 | `A_PERIOD_6` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 19 | `A_PERIOD_4` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 20 | `A_PERIOD_2` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 21 | `A_PERIOD_13` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 22 | `A_PERIOD_11` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 23 | `A_PERIOD_1` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 24 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 25 | `A_ASSET_SPREAD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_ASSET_SPREAD_ID → A_ASSET_SPREAD_ID | AASSETSPREAD_AASSETACCT |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_SPREAD {
    NUMBER A_ASSET_SPREAD_ID PK
    VARCHAR2 DESCRIPTION
    NUMBER AD_CLIENT_ID
    VARCHAR2 A_ASSET_SPREAD_TYPE
    NUMBER A_PERIOD_10
    NUMBER A_PERIOD_12
    NUMBER A_PERIOD_14
    NUMBER A_PERIOD_3
    NUMBER A_PERIOD_5
    NUMBER A_PERIOD_7
    NUMBER UPDATEDBY
    DATE UPDATED
    CHAR ISACTIVE
    NUMBER CREATEDBY
    DATE CREATED
    NUMBER A_PERIOD_9
    NUMBER A_PERIOD_8
    NUMBER A_PERIOD_6
    NUMBER A_PERIOD_4
    NUMBER A_PERIOD_2
    NUMBER A_PERIOD_13
    NUMBER A_PERIOD_11
    NUMBER A_PERIOD_1
    NUMBER AD_ORG_ID
    VARCHAR2 A_ASSET_SPREAD_UU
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
  ADEMPIERE_A_ASSET_ACCT }o--o| ADEMPIERE_A_ASSET_SPREAD : "A_ASSET_SPREAD_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_SPREAD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_SPREAD](../../target/silver/tables/adempiere__a_asset_spread.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_SPREAD_ID` | `ADEMPIERE__A_ASSET_SPREAD.A_ASSET_SPREAD_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_ASSET_SPREAD.DESCRIPTION` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_SPREAD.AD_CLIENT_ID` |  |  |
| `A_ASSET_SPREAD_TYPE` | `ADEMPIERE__A_ASSET_SPREAD.A_ASSET_SPREAD_TYPE` |  |  |
| `A_PERIOD_10` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_10` |  |  |
| `A_PERIOD_12` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_12` |  |  |
| `A_PERIOD_14` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_14` |  |  |
| `A_PERIOD_3` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_3` |  |  |
| `A_PERIOD_5` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_5` |  |  |
| `A_PERIOD_7` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_7` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_SPREAD.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_SPREAD.UPDATED` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_SPREAD.ISACTIVE` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_SPREAD.CREATEDBY` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_SPREAD.CREATED` |  |  |
| `A_PERIOD_9` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_9` |  |  |
| `A_PERIOD_8` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_8` |  |  |
| `A_PERIOD_6` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_6` |  |  |
| `A_PERIOD_4` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_4` |  |  |
| `A_PERIOD_2` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_2` |  |  |
| `A_PERIOD_13` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_13` |  |  |
| `A_PERIOD_11` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_11` |  |  |
| `A_PERIOD_1` | `ADEMPIERE__A_ASSET_SPREAD.A_PERIOD_1` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_SPREAD.AD_ORG_ID` |  |  |
| `A_ASSET_SPREAD_UU` | `ADEMPIERE__A_ASSET_SPREAD.A_ASSET_SPREAD_UU` |  |  |
