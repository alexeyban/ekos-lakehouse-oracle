---
title: "ADEMPIERE.AD_PRINTFORM"
order: 204
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a494ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTFORM

<!-- ekos:manual id="source-adempiere.ad_printform" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTFORM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `INVOICE_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 12 | `ORDER_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 13 | `REMITTANCE_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 14 | `SHIPMENT_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 15 | `INVOICE_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  | email |  |
| 16 | `ORDER_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 17 | `REMITTANCE_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  | email |  |
| 18 | `SHIPMENT_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 19 | `PROJECT_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 20 | `PROJECT_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 21 | `MANUF_ORDER_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 22 | `MANUF_ORDER_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 23 | `DISTRIB_ORDER_MAILTEXT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 24 | `DISTRIB_ORDER_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 25 | `AD_PRINTFORM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADPRINTFORM |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | INVOICE_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_FORMINVOICE |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | ORDER_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_FORMORDER |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | PROJECT_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_FORMPROJECT |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | REMITTANCE_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_FORMREMITTANCE |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | SHIPMENT_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_FORMSHIPMENT |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | DISTRIB_ORDER_MAILTEXT_ID → R_MAILTEXT_ID | DISTRIBORDERMAILTEXT_ADPRINTFO |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | DISTRIB_ORDER_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | DISTRIBORDERPRINTFORMAT_ADPRIN |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | MANUF_ORDER_MAILTEXT_ID → R_MAILTEXT_ID | MANUFORDERMAILTEXT_ADPRINTFORM |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | MANUF_ORDER_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | MANUFORDERPRINTFORMAT_ADPRINTF |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | INVOICE_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_INVOICEADPRINTFORM |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | ORDER_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_ORDERADPRINTFORM |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | PROJECT_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_PROJECTADPRINTFORM |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | REMITTANCE_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_REMITADPRINTFORM |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | SHIPMENT_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_SHIPADPRINTFORM |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTFORM {
    NUMBER AD_PRINTFORM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER ORDER_PRINTFORMAT_ID FK
    NUMBER REMITTANCE_PRINTFORMAT_ID FK
    NUMBER SHIPMENT_PRINTFORMAT_ID FK
    NUMBER INVOICE_MAILTEXT_ID FK
    NUMBER ORDER_MAILTEXT_ID FK
    NUMBER REMITTANCE_MAILTEXT_ID FK
    NUMBER SHIPMENT_MAILTEXT_ID FK
    NUMBER PROJECT_MAILTEXT_ID FK
    NUMBER PROJECT_PRINTFORMAT_ID FK
    NUMBER MANUF_ORDER_MAILTEXT_ID FK
    NUMBER MANUF_ORDER_PRINTFORMAT_ID FK
    NUMBER DISTRIB_ORDER_MAILTEXT_ID FK
    NUMBER DISTRIB_ORDER_PRINTFORMAT_ID FK
    VARCHAR2 AD_PRINTFORM_UU
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_PRINTFORMAT {
    NUMBER AD_PRINTFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PRINTPAPER_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTTABLEFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PRINTHEADERFOOTER_ID FK
  }
  ADEMPIERE_R_MAILTEXT {
    NUMBER R_MAILTEXT_ID PK
  }
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_PRINTFORMAT : "INVOICE_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_PRINTFORMAT : "ORDER_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_PRINTFORMAT : "PROJECT_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_PRINTFORMAT : "REMITTANCE_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_PRINTFORMAT : "SHIPMENT_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_R_MAILTEXT : "DISTRIB_ORDER_MAILTEXT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_PRINTFORMAT : "DISTRIB_ORDER_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_R_MAILTEXT : "MANUF_ORDER_MAILTEXT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_AD_PRINTFORMAT : "MANUF_ORDER_PRINTFORMAT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_R_MAILTEXT : "INVOICE_MAILTEXT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_R_MAILTEXT : "ORDER_MAILTEXT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_R_MAILTEXT : "PROJECT_MAILTEXT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_R_MAILTEXT : "REMITTANCE_MAILTEXT_ID"
  ADEMPIERE_AD_PRINTFORM }o--o| ADEMPIERE_R_MAILTEXT : "SHIPMENT_MAILTEXT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTFORM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTFORM](../../target/silver/tables/adempiere__ad_printform.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTFORM_ID` | `ADEMPIERE__AD_PRINTFORM.AD_PRINTFORM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTFORM.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTFORM.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTFORM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTFORM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTFORM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTFORM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTFORM.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTFORM.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PRINTFORM.DESCRIPTION` |  |  |
| `INVOICE_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORM.INVOICE_PRINTFORMAT_ID` |  |  |
| `ORDER_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORM.ORDER_PRINTFORMAT_ID` |  |  |
| `REMITTANCE_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORM.REMITTANCE_PRINTFORMAT_ID` |  |  |
| `SHIPMENT_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORM.SHIPMENT_PRINTFORMAT_ID` |  |  |
| `INVOICE_MAILTEXT_ID` | `ADEMPIERE__AD_PRINTFORM.INVOICE_MAILTEXT_ID` |  |  |
| `ORDER_MAILTEXT_ID` | `ADEMPIERE__AD_PRINTFORM.ORDER_MAILTEXT_ID` |  |  |
| `REMITTANCE_MAILTEXT_ID` | `ADEMPIERE__AD_PRINTFORM.REMITTANCE_MAILTEXT_ID` |  |  |
| `SHIPMENT_MAILTEXT_ID` | `ADEMPIERE__AD_PRINTFORM.SHIPMENT_MAILTEXT_ID` |  |  |
| `PROJECT_MAILTEXT_ID` | `ADEMPIERE__AD_PRINTFORM.PROJECT_MAILTEXT_ID` |  |  |
| `PROJECT_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORM.PROJECT_PRINTFORMAT_ID` |  |  |
| `MANUF_ORDER_MAILTEXT_ID` | `ADEMPIERE__AD_PRINTFORM.MANUF_ORDER_MAILTEXT_ID` |  |  |
| `MANUF_ORDER_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORM.MANUF_ORDER_PRINTFORMAT_ID` |  |  |
| `DISTRIB_ORDER_MAILTEXT_ID` | `ADEMPIERE__AD_PRINTFORM.DISTRIB_ORDER_MAILTEXT_ID` |  |  |
| `DISTRIB_ORDER_PRINTFORMAT_ID` | `ADEMPIERE__AD_PRINTFORM.DISTRIB_ORDER_PRINTFORMAT_ID` |  |  |
| `AD_PRINTFORM_UU` | `ADEMPIERE__AD_PRINTFORM.AD_PRINTFORM_UU` |  |  |
