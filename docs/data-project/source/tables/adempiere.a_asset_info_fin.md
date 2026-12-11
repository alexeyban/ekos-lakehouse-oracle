---
title: "ADEMPIERE.A_ASSET_INFO_FIN"
order: 367
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.26ef7f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_INFO_FIN

<!-- ekos:manual id="source-adempiere.a_asset_info_fin" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_INFO_FIN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_DUE_ON` | `VARCHAR2(22 CHAR)` | null |  |  |  |  |  |  |
| 5 | `A_FINANCE_METH` | `VARCHAR2(2 CHAR)` | null |  |  |  |  |  |  |
| 6 | `A_PURCHASE_OPTION` | `CHAR(1)` | null |  |  |  |  |  |  |
| 7 | `A_PURCHASE_OPTION_CREDIT_PER` | `NUMBER` | null |  |  |  |  |  |  |
| 8 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `TEXTMSG` | `VARCHAR2(510 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `A_PURCHASE_PRICE` | `NUMBER` | null |  |  |  |  |  |  |
| 16 | `A_PURCHASE_OPTION_CREDIT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 17 | `A_MONTHLY_PAYMENT` | `NUMBER` | null |  |  |  |  |  |  |
| 18 | `A_EXPIRED_DATE` | `DATE` | null |  |  |  |  |  |  |
| 19 | `A_CONTRACT_DATE` | `DATE` | null |  |  |  |  |  |  |
| 20 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 21 | `A_ASSET_INFO_FIN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_AASSETINFOFIN |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_AASSETINFOFIN |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_INFO_FIN {
    NUMBER A_ASSET_INFO_FIN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    VARCHAR2 A_DUE_ON
    VARCHAR2 A_FINANCE_METH
    CHAR A_PURCHASE_OPTION
    NUMBER A_PURCHASE_OPTION_CREDIT_PER
    NUMBER C_BPARTNER_ID FK
    NUMBER CREATEDBY
    NUMBER UPDATEDBY
    DATE UPDATED
    VARCHAR2 TEXTMSG
    CHAR ISACTIVE
    DATE CREATED
    NUMBER A_PURCHASE_PRICE
    NUMBER A_PURCHASE_OPTION_CREDIT
    NUMBER A_MONTHLY_PAYMENT
    DATE A_EXPIRED_DATE
    DATE A_CONTRACT_DATE
    NUMBER A_ASSET_ID FK
    VARCHAR2 A_ASSET_INFO_FIN_UU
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
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_A_ASSET_INFO_FIN }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_INFO_FIN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "LEASE_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_INFO_FIN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_INFO_FIN](../../target/silver/tables/adempiere__a_asset_info_fin.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_INFO_FIN_ID` | `ADEMPIERE__A_ASSET_INFO_FIN.A_ASSET_INFO_FIN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_INFO_FIN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_INFO_FIN.AD_ORG_ID` |  |  |
| `A_DUE_ON` | `ADEMPIERE__A_ASSET_INFO_FIN.A_DUE_ON` |  |  |
| `A_FINANCE_METH` | `ADEMPIERE__A_ASSET_INFO_FIN.A_FINANCE_METH` |  |  |
| `A_PURCHASE_OPTION` | `ADEMPIERE__A_ASSET_INFO_FIN.A_PURCHASE_OPTION` |  |  |
| `A_PURCHASE_OPTION_CREDIT_PER` | `ADEMPIERE__A_ASSET_INFO_FIN.A_PURCHASE_OPTION_CREDIT_PER` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__A_ASSET_INFO_FIN.C_BPARTNER_ID` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_INFO_FIN.CREATEDBY` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_INFO_FIN.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_INFO_FIN.UPDATED` |  |  |
| `TEXTMSG` | `ADEMPIERE__A_ASSET_INFO_FIN.TEXTMSG` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_INFO_FIN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_INFO_FIN.CREATED` |  |  |
| `A_PURCHASE_PRICE` | `ADEMPIERE__A_ASSET_INFO_FIN.A_PURCHASE_PRICE` |  |  |
| `A_PURCHASE_OPTION_CREDIT` | `ADEMPIERE__A_ASSET_INFO_FIN.A_PURCHASE_OPTION_CREDIT` |  |  |
| `A_MONTHLY_PAYMENT` | `ADEMPIERE__A_ASSET_INFO_FIN.A_MONTHLY_PAYMENT` |  |  |
| `A_EXPIRED_DATE` | `ADEMPIERE__A_ASSET_INFO_FIN.A_EXPIRED_DATE` |  |  |
| `A_CONTRACT_DATE` | `ADEMPIERE__A_ASSET_INFO_FIN.A_CONTRACT_DATE` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_INFO_FIN.A_ASSET_ID` |  |  |
| `A_ASSET_INFO_FIN_UU` | `ADEMPIERE__A_ASSET_INFO_FIN.A_ASSET_INFO_FIN_UU` |  |  |
| `PROCESSED` | `ADEMPIERE__A_ASSET_INFO_FIN.PROCESSED` |  |  |
