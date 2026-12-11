---
title: "ADEMPIERE.A_ASSET_RETIREMENT"
order: 373
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.25ec06
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_RETIREMENT

<!-- ekos:manual id="source-adempiere.a_asset_retirement" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_RETIREMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 10 | `ASSETVALUEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ASSETMARKETVALUEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `C_INVOICELINE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_INVOICELINE.C_INVOICELINE_ID](../../source/tables/adempiere.c_invoiceline.md) |  |  |  |
| 13 | `A_ASSET_RETIREMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_AASSETRETIREMENT |
| → references | [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md) | C_INVOICELINE_ID → C_INVOICELINE_ID | CINVOICELINE_AASSETRETIREMENT |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | A_ASSET_RETIREMENT_ID → A_ASSET_RETIREMENT_ID | AARETIREMENT_AACHANGE |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_RETIREMENT {
    NUMBER A_ASSET_RETIREMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER A_ASSET_ID FK
    NUMBER ASSETVALUEAMT
    NUMBER ASSETMARKETVALUEAMT
    NUMBER C_INVOICELINE_ID FK
    VARCHAR2 A_ASSET_RETIREMENT_UU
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
  ADEMPIERE_C_INVOICELINE {
    NUMBER C_INVOICELINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INVOICELINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER C_1099BOX_ID FK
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
  ADEMPIERE_A_ASSET_RETIREMENT }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_RETIREMENT }o--o| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_INVOICELINE : "REF_INVOICELINE_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_A_ASSET_RETIREMENT : "A_ASSET_RETIREMENT_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_RETIREMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_RETIREMENT](../../target/silver/tables/adempiere__a_asset_retirement.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_RETIREMENT_ID` | `ADEMPIERE__A_ASSET_RETIREMENT.A_ASSET_RETIREMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_RETIREMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_RETIREMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_RETIREMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_RETIREMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_RETIREMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_RETIREMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_RETIREMENT.UPDATEDBY` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_RETIREMENT.A_ASSET_ID` |  |  |
| `ASSETVALUEAMT` | `ADEMPIERE__A_ASSET_RETIREMENT.ASSETVALUEAMT` |  |  |
| `ASSETMARKETVALUEAMT` | `ADEMPIERE__A_ASSET_RETIREMENT.ASSETMARKETVALUEAMT` |  |  |
| `C_INVOICELINE_ID` | `ADEMPIERE__A_ASSET_RETIREMENT.C_INVOICELINE_ID` |  |  |
| `A_ASSET_RETIREMENT_UU` | `ADEMPIERE__A_ASSET_RETIREMENT.A_ASSET_RETIREMENT_UU` |  |  |
