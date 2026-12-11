---
title: "ADEMPIERE.A_ASSET_CHANGE_AMT"
order: 360
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1c7407
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_CHANGE_AMT

<!-- ekos:manual id="source-adempiere.a_asset_change_amt" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_CHANGE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_CHANGE_ID](../../source/tables/adempiere.a_asset_change.md) |  |  |  |
| 2 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ASSETVALUEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ASSETMARKETVALUEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ASSETBOOKVALUEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ASSETACCUMDEPRECIATIONAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | A_ASSET_CHANGE_ID → A_ASSET_CHANGE_ID | AASSETCHANGE_AASSETCHANGEAMT |
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_AASSETCHANGEAMT |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_CHANGE_AMT {
    NUMBER A_ASSET_CHANGE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER ASSETVALUEAMT
    NUMBER ASSETMARKETVALUEAMT
    NUMBER ASSETBOOKVALUEAMT
    NUMBER ASSETACCUMDEPRECIATIONAMT
  }
  ADEMPIERE_A_ASSET_CHANGE {
    NUMBER A_ASSET_CHANGE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER A_ASSET_RETIREMENT_ID FK
    NUMBER A_ASSET_ADDITION_ID FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_A_ASSET_CHANGE_AMT }o--|| ADEMPIERE_A_ASSET_CHANGE : "A_ASSET_CHANGE_ID"
  ADEMPIERE_A_ASSET_CHANGE_AMT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_CHANGE_AMT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (never_deleted_in_code) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_CHANGE_AMT](../../target/silver/tables/adempiere__a_asset_change_amt.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_CHANGE_ID` | `ADEMPIERE__A_ASSET_CHANGE_AMT.A_ASSET_CHANGE_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__A_ASSET_CHANGE_AMT.C_ACCTSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_CHANGE_AMT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_CHANGE_AMT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_CHANGE_AMT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_CHANGE_AMT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_CHANGE_AMT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_CHANGE_AMT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_CHANGE_AMT.UPDATEDBY` |  |  |
| `ASSETVALUEAMT` | `ADEMPIERE__A_ASSET_CHANGE_AMT.ASSETVALUEAMT` |  |  |
| `ASSETMARKETVALUEAMT` | `ADEMPIERE__A_ASSET_CHANGE_AMT.ASSETMARKETVALUEAMT` |  |  |
| `ASSETBOOKVALUEAMT` | `ADEMPIERE__A_ASSET_CHANGE_AMT.ASSETBOOKVALUEAMT` |  |  |
| `ASSETACCUMDEPRECIATIONAMT` | `ADEMPIERE__A_ASSET_CHANGE_AMT.ASSETACCUMDEPRECIATIONAMT` |  |  |
