---
title: "ADEMPIERE.W_COUNTERCOUNT"
order: 944
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.645537
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_COUNTERCOUNT

<!-- ekos:manual id="source-adempiere.w_countercount" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_COUNTERCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `PAGEURL` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 13 | `W_COUNTERCOUNT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WCOUNTERCOUNT |
| ← referenced by | [ADEMPIERE.W_ADVERTISEMENT](../../source/tables/adempiere.w_advertisement.md) | W_COUNTERCOUNT_ID → W_COUNTERCOUNT_ID | WCOUNTERCOUNT_WADVERTISEMENT |
| ← referenced by | [ADEMPIERE.W_COUNTER](../../source/tables/adempiere.w_counter.md) | W_COUNTERCOUNT_ID → W_COUNTERCOUNT_ID | WCOUNTERCOUNT_WCOUNTER |

```mermaid
erDiagram
  ADEMPIERE_W_COUNTERCOUNT {
    NUMBER W_COUNTERCOUNT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 PAGEURL
    NUMBER C_BPARTNER_ID FK
    VARCHAR2 W_COUNTERCOUNT_UU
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
  ADEMPIERE_W_COUNTER {
    NUMBER W_COUNTER_ID PK
    NUMBER W_COUNTERCOUNT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_W_COUNTERCOUNT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_W_COUNTERCOUNT : "W_COUNTERCOUNT_ID"
  ADEMPIERE_W_COUNTER }o--o| ADEMPIERE_W_COUNTERCOUNT : "W_COUNTERCOUNT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_COUNTERCOUNT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_COUNTERCOUNT](../../target/silver/tables/adempiere__w_countercount.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_COUNTERCOUNT_ID` | `ADEMPIERE__W_COUNTERCOUNT.W_COUNTERCOUNT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_COUNTERCOUNT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_COUNTERCOUNT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_COUNTERCOUNT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_COUNTERCOUNT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_COUNTERCOUNT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_COUNTERCOUNT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_COUNTERCOUNT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__W_COUNTERCOUNT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__W_COUNTERCOUNT.DESCRIPTION` |  |  |
| `PAGEURL` | `ADEMPIERE__W_COUNTERCOUNT.PAGEURL` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__W_COUNTERCOUNT.C_BPARTNER_ID` |  |  |
| `W_COUNTERCOUNT_UU` | `ADEMPIERE__W_COUNTERCOUNT.W_COUNTERCOUNT_UU` |  |  |
