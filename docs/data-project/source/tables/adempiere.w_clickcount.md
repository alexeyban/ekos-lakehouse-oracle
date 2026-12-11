---
title: "ADEMPIERE.W_CLICKCOUNT"
order: 942
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6635a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_CLICKCOUNT

<!-- ekos:manual id="source-adempiere.w_clickcount" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_CLICKCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `TARGETURL` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 13 | `W_CLICKCOUNT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WCLICKCOUNT |
| ← referenced by | [ADEMPIERE.W_ADVERTISEMENT](../../source/tables/adempiere.w_advertisement.md) | W_CLICKCOUNT_ID → W_CLICKCOUNT_ID | WCLICKCOUNT_WADVERTISEMENT |
| ← referenced by | [ADEMPIERE.W_CLICK](../../source/tables/adempiere.w_click.md) | W_CLICKCOUNT_ID → W_CLICKCOUNT_ID | WCLICKCOUNT_WCLICK |

```mermaid
erDiagram
  ADEMPIERE_W_CLICKCOUNT {
    NUMBER W_CLICKCOUNT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 TARGETURL
    NUMBER C_BPARTNER_ID FK
    VARCHAR2 W_CLICKCOUNT_UU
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
  ADEMPIERE_W_ADVERTISEMENT {
    NUMBER W_ADVERTISEMENT_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER W_CLICKCOUNT_ID FK
    NUMBER W_COUNTERCOUNT_ID FK
  }
  ADEMPIERE_W_CLICK {
    NUMBER W_CLICK_ID PK
    NUMBER W_CLICKCOUNT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_W_CLICKCOUNT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_W_CLICKCOUNT : "W_CLICKCOUNT_ID"
  ADEMPIERE_W_CLICK }o--o| ADEMPIERE_W_CLICKCOUNT : "W_CLICKCOUNT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_CLICKCOUNT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_CLICKCOUNT](../../target/silver/tables/adempiere__w_clickcount.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_CLICKCOUNT_ID` | `ADEMPIERE__W_CLICKCOUNT.W_CLICKCOUNT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_CLICKCOUNT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_CLICKCOUNT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_CLICKCOUNT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_CLICKCOUNT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_CLICKCOUNT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_CLICKCOUNT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_CLICKCOUNT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__W_CLICKCOUNT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__W_CLICKCOUNT.DESCRIPTION` |  |  |
| `TARGETURL` | `ADEMPIERE__W_CLICKCOUNT.TARGETURL` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__W_CLICKCOUNT.C_BPARTNER_ID` |  |  |
| `W_CLICKCOUNT_UU` | `ADEMPIERE__W_CLICKCOUNT.W_CLICKCOUNT_UU` |  |  |
