---
title: "ADEMPIERE.A_ASSET_INFO_LIC"
order: 369
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6f4d33
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_INFO_LIC

<!-- ekos:manual id="source-adempiere.a_asset_info_lic" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_INFO_LIC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_LICENSE_FEE` | `NUMBER` | null |  |  |  |  |  |  |
| 5 | `A_RENEWAL_DATE` | `DATE` | null |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `TEXT` | `VARCHAR2(510 CHAR)` | null |  |  |  |  |  |  |
| 11 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `A_STATE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `A_LICENSE_NO` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 14 | `A_ISSUING_AGENCY` | `VARCHAR2(22 CHAR)` | null |  |  |  |  |  |  |
| 15 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 16 | `A_ASSET_INFO_LIC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_AASSETINFOLIC |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_INFO_LIC {
    NUMBER A_ASSET_INFO_LIC_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER A_LICENSE_FEE
    DATE A_RENEWAL_DATE
    DATE CREATED
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 TEXT
    NUMBER CREATEDBY
    VARCHAR2 A_STATE
    VARCHAR2 A_LICENSE_NO
    VARCHAR2 A_ISSUING_AGENCY
    NUMBER A_ASSET_ID FK
    VARCHAR2 A_ASSET_INFO_LIC_UU
    CHAR PROCESSED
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
  ADEMPIERE_A_ASSET_INFO_LIC }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_INFO_LIC` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_INFO_LIC](../../target/silver/tables/adempiere__a_asset_info_lic.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_INFO_LIC_ID` | `ADEMPIERE__A_ASSET_INFO_LIC.A_ASSET_INFO_LIC_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_INFO_LIC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_INFO_LIC.AD_ORG_ID` |  |  |
| `A_LICENSE_FEE` | `ADEMPIERE__A_ASSET_INFO_LIC.A_LICENSE_FEE` |  |  |
| `A_RENEWAL_DATE` | `ADEMPIERE__A_ASSET_INFO_LIC.A_RENEWAL_DATE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_INFO_LIC.CREATED` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_INFO_LIC.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_INFO_LIC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_INFO_LIC.UPDATEDBY` |  |  |
| `TEXT` | `ADEMPIERE__A_ASSET_INFO_LIC.TEXT` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_INFO_LIC.CREATEDBY` |  |  |
| `A_STATE` | `ADEMPIERE__A_ASSET_INFO_LIC.A_STATE` |  |  |
| `A_LICENSE_NO` | `ADEMPIERE__A_ASSET_INFO_LIC.A_LICENSE_NO` |  |  |
| `A_ISSUING_AGENCY` | `ADEMPIERE__A_ASSET_INFO_LIC.A_ISSUING_AGENCY` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_INFO_LIC.A_ASSET_ID` |  |  |
| `A_ASSET_INFO_LIC_UU` | `ADEMPIERE__A_ASSET_INFO_LIC.A_ASSET_INFO_LIC_UU` |  |  |
| `PROCESSED` | `ADEMPIERE__A_ASSET_INFO_LIC.PROCESSED` |  |  |
