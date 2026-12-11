---
title: "ADEMPIERE.A_ASSET_SPLIT"
order: 377
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.62b70e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_SPLIT

<!-- ekos:manual id="source-adempiere.a_asset_split" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_SPLIT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_AMOUNT_SPLIT` | `NUMBER` | null |  |  |  |  |  |  |
| 5 | `A_ASSET_ACCT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `A_PERCENT_ORIGINAL` | `NUMBER` | null |  |  |  |  |  |  |
| 7 | `A_QTY_CURRENT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 8 | `A_SPLIT_TYPE` | `VARCHAR2(3 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_PERIOD_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../source/tables/adempiere.c_period.md) |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROCESSED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `POSTINGTYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 16 | `DATEACCT` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 19 | `A_TRANSFER_BALANCE_IS` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 20 | `A_QTY_SPLIT` | `NUMBER` | null |  |  |  |  |  |  |
| 21 | `A_PERCENT_SPLIT` | `NUMBER` | null |  |  |  |  |  |  |
| 22 | `A_DEPRECIATION_WORKFILE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `A_ASSET_COST` | `NUMBER` | null | yes |  |  |  |  |  |
| 24 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 25 | `A_ASSET_ID_TO` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 26 | `A_ASSET_SPLIT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID_TO → A_ASSET_ID | AASSETID_AASSETSPLIT |
| → references | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_PERIOD_ID → C_PERIOD_ID | CPERIOD_AASSETSPLIT |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_SPLIT {
    NUMBER A_ASSET_SPLIT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER A_AMOUNT_SPLIT
    NUMBER A_ASSET_ACCT_ID
    NUMBER A_PERCENT_ORIGINAL
    NUMBER A_QTY_CURRENT
    VARCHAR2 A_SPLIT_TYPE
    NUMBER C_PERIOD_ID FK
    NUMBER UPDATEDBY
    DATE UPDATED
    CHAR PROCESSING
    CHAR PROCESSED
    CHAR POSTINGTYPE
    CHAR ISACTIVE
    DATE DATEACCT
    NUMBER CREATEDBY
    DATE CREATED
    CHAR A_TRANSFER_BALANCE_IS
    NUMBER A_QTY_SPLIT
    NUMBER A_PERCENT_SPLIT
    NUMBER A_DEPRECIATION_WORKFILE_ID
    NUMBER A_ASSET_COST
    NUMBER A_ASSET_ID
    NUMBER A_ASSET_ID_TO FK
    VARCHAR2 A_ASSET_SPLIT_UU
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_A_ASSET_SPLIT }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID_TO"
  ADEMPIERE_A_ASSET_SPLIT }o--|| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_SPLIT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_SPLIT](../../target/silver/tables/adempiere__a_asset_split.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_SPLIT_ID` | `ADEMPIERE__A_ASSET_SPLIT.A_ASSET_SPLIT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_SPLIT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_SPLIT.AD_ORG_ID` |  |  |
| `A_AMOUNT_SPLIT` | `ADEMPIERE__A_ASSET_SPLIT.A_AMOUNT_SPLIT` |  |  |
| `A_ASSET_ACCT_ID` | `ADEMPIERE__A_ASSET_SPLIT.A_ASSET_ACCT_ID` |  |  |
| `A_PERCENT_ORIGINAL` | `ADEMPIERE__A_ASSET_SPLIT.A_PERCENT_ORIGINAL` |  |  |
| `A_QTY_CURRENT` | `ADEMPIERE__A_ASSET_SPLIT.A_QTY_CURRENT` |  |  |
| `A_SPLIT_TYPE` | `ADEMPIERE__A_ASSET_SPLIT.A_SPLIT_TYPE` |  |  |
| `C_PERIOD_ID` | `ADEMPIERE__A_ASSET_SPLIT.C_PERIOD_ID` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_SPLIT.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_SPLIT.UPDATED` |  |  |
| `PROCESSING` | `ADEMPIERE__A_ASSET_SPLIT.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__A_ASSET_SPLIT.PROCESSED` |  |  |
| `POSTINGTYPE` | `ADEMPIERE__A_ASSET_SPLIT.POSTINGTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_SPLIT.ISACTIVE` |  |  |
| `DATEACCT` | `ADEMPIERE__A_ASSET_SPLIT.DATEACCT` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_SPLIT.CREATEDBY` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_SPLIT.CREATED` |  |  |
| `A_TRANSFER_BALANCE_IS` | `ADEMPIERE__A_ASSET_SPLIT.A_TRANSFER_BALANCE_IS` |  |  |
| `A_QTY_SPLIT` | `ADEMPIERE__A_ASSET_SPLIT.A_QTY_SPLIT` |  |  |
| `A_PERCENT_SPLIT` | `ADEMPIERE__A_ASSET_SPLIT.A_PERCENT_SPLIT` |  |  |
| `A_DEPRECIATION_WORKFILE_ID` | `ADEMPIERE__A_ASSET_SPLIT.A_DEPRECIATION_WORKFILE_ID` |  |  |
| `A_ASSET_COST` | `ADEMPIERE__A_ASSET_SPLIT.A_ASSET_COST` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_SPLIT.A_ASSET_ID` |  |  |
| `A_ASSET_ID_TO` | `ADEMPIERE__A_ASSET_SPLIT.A_ASSET_ID_TO` |  |  |
| `A_ASSET_SPLIT_UU` | `ADEMPIERE__A_ASSET_SPLIT.A_ASSET_SPLIT_UU` |  |  |
