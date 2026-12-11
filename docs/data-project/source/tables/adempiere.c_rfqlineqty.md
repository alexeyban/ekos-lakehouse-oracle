---
title: "ADEMPIERE.C_RFQLINEQTY"
order: 599
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8a2158
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RFQLINEQTY

<!-- ekos:manual id="source-adempiere.c_rfqlineqty" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_RFQLINEQTY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_RFQLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQLINE.C_RFQLINE_ID](../../source/tables/adempiere.c_rfqline.md) |  |  |  |
| 10 | `C_UOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 11 | `QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `MARGIN` | `NUMBER` | null |  |  |  |  |  |  |
| 13 | `ISPURCHASEQTY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `BESTRESPONSEAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 15 | `ISOFFERQTY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `OFFERAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 17 | `BENCHMARKPRICE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ISRFQQTY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `C_RFQLINEQTY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_RFQLINE](../../source/tables/adempiere.c_rfqline.md) | C_RFQLINE_ID → C_RFQLINE_ID | CRFQLINE_CRFQLINEQTY |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_CRFQLINEQTY |
| ← referenced by | [ADEMPIERE.C_RFQRESPONSELINEQTY](../../source/tables/adempiere.c_rfqresponselineqty.md) | C_RFQLINEQTY_ID → C_RFQLINEQTY_ID | CRFQLINEQTY_CRFQRESPLINEQTY |

```mermaid
erDiagram
  ADEMPIERE_C_RFQLINEQTY {
    NUMBER C_RFQLINEQTY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_RFQLINE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER QTY
    NUMBER MARGIN
    CHAR ISPURCHASEQTY
    NUMBER BESTRESPONSEAMT
    CHAR ISOFFERQTY
    NUMBER OFFERAMT
    NUMBER BENCHMARKPRICE
    CHAR ISRFQQTY
    VARCHAR2 C_RFQLINEQTY_UU
  }
  ADEMPIERE_C_RFQLINE {
    NUMBER C_RFQLINE_ID PK
    NUMBER C_RFQ_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_RFQRESPONSELINEQTY {
    NUMBER C_RFQRESPONSELINEQTY_ID PK
    NUMBER C_RFQRESPONSELINE_ID FK
    NUMBER C_RFQLINEQTY_ID FK
  }
  ADEMPIERE_C_RFQLINEQTY }o--|| ADEMPIERE_C_RFQLINE : "C_RFQLINE_ID"
  ADEMPIERE_C_RFQLINEQTY }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_RFQRESPONSELINEQTY }o--|| ADEMPIERE_C_RFQLINEQTY : "C_RFQLINEQTY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RFQLINEQTY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RFQLINEQTY](../../target/silver/tables/adempiere__c_rfqlineqty.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_RFQLINEQTY_ID` | `ADEMPIERE__C_RFQLINEQTY.C_RFQLINEQTY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_RFQLINEQTY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RFQLINEQTY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RFQLINEQTY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_RFQLINEQTY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RFQLINEQTY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_RFQLINEQTY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RFQLINEQTY.UPDATEDBY` |  |  |
| `C_RFQLINE_ID` | `ADEMPIERE__C_RFQLINEQTY.C_RFQLINE_ID` |  |  |
| `C_UOM_ID` | `ADEMPIERE__C_RFQLINEQTY.C_UOM_ID` |  |  |
| `QTY` | `ADEMPIERE__C_RFQLINEQTY.QTY` |  |  |
| `MARGIN` | `ADEMPIERE__C_RFQLINEQTY.MARGIN` |  |  |
| `ISPURCHASEQTY` | `ADEMPIERE__C_RFQLINEQTY.ISPURCHASEQTY` |  |  |
| `BESTRESPONSEAMT` | `ADEMPIERE__C_RFQLINEQTY.BESTRESPONSEAMT` |  |  |
| `ISOFFERQTY` | `ADEMPIERE__C_RFQLINEQTY.ISOFFERQTY` |  |  |
| `OFFERAMT` | `ADEMPIERE__C_RFQLINEQTY.OFFERAMT` |  |  |
| `BENCHMARKPRICE` | `ADEMPIERE__C_RFQLINEQTY.BENCHMARKPRICE` |  |  |
| `ISRFQQTY` | `ADEMPIERE__C_RFQLINEQTY.ISRFQQTY` |  |  |
| `C_RFQLINEQTY_UU` | `ADEMPIERE__C_RFQLINEQTY.C_RFQLINEQTY_UU` |  |  |
