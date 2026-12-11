---
title: "ADEMPIERE.C_RFQRESPONSELINEQTY"
order: 602
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.858a61
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RFQRESPONSELINEQTY

<!-- ekos:manual id="source-adempiere.c_rfqresponselineqty" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_RFQRESPONSELINEQTY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_RFQRESPONSELINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQRESPONSELINE.C_RFQRESPONSELINE_ID](../../source/tables/adempiere.c_rfqresponseline.md) |  |  |  |
| 10 | `C_RFQLINEQTY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQLINEQTY.C_RFQLINEQTY_ID](../../source/tables/adempiere.c_rfqlineqty.md) |  |  |  |
| 11 | `PRICE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DISCOUNT` | `NUMBER` | null |  |  |  |  |  |  |
| 13 | `RANKING` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `C_RFQRESPONSELINEQTY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_RFQLINEQTY](../../source/tables/adempiere.c_rfqlineqty.md) | C_RFQLINEQTY_ID → C_RFQLINEQTY_ID | CRFQLINEQTY_CRFQRESPLINEQTY |
| → references | [ADEMPIERE.C_RFQRESPONSELINE](../../source/tables/adempiere.c_rfqresponseline.md) | C_RFQRESPONSELINE_ID → C_RFQRESPONSELINE_ID | CRFQRESONSELINE_QTY |

```mermaid
erDiagram
  ADEMPIERE_C_RFQRESPONSELINEQTY {
    NUMBER C_RFQRESPONSELINEQTY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_RFQRESPONSELINE_ID FK
    NUMBER C_RFQLINEQTY_ID FK
    NUMBER PRICE
    NUMBER DISCOUNT
    NUMBER RANKING
    VARCHAR2 C_RFQRESPONSELINEQTY_UU
  }
  ADEMPIERE_C_RFQLINEQTY {
    NUMBER C_RFQLINEQTY_ID PK
    NUMBER C_RFQLINE_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_C_RFQRESPONSELINE {
    NUMBER C_RFQRESPONSELINE_ID PK
    NUMBER C_RFQLINE_ID FK
    NUMBER C_RFQRESPONSE_ID FK
  }
  ADEMPIERE_C_RFQRESPONSELINEQTY }o--|| ADEMPIERE_C_RFQLINEQTY : "C_RFQLINEQTY_ID"
  ADEMPIERE_C_RFQRESPONSELINEQTY }o--|| ADEMPIERE_C_RFQRESPONSELINE : "C_RFQRESPONSELINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RFQRESPONSELINEQTY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RFQRESPONSELINEQTY](../../target/silver/tables/adempiere__c_rfqresponselineqty.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_RFQRESPONSELINEQTY_ID` | `ADEMPIERE__C_RFQRESPONSELINEQTY.C_RFQRESPONSELINEQTY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_RFQRESPONSELINEQTY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RFQRESPONSELINEQTY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RFQRESPONSELINEQTY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_RFQRESPONSELINEQTY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RFQRESPONSELINEQTY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_RFQRESPONSELINEQTY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RFQRESPONSELINEQTY.UPDATEDBY` |  |  |
| `C_RFQRESPONSELINE_ID` | `ADEMPIERE__C_RFQRESPONSELINEQTY.C_RFQRESPONSELINE_ID` |  |  |
| `C_RFQLINEQTY_ID` | `ADEMPIERE__C_RFQRESPONSELINEQTY.C_RFQLINEQTY_ID` |  |  |
| `PRICE` | `ADEMPIERE__C_RFQRESPONSELINEQTY.PRICE` |  |  |
| `DISCOUNT` | `ADEMPIERE__C_RFQRESPONSELINEQTY.DISCOUNT` |  |  |
| `RANKING` | `ADEMPIERE__C_RFQRESPONSELINEQTY.RANKING` |  |  |
| `C_RFQRESPONSELINEQTY_UU` | `ADEMPIERE__C_RFQRESPONSELINEQTY.C_RFQRESPONSELINEQTY_UU` |  |  |
