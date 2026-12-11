---
title: "ADEMPIERE.C_RFQRESPONSELINE"
order: 601
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.db74e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RFQRESPONSELINE

<!-- ekos:manual id="source-adempiere.c_rfqresponseline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_RFQRESPONSELINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_RFQLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQLINE.C_RFQLINE_ID](../../source/tables/adempiere.c_rfqline.md) |  |  |  |
| 10 | `C_RFQRESPONSE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQRESPONSE.C_RFQRESPONSE_ID](../../source/tables/adempiere.c_rfqresponse.md) |  |  |  |
| 11 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | Was entered and/or can be edited by user via Self Service |
| 12 | `ISSELECTEDWINNER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `DATEWORKSTART` | `DATE` | null |  |  |  |  |  |  |
| 16 | `DELIVERYDAYS` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 17 | `DATEWORKCOMPLETE` | `DATE` | null |  |  |  |  |  |  |
| 18 | `C_RFQRESPONSELINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_RFQLINE](../../source/tables/adempiere.c_rfqline.md) | C_RFQLINE_ID → C_RFQLINE_ID | CRFQLINE_CRFQRESPONSELINE |
| → references | [ADEMPIERE.C_RFQRESPONSE](../../source/tables/adempiere.c_rfqresponse.md) | C_RFQRESPONSE_ID → C_RFQRESPONSE_ID | CRFQRESPONSE_LINE |
| ← referenced by | [ADEMPIERE.C_RFQRESPONSELINEQTY](../../source/tables/adempiere.c_rfqresponselineqty.md) | C_RFQRESPONSELINE_ID → C_RFQRESPONSELINE_ID | CRFQRESONSELINE_QTY |

```mermaid
erDiagram
  ADEMPIERE_C_RFQRESPONSELINE {
    NUMBER C_RFQRESPONSELINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_RFQLINE_ID FK
    NUMBER C_RFQRESPONSE_ID FK
    CHAR ISSELFSERVICE "Was entered and/or can be edited by user via Self Service"
    CHAR ISSELECTEDWINNER
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    DATE DATEWORKSTART
    NUMBER DELIVERYDAYS
    DATE DATEWORKCOMPLETE
    VARCHAR2 C_RFQRESPONSELINE_UU
  }
  ADEMPIERE_C_RFQLINE {
    NUMBER C_RFQLINE_ID PK
    NUMBER C_RFQ_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
  }
  ADEMPIERE_C_RFQRESPONSE {
    NUMBER C_RFQRESPONSE_ID PK
    NUMBER C_RFQ_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_RFQRESPONSELINEQTY {
    NUMBER C_RFQRESPONSELINEQTY_ID PK
    NUMBER C_RFQRESPONSELINE_ID FK
    NUMBER C_RFQLINEQTY_ID FK
  }
  ADEMPIERE_C_RFQRESPONSELINE }o--|| ADEMPIERE_C_RFQLINE : "C_RFQLINE_ID"
  ADEMPIERE_C_RFQRESPONSELINE }o--|| ADEMPIERE_C_RFQRESPONSE : "C_RFQRESPONSE_ID"
  ADEMPIERE_C_RFQRESPONSELINEQTY }o--|| ADEMPIERE_C_RFQRESPONSELINE : "C_RFQRESPONSELINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RFQRESPONSELINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RFQRESPONSELINE](../../target/silver/tables/adempiere__c_rfqresponseline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_RFQRESPONSELINE_ID` | `ADEMPIERE__C_RFQRESPONSELINE.C_RFQRESPONSELINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_RFQRESPONSELINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RFQRESPONSELINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RFQRESPONSELINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_RFQRESPONSELINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RFQRESPONSELINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_RFQRESPONSELINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RFQRESPONSELINE.UPDATEDBY` |  |  |
| `C_RFQLINE_ID` | `ADEMPIERE__C_RFQRESPONSELINE.C_RFQLINE_ID` |  |  |
| `C_RFQRESPONSE_ID` | `ADEMPIERE__C_RFQRESPONSELINE.C_RFQRESPONSE_ID` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__C_RFQRESPONSELINE.ISSELFSERVICE` |  |  |
| `ISSELECTEDWINNER` | `ADEMPIERE__C_RFQRESPONSELINE.ISSELECTEDWINNER` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_RFQRESPONSELINE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_RFQRESPONSELINE.HELP` |  |  |
| `DATEWORKSTART` | `ADEMPIERE__C_RFQRESPONSELINE.DATEWORKSTART` |  |  |
| `DELIVERYDAYS` | `ADEMPIERE__C_RFQRESPONSELINE.DELIVERYDAYS` |  |  |
| `DATEWORKCOMPLETE` | `ADEMPIERE__C_RFQRESPONSELINE.DATEWORKCOMPLETE` |  |  |
| `C_RFQRESPONSELINE_UU` | `ADEMPIERE__C_RFQRESPONSELINE.C_RFQRESPONSELINE_UU` |  |  |
