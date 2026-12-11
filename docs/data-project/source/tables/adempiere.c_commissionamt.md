---
title: "ADEMPIERE.C_COMMISSIONAMT"
order: 499
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4b093f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_COMMISSIONAMT

<!-- ekos:manual id="source-adempiere.c_commissionamt" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_COMMISSIONAMT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_COMMISSIONRUN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_COMMISSIONRUN.C_COMMISSIONRUN_ID](../../source/tables/adempiere.c_commissionrun.md) |  |  |  |
| 10 | `C_COMMISSIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_COMMISSIONLINE.C_COMMISSIONLINE_ID](../../source/tables/adempiere.c_commissionline.md) |  |  |  |
| 11 | `CONVERTEDAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  | Converted Actual Amt for Commission |
| 12 | `ACTUALQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `COMMISSIONAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_COMMISSIONAMT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_COMMISSIONLINE](../../source/tables/adempiere.c_commissionline.md) | C_COMMISSIONLINE_ID → C_COMMISSIONLINE_ID | CCOMLINE_CCOMAMT |
| → references | [ADEMPIERE.C_COMMISSIONRUN](../../source/tables/adempiere.c_commissionrun.md) | C_COMMISSIONRUN_ID → C_COMMISSIONRUN_ID | CCOMMENTRUN_CCOMMISSIONAMT |
| ← referenced by | [ADEMPIERE.C_COMMISSIONDETAIL](../../source/tables/adempiere.c_commissiondetail.md) | C_COMMISSIONAMT_ID → C_COMMISSIONAMT_ID | CCOMMISSIONAMT_CCOMDETAIL |

```mermaid
erDiagram
  ADEMPIERE_C_COMMISSIONAMT {
    NUMBER C_COMMISSIONAMT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_COMMISSIONRUN_ID FK
    NUMBER C_COMMISSIONLINE_ID FK
    NUMBER CONVERTEDAMT "Converted Actual Amt for Commission"
    NUMBER ACTUALQTY
    NUMBER COMMISSIONAMT
    VARCHAR2 C_COMMISSIONAMT_UU
  }
  ADEMPIERE_C_COMMISSIONLINE {
    NUMBER C_COMMISSIONLINE_ID PK
    NUMBER C_COMMISSION_ID FK
    NUMBER ORG_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_SALESREGION_ID FK
  }
  ADEMPIERE_C_COMMISSIONRUN {
    NUMBER C_COMMISSIONRUN_ID PK
    NUMBER C_COMMISSION_ID FK
    NUMBER C_INVOICE_ID FK
  }
  ADEMPIERE_C_COMMISSIONDETAIL {
    NUMBER C_COMMISSIONDETAIL_ID PK
    NUMBER C_COMMISSIONAMT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_COMMISSIONAMT }o--|| ADEMPIERE_C_COMMISSIONLINE : "C_COMMISSIONLINE_ID"
  ADEMPIERE_C_COMMISSIONAMT }o--|| ADEMPIERE_C_COMMISSIONRUN : "C_COMMISSIONRUN_ID"
  ADEMPIERE_C_COMMISSIONDETAIL }o--|| ADEMPIERE_C_COMMISSIONAMT : "C_COMMISSIONAMT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_COMMISSIONAMT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_COMMISSIONAMT](../../target/silver/tables/adempiere__c_commissionamt.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_COMMISSIONAMT_ID` | `ADEMPIERE__C_COMMISSIONAMT.C_COMMISSIONAMT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_COMMISSIONAMT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_COMMISSIONAMT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_COMMISSIONAMT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_COMMISSIONAMT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_COMMISSIONAMT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_COMMISSIONAMT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_COMMISSIONAMT.UPDATEDBY` |  |  |
| `C_COMMISSIONRUN_ID` | `ADEMPIERE__C_COMMISSIONAMT.C_COMMISSIONRUN_ID` |  |  |
| `C_COMMISSIONLINE_ID` | `ADEMPIERE__C_COMMISSIONAMT.C_COMMISSIONLINE_ID` |  |  |
| `CONVERTEDAMT` | `ADEMPIERE__C_COMMISSIONAMT.CONVERTEDAMT` |  |  |
| `ACTUALQTY` | `ADEMPIERE__C_COMMISSIONAMT.ACTUALQTY` |  |  |
| `COMMISSIONAMT` | `ADEMPIERE__C_COMMISSIONAMT.COMMISSIONAMT` |  |  |
| `C_COMMISSIONAMT_UU` | `ADEMPIERE__C_COMMISSIONAMT.C_COMMISSIONAMT_UU` |  |  |
