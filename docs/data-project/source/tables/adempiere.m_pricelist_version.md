---
title: "ADEMPIERE.M_PRICELIST_VERSION"
order: 771
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.79eda0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRICELIST_VERSION

<!-- ekos:manual id="source-adempiere.m_pricelist_version" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRICELIST_VERSION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `M_PRICELIST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../source/tables/adempiere.m_pricelist.md) |  |  |  |
| 12 | `M_DISCOUNTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.M_DISCOUNTSCHEMA_ID](../../source/tables/adempiere.m_discountschema.md) |  |  |  |
| 13 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `PROCCREATE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `M_PRICELIST_VERSION_BASE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRICELIST_VERSION.M_PRICELIST_VERSION_ID](../../source/tables/adempiere.m_pricelist_version.md) |  |  |  |
| 16 | `M_PRICELIST_VERSION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_DISCOUNTSCHEMA](../../source/tables/adempiere.m_discountschema.md) | M_DISCOUNTSCHEMA_ID → M_DISCOUNTSCHEMA_ID | MDISCOUNTS_MPLVERSION |
| → references | [ADEMPIERE.M_PRICELIST_VERSION](../../source/tables/adempiere.m_pricelist_version.md) | M_PRICELIST_VERSION_BASE_ID → M_PRICELIST_VERSION_ID | MPRICELISTVERSIONBASE_MPRICELI |
| → references | [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md) | M_PRICELIST_ID → M_PRICELIST_ID | MPRICELIST_MPRICELISTVERSION |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | M_PRICELIST_VERSION_ID → M_PRICELIST_VERSION_ID | MPRICELISTVERSION_CPROJECT |
| ← referenced by | [ADEMPIERE.M_PRICELIST_VERSION](../../source/tables/adempiere.m_pricelist_version.md) | M_PRICELIST_VERSION_BASE_ID → M_PRICELIST_VERSION_ID | MPRICELISTVERSIONBASE_MPRICELI |
| ← referenced by | [ADEMPIERE.M_PRICELIST_VERSION_TRL](../../source/tables/adempiere.m_pricelist_version_trl.md) | M_PRICELIST_VERSION_ID → M_PRICELIST_VERSION_ID | MPRICELISTVERSION_MPRICELISTVE |
| ← referenced by | [ADEMPIERE.M_PRODUCTPRICE](../../source/tables/adempiere.m_productprice.md) | M_PRICELIST_VERSION_ID → M_PRICELIST_VERSION_ID | MPRICELISTVER_MPRODUCTPRICE |
| ← referenced by | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK](../../source/tables/adempiere.m_productpricevendorbreak.md) | M_PRICELIST_VERSION_ID → M_PRICELIST_VERSION_ID | MPRICELISTVERSION_MPRODUCTPRIC |

```mermaid
erDiagram
  ADEMPIERE_M_PRICELIST_VERSION {
    NUMBER M_PRICELIST_VERSION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    DATE VALIDFROM
    CHAR PROCCREATE
    NUMBER M_PRICELIST_VERSION_BASE_ID FK
    VARCHAR2 M_PRICELIST_VERSION_UU
  }
  ADEMPIERE_M_DISCOUNTSCHEMA {
    NUMBER M_DISCOUNTSCHEMA_ID PK
  }
  ADEMPIERE_M_PRICELIST {
    NUMBER M_PRICELIST_ID PK
    NUMBER BASEPRICELIST_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_M_PRICELIST_VERSION_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_PRICELIST_VERSION_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_PRODUCTPRICE {
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTPRICE_ID PK
  }
  ADEMPIERE_M_PRODUCTPRICEVENDORBREAK {
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTPRICEVENDORBREAK_ID PK
  }
  ADEMPIERE_M_PRICELIST_VERSION }o--|| ADEMPIERE_M_DISCOUNTSCHEMA : "M_DISCOUNTSCHEMA_ID"
  ADEMPIERE_M_PRICELIST_VERSION }o--o| ADEMPIERE_M_PRICELIST_VERSION : "M_PRICELIST_VERSION_BASE_ID"
  ADEMPIERE_M_PRICELIST_VERSION }o--|| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_M_PRICELIST }o--o| ADEMPIERE_M_PRICELIST : "BASEPRICELIST_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_M_PRICELIST_VERSION : "M_PRICELIST_VERSION_ID"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_M_PRICELIST_VERSION : "M_PRICELIST_VERSION_ID"
  ADEMPIERE_M_PRODUCTPRICE }o--|| ADEMPIERE_M_PRICELIST_VERSION : "M_PRICELIST_VERSION_ID"
  ADEMPIERE_M_PRODUCTPRICEVENDORBREAK }o--|| ADEMPIERE_M_PRICELIST_VERSION : "M_PRICELIST_VERSION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRICELIST_VERSION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRICELIST_VERSION](../../target/silver/tables/adempiere__m_pricelist_version.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRICELIST_VERSION_ID` | `ADEMPIERE__M_PRICELIST_VERSION.M_PRICELIST_VERSION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRICELIST_VERSION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRICELIST_VERSION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRICELIST_VERSION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRICELIST_VERSION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRICELIST_VERSION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRICELIST_VERSION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRICELIST_VERSION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_PRICELIST_VERSION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PRICELIST_VERSION.DESCRIPTION` |  |  |
| `M_PRICELIST_ID` | `ADEMPIERE__M_PRICELIST_VERSION.M_PRICELIST_ID` |  |  |
| `M_DISCOUNTSCHEMA_ID` | `ADEMPIERE__M_PRICELIST_VERSION.M_DISCOUNTSCHEMA_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__M_PRICELIST_VERSION.VALIDFROM` |  |  |
| `PROCCREATE` | `ADEMPIERE__M_PRICELIST_VERSION.PROCCREATE` |  |  |
| `M_PRICELIST_VERSION_BASE_ID` | `ADEMPIERE__M_PRICELIST_VERSION.M_PRICELIST_VERSION_BASE_ID` |  |  |
| `M_PRICELIST_VERSION_UU` | `ADEMPIERE__M_PRICELIST_VERSION.M_PRICELIST_VERSION_UU` |  |  |
