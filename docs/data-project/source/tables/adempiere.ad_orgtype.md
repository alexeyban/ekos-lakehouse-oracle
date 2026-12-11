---
title: "ADEMPIERE.AD_ORGTYPE"
order: 185
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.455e37
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ORGTYPE

<!-- ekos:manual id="source-adempiere.ad_orgtype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ORGTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_PRINTCOLOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 12 | `AD_ORGTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR_ADORGTYPE |
| ← referenced by | [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md) | AD_ORGTYPE_ID → AD_ORGTYPE_ID | ADORGTYPE_ADORGINFO |
| ← referenced by | [ADEMPIERE.C_TAXDEFINITION](../../source/tables/adempiere.c_taxdefinition.md) | AD_ORGTYPE_ID → AD_ORGTYPE_ID | ADORGTYPE_CTAXDEFINITION |

```mermaid
erDiagram
  ADEMPIERE_AD_ORGTYPE {
    NUMBER AD_ORGTYPE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_PRINTCOLOR_ID FK
    VARCHAR2 AD_ORGTYPE_UU
  }
  ADEMPIERE_AD_PRINTCOLOR {
    NUMBER AD_PRINTCOLOR_ID PK
  }
  ADEMPIERE_AD_ORGINFO {
    NUMBER AD_ORG_ID PK,FK
    NUMBER C_LOCATION_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER PARENT_ORG_ID FK
    NUMBER AD_ORGTYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER TRANSFERBANK_ID FK
    NUMBER TRANSFERCASHBOOK_ID FK
    NUMBER DROPSHIP_WAREHOUSE_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER LOGO_ID FK
  }
  ADEMPIERE_C_TAXDEFINITION {
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_TAXBASE_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_TAXDEFINITION_ID PK
    NUMBER C_TAXGROUP_ID FK
    NUMBER C_TAXTYPE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTYPE_ID FK
  }
  ADEMPIERE_AD_ORGTYPE }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_ORGTYPE : "AD_ORGTYPE_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_AD_ORGTYPE : "AD_ORGTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ORGTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ORGTYPE](../../target/silver/tables/adempiere__ad_orgtype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ORGTYPE_ID` | `ADEMPIERE__AD_ORGTYPE.AD_ORGTYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ORGTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ORGTYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ORGTYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ORGTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ORGTYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ORGTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ORGTYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ORGTYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ORGTYPE.DESCRIPTION` |  |  |
| `AD_PRINTCOLOR_ID` | `ADEMPIERE__AD_ORGTYPE.AD_PRINTCOLOR_ID` |  |  |
| `AD_ORGTYPE_UU` | `ADEMPIERE__AD_ORGTYPE.AD_ORGTYPE_UU` |  |  |
