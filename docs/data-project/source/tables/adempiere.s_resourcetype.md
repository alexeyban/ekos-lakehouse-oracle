---
title: "ADEMPIERE.S_RESOURCETYPE"
order: 914
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.825ca8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.S_RESOURCETYPE

<!-- ekos:manual id="source-adempiere.s_resourcetype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `S_RESOURCETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISSINGLEASSIGNMENT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_UOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 14 | `ALLOWUOMFRACTIONS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `TIMESLOTSTART` | `DATE` | null |  |  |  |  |  |  |
| 16 | `TIMESLOTEND` | `DATE` | null |  |  |  |  |  |  |
| 17 | `ISTIMESLOT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ISDATESLOT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `ONSUNDAY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ONMONDAY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `ONTUESDAY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `ONWEDNESDAY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `ONTHURSDAY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 24 | `ONFRIDAY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 25 | `ONSATURDAY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 26 | `M_PRODUCT_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../source/tables/adempiere.m_product_category.md) |  |  |  |
| 27 | `C_TAXCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_TAXCATEGORY.C_TAXCATEGORY_ID](../../source/tables/adempiere.c_taxcategory.md) |  |  |  |
| 28 | `CHARGEABLEQTY` | `NUMBER` | null | yes |  |  |  |  |  |
| 29 | `S_RESOURCETYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_TAXCATEGORY](../../source/tables/adempiere.c_taxcategory.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_SRESOURCETYPE |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_SRESOURCETYPE |
| → references | [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md) | M_PRODUCT_CATEGORY_ID → M_PRODUCT_CATEGORY_ID | MPRODCATEGORY_SRESOURCETYPE |
| ← referenced by | [ADEMPIERE.S_RESOURCE](../../source/tables/adempiere.s_resource.md) | S_RESOURCETYPE_ID → S_RESOURCETYPE_ID | SRESOURCETYPE_SRESOURCE |

```mermaid
erDiagram
  ADEMPIERE_S_RESOURCETYPE {
    NUMBER S_RESOURCETYPE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISSINGLEASSIGNMENT
    NUMBER C_UOM_ID FK
    CHAR ALLOWUOMFRACTIONS
    DATE TIMESLOTSTART
    DATE TIMESLOTEND
    CHAR ISTIMESLOT
    CHAR ISDATESLOT
    CHAR ONSUNDAY
    CHAR ONMONDAY
    CHAR ONTUESDAY
    CHAR ONWEDNESDAY
    CHAR ONTHURSDAY
    CHAR ONFRIDAY
    CHAR ONSATURDAY
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER CHARGEABLEQTY
    VARCHAR2 S_RESOURCETYPE_UU
  }
  ADEMPIERE_C_TAXCATEGORY {
    NUMBER C_TAXCATEGORY_ID PK
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_PRODUCT_CATEGORY {
    NUMBER M_PRODUCT_CATEGORY_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRODUCT_CATEGORY_PARENT_ID FK
  }
  ADEMPIERE_S_RESOURCE {
    NUMBER S_RESOURCE_ID PK
    NUMBER S_RESOURCETYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_S_RESOURCETYPE }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_S_RESOURCETYPE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_S_RESOURCETYPE }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_PARENT_ID"
  ADEMPIERE_S_RESOURCE }o--|| ADEMPIERE_S_RESOURCETYPE : "S_RESOURCETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.S_RESOURCETYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__S_RESOURCETYPE](../../target/silver/tables/adempiere__s_resourcetype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `S_RESOURCETYPE_ID` | `ADEMPIERE__S_RESOURCETYPE.S_RESOURCETYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__S_RESOURCETYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__S_RESOURCETYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__S_RESOURCETYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__S_RESOURCETYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__S_RESOURCETYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__S_RESOURCETYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__S_RESOURCETYPE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__S_RESOURCETYPE.VALUE` |  |  |
| `NAME` | `ADEMPIERE__S_RESOURCETYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__S_RESOURCETYPE.DESCRIPTION` |  |  |
| `ISSINGLEASSIGNMENT` | `ADEMPIERE__S_RESOURCETYPE.ISSINGLEASSIGNMENT` |  |  |
| `C_UOM_ID` | `ADEMPIERE__S_RESOURCETYPE.C_UOM_ID` |  |  |
| `ALLOWUOMFRACTIONS` | `ADEMPIERE__S_RESOURCETYPE.ALLOWUOMFRACTIONS` |  |  |
| `TIMESLOTSTART` | `ADEMPIERE__S_RESOURCETYPE.TIMESLOTSTART` |  |  |
| `TIMESLOTEND` | `ADEMPIERE__S_RESOURCETYPE.TIMESLOTEND` |  |  |
| `ISTIMESLOT` | `ADEMPIERE__S_RESOURCETYPE.ISTIMESLOT` |  |  |
| `ISDATESLOT` | `ADEMPIERE__S_RESOURCETYPE.ISDATESLOT` |  |  |
| `ONSUNDAY` | `ADEMPIERE__S_RESOURCETYPE.ONSUNDAY` |  |  |
| `ONMONDAY` | `ADEMPIERE__S_RESOURCETYPE.ONMONDAY` |  |  |
| `ONTUESDAY` | `ADEMPIERE__S_RESOURCETYPE.ONTUESDAY` |  |  |
| `ONWEDNESDAY` | `ADEMPIERE__S_RESOURCETYPE.ONWEDNESDAY` |  |  |
| `ONTHURSDAY` | `ADEMPIERE__S_RESOURCETYPE.ONTHURSDAY` |  |  |
| `ONFRIDAY` | `ADEMPIERE__S_RESOURCETYPE.ONFRIDAY` |  |  |
| `ONSATURDAY` | `ADEMPIERE__S_RESOURCETYPE.ONSATURDAY` |  |  |
| `M_PRODUCT_CATEGORY_ID` | `ADEMPIERE__S_RESOURCETYPE.M_PRODUCT_CATEGORY_ID` |  |  |
| `C_TAXCATEGORY_ID` | `ADEMPIERE__S_RESOURCETYPE.C_TAXCATEGORY_ID` |  |  |
| `CHARGEABLEQTY` | `ADEMPIERE__S_RESOURCETYPE.CHARGEABLEQTY` |  |  |
| `S_RESOURCETYPE_UU` | `ADEMPIERE__S_RESOURCETYPE.S_RESOURCETYPE_UU` |  |  |
