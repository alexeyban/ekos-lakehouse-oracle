---
title: "ADEMPIERE.A_REGISTRATIONPRODUCT"
order: 396
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.56595b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_REGISTRATIONPRODUCT

<!-- ekos:manual id="source-adempiere.a_registrationproduct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_REGISTRATIONATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.A_REGISTRATIONATTRIBUTE_ID](../../source/tables/adempiere.a_registrationattribute.md) |  |  |  |
| 2 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `A_REGISTRATIONPRODUCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_REGISTRATIONATTRIBUTE](../../source/tables/adempiere.a_registrationattribute.md) | A_REGISTRATIONATTRIBUTE_ID → A_REGISTRATIONATTRIBUTE_ID | AREGATTRIBUTE_AREGPRODUCT |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_AREGPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_A_REGISTRATIONPRODUCT {
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 A_REGISTRATIONPRODUCT_UU
  }
  ADEMPIERE_A_REGISTRATIONATTRIBUTE {
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
  }
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER S_EXPENSETYPE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    NUMBER M_PARTTYPE_ID FK
  }
  ADEMPIERE_A_REGISTRATIONPRODUCT }o--|| ADEMPIERE_A_REGISTRATIONATTRIBUTE : "A_REGISTRATIONATTRIBUTE_ID"
  ADEMPIERE_A_REGISTRATIONPRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_REGISTRATIONPRODUCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_REGISTRATIONPRODUCT](../../target/silver/tables/adempiere__a_registrationproduct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_REGISTRATIONATTRIBUTE_ID` | `ADEMPIERE__A_REGISTRATIONPRODUCT.A_REGISTRATIONATTRIBUTE_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__A_REGISTRATIONPRODUCT.M_PRODUCT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_REGISTRATIONPRODUCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_REGISTRATIONPRODUCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_REGISTRATIONPRODUCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_REGISTRATIONPRODUCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_REGISTRATIONPRODUCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_REGISTRATIONPRODUCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_REGISTRATIONPRODUCT.UPDATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_REGISTRATIONPRODUCT.DESCRIPTION` |  |  |
| `A_REGISTRATIONPRODUCT_UU` | `ADEMPIERE__A_REGISTRATIONPRODUCT.A_REGISTRATIONPRODUCT_UU` |  |  |
