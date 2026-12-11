---
title: "ADEMPIERE.C_INVOICESCHEDULE"
order: 540
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.156807
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_INVOICESCHEDULE

<!-- ekos:manual id="source-adempiere.c_invoiceschedule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_INVOICESCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISAMOUNT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 13 | `INVOICEFREQUENCY` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `INVOICEWEEKDAY` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `INVOICEWEEKDAYCUTOFF` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `EVENINVOICEWEEK` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `INVOICEDAY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 18 | `INVOICEDAYCUTOFF` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 19 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `C_INVOICESCHEDULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_INVOICESCHEDULE_ID → C_INVOICESCHEDULE_ID | CINVOICESCHEDULE_CBPARTNER |

```mermaid
erDiagram
  ADEMPIERE_C_INVOICESCHEDULE {
    NUMBER C_INVOICESCHEDULE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISAMOUNT
    NUMBER AMT
    CHAR INVOICEFREQUENCY
    CHAR INVOICEWEEKDAY
    CHAR INVOICEWEEKDAYCUTOFF
    CHAR EVENINVOICEWEEK
    NUMBER INVOICEDAY
    NUMBER INVOICEDAYCUTOFF
    CHAR ISDEFAULT
    VARCHAR2 C_INVOICESCHEDULE_UU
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
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_INVOICESCHEDULE : "C_INVOICESCHEDULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_INVOICESCHEDULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_INVOICESCHEDULE](../../target/silver/tables/adempiere__c_invoiceschedule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_INVOICESCHEDULE_ID` | `ADEMPIERE__C_INVOICESCHEDULE.C_INVOICESCHEDULE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_INVOICESCHEDULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_INVOICESCHEDULE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_INVOICESCHEDULE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_INVOICESCHEDULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_INVOICESCHEDULE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_INVOICESCHEDULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_INVOICESCHEDULE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_INVOICESCHEDULE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_INVOICESCHEDULE.DESCRIPTION` |  |  |
| `ISAMOUNT` | `ADEMPIERE__C_INVOICESCHEDULE.ISAMOUNT` |  |  |
| `AMT` | `ADEMPIERE__C_INVOICESCHEDULE.AMT` |  |  |
| `INVOICEFREQUENCY` | `ADEMPIERE__C_INVOICESCHEDULE.INVOICEFREQUENCY` |  |  |
| `INVOICEWEEKDAY` | `ADEMPIERE__C_INVOICESCHEDULE.INVOICEWEEKDAY` |  |  |
| `INVOICEWEEKDAYCUTOFF` | `ADEMPIERE__C_INVOICESCHEDULE.INVOICEWEEKDAYCUTOFF` |  |  |
| `EVENINVOICEWEEK` | `ADEMPIERE__C_INVOICESCHEDULE.EVENINVOICEWEEK` |  |  |
| `INVOICEDAY` | `ADEMPIERE__C_INVOICESCHEDULE.INVOICEDAY` |  |  |
| `INVOICEDAYCUTOFF` | `ADEMPIERE__C_INVOICESCHEDULE.INVOICEDAYCUTOFF` |  |  |
| `ISDEFAULT` | `ADEMPIERE__C_INVOICESCHEDULE.ISDEFAULT` |  |  |
| `C_INVOICESCHEDULE_UU` | `ADEMPIERE__C_INVOICESCHEDULE.C_INVOICESCHEDULE_UU` |  |  |
