---
title: "ADEMPIERE.C_POSKEYLAYOUT"
order: 576
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.81e842
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_POSKEYLAYOUT

<!-- ekos:manual id="source-adempiere.c_poskeylayout" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_POSKEYLAYOUT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `C_POSKEYLAYOUT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `COLUMNS` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `POSKEYLAYOUTTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `AD_PRINTCOLOR_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 16 | `AD_PRINTFONT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PRINTFONT.AD_PRINTFONT_ID](../../source/tables/adempiere.ad_printfont.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR_CPOSKEYLAYOUT |
| → references | [ADEMPIERE.AD_PRINTFONT](../../source/tables/adempiere.ad_printfont.md) | AD_PRINTFONT_ID → AD_PRINTFONT_ID | ADPRINTFONT_CPOSKEYLAYOUT |
| ← referenced by | [ADEMPIERE.C_POS](../../source/tables/adempiere.c_pos.md) | C_POSKEYLAYOUT_ID → C_POSKEYLAYOUT_ID | CPOSKEYLAYOUT_CPOS |
| ← referenced by | [ADEMPIERE.C_POS](../../source/tables/adempiere.c_pos.md) | OSK_KEYLAYOUT_ID → C_POSKEYLAYOUT_ID | OSKKEYLAYOUT_CPOS |
| ← referenced by | [ADEMPIERE.C_POS](../../source/tables/adempiere.c_pos.md) | OSNP_KEYLAYOUT_ID → C_POSKEYLAYOUT_ID | OSNPKEYLAYOUT_CPOS |
| ← referenced by | [ADEMPIERE.C_POSKEY](../../source/tables/adempiere.c_poskey.md) | C_POSKEYLAYOUT_ID → C_POSKEYLAYOUT_ID | CPOSKEYLAYOUT_C_POSKEY |
| ← referenced by | [ADEMPIERE.C_POSKEY](../../source/tables/adempiere.c_poskey.md) | SUBKEYLAYOUT_ID → C_POSKEYLAYOUT_ID | SUBKEYLAYOUT_CPOSKEY |

```mermaid
erDiagram
  ADEMPIERE_C_POSKEYLAYOUT {
    NUMBER C_POSKEYLAYOUT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 C_POSKEYLAYOUT_UU
    NUMBER COLUMNS
    CHAR POSKEYLAYOUTTYPE
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
  }
  ADEMPIERE_AD_PRINTCOLOR {
    NUMBER AD_PRINTCOLOR_ID PK
  }
  ADEMPIERE_AD_PRINTFONT {
    NUMBER AD_PRINTFONT_ID PK
  }
  ADEMPIERE_C_POS {
    NUMBER C_POS_ID PK
    NUMBER SALESREP_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_POSKEYLAYOUT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER OSK_KEYLAYOUT_ID FK
    NUMBER OSNP_KEYLAYOUT_ID FK
  }
  ADEMPIERE_C_POSKEY {
    NUMBER C_POSKEY_ID PK
    NUMBER C_POSKEYLAYOUT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER SUBKEYLAYOUT_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_PRINTFONT_ID FK
  }
  ADEMPIERE_C_POSKEYLAYOUT }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR_ID"
  ADEMPIERE_C_POSKEYLAYOUT }o--o| ADEMPIERE_AD_PRINTFONT : "AD_PRINTFONT_ID"
  ADEMPIERE_C_POS }o--o| ADEMPIERE_C_POSKEYLAYOUT : "C_POSKEYLAYOUT_ID"
  ADEMPIERE_C_POS }o--o| ADEMPIERE_C_POSKEYLAYOUT : "OSK_KEYLAYOUT_ID"
  ADEMPIERE_C_POS }o--o| ADEMPIERE_C_POSKEYLAYOUT : "OSNP_KEYLAYOUT_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_AD_PRINTFONT : "AD_PRINTFONT_ID"
  ADEMPIERE_C_POSKEY }o--|| ADEMPIERE_C_POSKEYLAYOUT : "C_POSKEYLAYOUT_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_C_POSKEYLAYOUT : "SUBKEYLAYOUT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_POSKEYLAYOUT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_POSKEYLAYOUT](../../target/silver/tables/adempiere__c_poskeylayout.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_POSKEYLAYOUT_ID` | `ADEMPIERE__C_POSKEYLAYOUT.C_POSKEYLAYOUT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_POSKEYLAYOUT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_POSKEYLAYOUT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_POSKEYLAYOUT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_POSKEYLAYOUT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_POSKEYLAYOUT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_POSKEYLAYOUT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_POSKEYLAYOUT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_POSKEYLAYOUT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_POSKEYLAYOUT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_POSKEYLAYOUT.HELP` |  |  |
| `C_POSKEYLAYOUT_UU` | `ADEMPIERE__C_POSKEYLAYOUT.C_POSKEYLAYOUT_UU` |  |  |
| `COLUMNS` | `ADEMPIERE__C_POSKEYLAYOUT.COLUMNS` |  |  |
| `POSKEYLAYOUTTYPE` | `ADEMPIERE__C_POSKEYLAYOUT.POSKEYLAYOUTTYPE` |  |  |
| `AD_PRINTCOLOR_ID` | `ADEMPIERE__C_POSKEYLAYOUT.AD_PRINTCOLOR_ID` |  |  |
| `AD_PRINTFONT_ID` | `ADEMPIERE__C_POSKEYLAYOUT.AD_PRINTFONT_ID` |  |  |
