---
title: "ADEMPIERE.C_PAYSCHEDULE"
order: 567
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.06e7f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PAYSCHEDULE

<!-- ekos:manual id="source-adempiere.c_payschedule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PAYSCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_PAYMENTTERM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PAYMENTTERM.C_PAYMENTTERM_ID](../../source/tables/adempiere.c_paymentterm.md) |  |  |  |
| 10 | `PERCENTAGE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 11 | `NETDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `NETDAY` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `DISCOUNTDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `DISCOUNT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 15 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `GRACEDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `C_PAYSCHEDULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PAYMENTTERM](../../source/tables/adempiere.c_paymentterm.md) | C_PAYMENTTERM_ID → C_PAYMENTTERM_ID | CPAYMENTTERM_CPAYSCHEDULE |
| ← referenced by | [ADEMPIERE.C_INVOICEPAYSCHEDULE](../../source/tables/adempiere.c_invoicepayschedule.md) | C_PAYSCHEDULE_ID → C_PAYSCHEDULE_ID | CPAYSCHEDULE_CINVOICEPAYSCHED |
| ← referenced by | [ADEMPIERE.C_ORDERPAYSCHEDULE](../../source/tables/adempiere.c_orderpayschedule.md) | C_PAYSCHEDULE_ID → C_PAYSCHEDULE_ID | CPAYSCHEDULE_CORDERPAYSCHEDULE |

```mermaid
erDiagram
  ADEMPIERE_C_PAYSCHEDULE {
    NUMBER C_PAYSCHEDULE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER PERCENTAGE
    NUMBER NETDAYS
    CHAR NETDAY
    NUMBER DISCOUNTDAYS
    NUMBER DISCOUNT
    CHAR ISVALID
    NUMBER GRACEDAYS
    VARCHAR2 C_PAYSCHEDULE_UU
  }
  ADEMPIERE_C_PAYMENTTERM {
    NUMBER C_PAYMENTTERM_ID PK
  }
  ADEMPIERE_C_INVOICEPAYSCHEDULE {
    NUMBER C_INVOICEPAYSCHEDULE_ID PK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYSCHEDULE_ID FK
  }
  ADEMPIERE_C_ORDERPAYSCHEDULE {
    NUMBER C_ORDER_ID FK
    NUMBER C_ORDERPAYSCHEDULE_ID PK
    NUMBER C_PAYSCHEDULE_ID FK
  }
  ADEMPIERE_C_PAYSCHEDULE }o--|| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_C_INVOICEPAYSCHEDULE }o--o| ADEMPIERE_C_PAYSCHEDULE : "C_PAYSCHEDULE_ID"
  ADEMPIERE_C_ORDERPAYSCHEDULE }o--o| ADEMPIERE_C_PAYSCHEDULE : "C_PAYSCHEDULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PAYSCHEDULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_PAYSCHEDULE](../../target/silver/tables/adempiere__c_payschedule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PAYSCHEDULE_ID` | `ADEMPIERE__C_PAYSCHEDULE.C_PAYSCHEDULE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PAYSCHEDULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PAYSCHEDULE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PAYSCHEDULE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PAYSCHEDULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PAYSCHEDULE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PAYSCHEDULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PAYSCHEDULE.UPDATEDBY` |  |  |
| `C_PAYMENTTERM_ID` | `ADEMPIERE__C_PAYSCHEDULE.C_PAYMENTTERM_ID` |  |  |
| `PERCENTAGE` | `ADEMPIERE__C_PAYSCHEDULE.PERCENTAGE` |  |  |
| `NETDAYS` | `ADEMPIERE__C_PAYSCHEDULE.NETDAYS` |  |  |
| `NETDAY` | `ADEMPIERE__C_PAYSCHEDULE.NETDAY` |  |  |
| `DISCOUNTDAYS` | `ADEMPIERE__C_PAYSCHEDULE.DISCOUNTDAYS` |  |  |
| `DISCOUNT` | `ADEMPIERE__C_PAYSCHEDULE.DISCOUNT` |  |  |
| `ISVALID` | `ADEMPIERE__C_PAYSCHEDULE.ISVALID` |  |  |
| `GRACEDAYS` | `ADEMPIERE__C_PAYSCHEDULE.GRACEDAYS` |  |  |
| `C_PAYSCHEDULE_UU` | `ADEMPIERE__C_PAYSCHEDULE.C_PAYSCHEDULE_UU` |  |  |
