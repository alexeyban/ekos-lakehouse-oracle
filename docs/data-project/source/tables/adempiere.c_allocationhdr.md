---
title: "ADEMPIERE.C_ALLOCATIONHDR"
order: 457
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.722e5d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ALLOCATIONHDR

<!-- ekos:manual id="source-adempiere.c_allocationhdr" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ALLOCATIONHDR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `DATETRX` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `DATEACCT` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 14 | `APPROVALAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISMANUAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `DOCSTATUS` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 17 | `DOCACTION` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 18 | `ISAPPROVED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 20 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `POSTED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `PROCESSEDON` | `NUMBER` | null | yes |  |  |  |  |  |
| 23 | `C_ALLOCATIONHDR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 24 | `REVERSAL_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_ALLOCATIONHDR.C_ALLOCATIONHDR_ID](../../source/tables/adempiere.c_allocationhdr.md) |  |  |  |
| 25 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_CALLOCATION |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_CALLOCATIONHDR |
| → references | [ADEMPIERE.C_ALLOCATIONHDR](../../source/tables/adempiere.c_allocationhdr.md) | REVERSAL_ID → C_ALLOCATIONHDR_ID | REVERSAL_CALLOCATIONHDR |
| ← referenced by | [ADEMPIERE.C_ALLOCATIONHDR](../../source/tables/adempiere.c_allocationhdr.md) | REVERSAL_ID → C_ALLOCATIONHDR_ID | REVERSAL_CALLOCATIONHDR |
| ← referenced by | [ADEMPIERE.C_ALLOCATIONLINE](../../source/tables/adempiere.c_allocationline.md) | C_ALLOCATIONHDR_ID → C_ALLOCATIONHDR_ID | CALLOCATION_CALLOCATIONLINE |

```mermaid
erDiagram
  ADEMPIERE_C_ALLOCATIONHDR {
    NUMBER C_ALLOCATIONHDR_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DOCUMENTNO
    VARCHAR2 DESCRIPTION
    DATE DATETRX
    DATE DATEACCT
    NUMBER C_CURRENCY_ID FK
    NUMBER APPROVALAMT
    CHAR ISMANUAL
    CHAR DOCSTATUS
    CHAR DOCACTION
    CHAR ISAPPROVED
    CHAR PROCESSING
    CHAR PROCESSED
    CHAR POSTED
    NUMBER PROCESSEDON
    VARCHAR2 C_ALLOCATIONHDR_UU
    NUMBER REVERSAL_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_DOCTYPE {
    NUMBER C_DOCTYPE_ID PK
    NUMBER C_DOCTYPEPROFORMA_ID FK
    NUMBER C_DOCTYPESHIPMENT_ID FK
    NUMBER C_DOCTYPEINVOICE_ID FK
    NUMBER DOCNOSEQUENCE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_DOCTYPEDIFFERENCE_ID FK
    NUMBER DEFINITESEQUENCE_ID FK
  }
  ADEMPIERE_C_ALLOCATIONLINE {
    NUMBER C_ALLOCATIONLINE_ID PK
    NUMBER C_INVOICE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER C_ALLOCATIONHDR_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_BANKTRANSFER_ID FK
  }
  ADEMPIERE_C_ALLOCATIONHDR }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_ALLOCATIONHDR }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_C_ALLOCATIONHDR }o--o| ADEMPIERE_C_ALLOCATIONHDR : "REVERSAL_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
  ADEMPIERE_C_ALLOCATIONLINE }o--|| ADEMPIERE_C_ALLOCATIONHDR : "C_ALLOCATIONHDR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ALLOCATIONHDR` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 2 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_ALLOCATIONHDR](../../target/silver/tables/adempiere__c_allocationhdr.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ALLOCATIONHDR_ID` | `ADEMPIERE__C_ALLOCATIONHDR.C_ALLOCATIONHDR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_ALLOCATIONHDR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ALLOCATIONHDR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ALLOCATIONHDR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_ALLOCATIONHDR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ALLOCATIONHDR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_ALLOCATIONHDR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ALLOCATIONHDR.UPDATEDBY` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__C_ALLOCATIONHDR.DOCUMENTNO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_ALLOCATIONHDR.DESCRIPTION` |  |  |
| `DATETRX` | `ADEMPIERE__C_ALLOCATIONHDR.DATETRX` |  |  |
| `DATEACCT` | `ADEMPIERE__C_ALLOCATIONHDR.DATEACCT` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__C_ALLOCATIONHDR.C_CURRENCY_ID` |  |  |
| `APPROVALAMT` | `ADEMPIERE__C_ALLOCATIONHDR.APPROVALAMT` |  |  |
| `ISMANUAL` | `ADEMPIERE__C_ALLOCATIONHDR.ISMANUAL` |  |  |
| `DOCSTATUS` | `ADEMPIERE__C_ALLOCATIONHDR.DOCSTATUS` |  |  |
| `DOCACTION` | `ADEMPIERE__C_ALLOCATIONHDR.DOCACTION` |  |  |
| `ISAPPROVED` | `ADEMPIERE__C_ALLOCATIONHDR.ISAPPROVED` |  |  |
| `PROCESSING` | `ADEMPIERE__C_ALLOCATIONHDR.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_ALLOCATIONHDR.PROCESSED` |  |  |
| `POSTED` | `ADEMPIERE__C_ALLOCATIONHDR.POSTED` |  |  |
| `PROCESSEDON` | `ADEMPIERE__C_ALLOCATIONHDR.PROCESSEDON` |  |  |
| `C_ALLOCATIONHDR_UU` | `ADEMPIERE__C_ALLOCATIONHDR.C_ALLOCATIONHDR_UU` |  |  |
| `REVERSAL_ID` | `ADEMPIERE__C_ALLOCATIONHDR.REVERSAL_ID` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__C_ALLOCATIONHDR.C_DOCTYPE_ID` |  |  |
