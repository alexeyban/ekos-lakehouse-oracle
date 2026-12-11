---
title: "ADEMPIERE.C_POSKEY"
order: 575
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.36b14e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_POSKEY

<!-- ekos:manual id="source-adempiere.c_poskey" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_POSKEY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_POSKEYLAYOUT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_POSKEYLAYOUT.C_POSKEYLAYOUT_ID](../../source/tables/adempiere.c_poskeylayout.md) |  |  |  |
| 12 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 14 | `QTY` | `NUMBER` | null | yes |  |  |  |  |  |
| 15 | `AD_PRINTCOLOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 16 | `C_POSKEY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `SUBKEYLAYOUT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_POSKEYLAYOUT.C_POSKEYLAYOUT_ID](../../source/tables/adempiere.c_poskeylayout.md) |  |  |  |
| 18 | `TEXT` | `VARCHAR2(22 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `SPANX` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 20 | `SPANY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 21 | `AD_IMAGE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_IMAGE.AD_IMAGE_ID](../../source/tables/adempiere.ad_image.md) |  |  |  |
| 22 | `AD_PRINTFONT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PRINTFONT.AD_PRINTFONT_ID](../../source/tables/adempiere.ad_printfont.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | AD_IMAGE_ID → AD_IMAGE_ID | ADIMAGE_CPOSKEY |
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR_CPOSKEY |
| → references | [ADEMPIERE.AD_PRINTFONT](../../source/tables/adempiere.ad_printfont.md) | AD_PRINTFONT_ID → AD_PRINTFONT_ID | ADPRINTFONT_CPOSKEY |
| → references | [ADEMPIERE.C_POSKEYLAYOUT](../../source/tables/adempiere.c_poskeylayout.md) | C_POSKEYLAYOUT_ID → C_POSKEYLAYOUT_ID | CPOSKEYLAYOUT_C_POSKEY |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPOSKEY |
| → references | [ADEMPIERE.C_POSKEYLAYOUT](../../source/tables/adempiere.c_poskeylayout.md) | SUBKEYLAYOUT_ID → C_POSKEYLAYOUT_ID | SUBKEYLAYOUT_CPOSKEY |

```mermaid
erDiagram
  ADEMPIERE_C_POSKEY {
    NUMBER C_POSKEY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_POSKEYLAYOUT_ID FK
    NUMBER SEQNO
    NUMBER M_PRODUCT_ID FK
    NUMBER QTY
    NUMBER AD_PRINTCOLOR_ID FK
    VARCHAR2 C_POSKEY_UU
    NUMBER SUBKEYLAYOUT_ID FK
    VARCHAR2 TEXT
    NUMBER SPANX
    NUMBER SPANY
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_PRINTFONT_ID FK
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_PRINTCOLOR {
    NUMBER AD_PRINTCOLOR_ID PK
  }
  ADEMPIERE_AD_PRINTFONT {
    NUMBER AD_PRINTFONT_ID PK
  }
  ADEMPIERE_C_POSKEYLAYOUT {
    NUMBER C_POSKEYLAYOUT_ID PK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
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
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_AD_PRINTFONT : "AD_PRINTFONT_ID"
  ADEMPIERE_C_POSKEY }o--|| ADEMPIERE_C_POSKEYLAYOUT : "C_POSKEYLAYOUT_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_C_POSKEYLAYOUT : "SUBKEYLAYOUT_ID"
  ADEMPIERE_C_POSKEYLAYOUT }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR_ID"
  ADEMPIERE_C_POSKEYLAYOUT }o--o| ADEMPIERE_AD_PRINTFONT : "AD_PRINTFONT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_POSKEY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_POSKEY](../../target/silver/tables/adempiere__c_poskey.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_POSKEY_ID` | `ADEMPIERE__C_POSKEY.C_POSKEY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_POSKEY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_POSKEY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_POSKEY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_POSKEY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_POSKEY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_POSKEY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_POSKEY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_POSKEY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_POSKEY.DESCRIPTION` |  |  |
| `C_POSKEYLAYOUT_ID` | `ADEMPIERE__C_POSKEY.C_POSKEYLAYOUT_ID` |  |  |
| `SEQNO` | `ADEMPIERE__C_POSKEY.SEQNO` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_POSKEY.M_PRODUCT_ID` |  |  |
| `QTY` | `ADEMPIERE__C_POSKEY.QTY` |  |  |
| `AD_PRINTCOLOR_ID` | `ADEMPIERE__C_POSKEY.AD_PRINTCOLOR_ID` |  |  |
| `C_POSKEY_UU` | `ADEMPIERE__C_POSKEY.C_POSKEY_UU` |  |  |
| `SUBKEYLAYOUT_ID` | `ADEMPIERE__C_POSKEY.SUBKEYLAYOUT_ID` |  |  |
| `TEXT` | `ADEMPIERE__C_POSKEY.TEXT` |  |  |
| `SPANX` | `ADEMPIERE__C_POSKEY.SPANX` |  |  |
| `SPANY` | `ADEMPIERE__C_POSKEY.SPANY` |  |  |
| `AD_IMAGE_ID` | `ADEMPIERE__C_POSKEY.AD_IMAGE_ID` |  |  |
| `AD_PRINTFONT_ID` | `ADEMPIERE__C_POSKEY.AD_PRINTFONT_ID` |  |  |
