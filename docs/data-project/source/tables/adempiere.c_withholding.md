---
title: "ADEMPIERE.C_WITHHOLDING"
order: 637
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d2078f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_WITHHOLDING

Withholding Certificate

<!-- ekos:manual id="source-adempiere.c_withholding" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_WITHHOLDING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_PAYMENTTERM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PAYMENTTERM.C_PAYMENTTERM_ID](../../source/tables/adempiere.c_paymentterm.md) |  |  |  |
| 12 | `ISTAXWITHHOLDING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | Withhold tax amount only |
| 13 | `ISTAXPRORATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | If no Tax Withholding, do I subtract part of the tax too |
| 14 | `ISPAIDTO3PARTY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `BENEFICIARY` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 16 | `ISPERCENTWITHHOLDING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `PERCENT` | `NUMBER` | null | yes |  |  |  |  |  |
| 18 | `FIXAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 19 | `THRESHOLDMIN` | `NUMBER` | null | yes |  |  |  |  |  |
| 20 | `THRESHOLDMAX` | `NUMBER` | null | yes |  |  |  |  |  |
| 21 | `MINAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 22 | `MAXAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 23 | `C_WITHHOLDING_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | BENEFICIARY → C_BPARTNER_ID | BENEFICI_CWITHHOLDING |
| → references | [ADEMPIERE.C_PAYMENTTERM](../../source/tables/adempiere.c_paymentterm.md) | C_PAYMENTTERM_ID → C_PAYMENTTERM_ID | CPAYMENTTERM_CWITHHOLDING |
| ← referenced by | [ADEMPIERE.C_BP_WITHHOLDING](../../source/tables/adempiere.c_bp_withholding.md) | C_WITHHOLDING_ID → C_WITHHOLDING_ID | CWITHHOLDING_CBPWITHHOLDING |
| ← referenced by | [ADEMPIERE.C_WITHHOLDING_ACCT](../../source/tables/adempiere.c_withholding_acct.md) | C_WITHHOLDING_ID → C_WITHHOLDING_ID | CWITHHOLDING_CWITHHOLDINGACCT |

```mermaid
erDiagram
  ADEMPIERE_C_WITHHOLDING {
    NUMBER C_WITHHOLDING_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_PAYMENTTERM_ID FK
    CHAR ISTAXWITHHOLDING "Withhold tax amount only"
    CHAR ISTAXPRORATED "If no Tax Withholding, do I subtract part of the tax too"
    CHAR ISPAIDTO3PARTY
    NUMBER BENEFICIARY FK
    CHAR ISPERCENTWITHHOLDING
    NUMBER PERCENT
    NUMBER FIXAMT
    NUMBER THRESHOLDMIN
    NUMBER THRESHOLDMAX
    NUMBER MINAMT
    NUMBER MAXAMT
    VARCHAR2 C_WITHHOLDING_UU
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
  ADEMPIERE_C_PAYMENTTERM {
    NUMBER C_PAYMENTTERM_ID PK
  }
  ADEMPIERE_C_BP_WITHHOLDING {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_WITHHOLDING_ID PK,FK
  }
  ADEMPIERE_C_WITHHOLDING_ACCT {
    NUMBER C_WITHHOLDING_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER WITHHOLDING_ACCT FK
  }
  ADEMPIERE_C_WITHHOLDING }o--o| ADEMPIERE_C_BPARTNER : "BENEFICIARY"
  ADEMPIERE_C_WITHHOLDING }o--|| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_PAYMENTTERM : "PO_PAYMENTTERM_ID"
  ADEMPIERE_C_BP_WITHHOLDING }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_WITHHOLDING }o--|| ADEMPIERE_C_WITHHOLDING : "C_WITHHOLDING_ID"
  ADEMPIERE_C_WITHHOLDING_ACCT }o--|| ADEMPIERE_C_WITHHOLDING : "C_WITHHOLDING_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_WITHHOLDING` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_WITHHOLDING](../../target/silver/tables/adempiere__c_withholding.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_WITHHOLDING_ID` | `ADEMPIERE__C_WITHHOLDING.C_WITHHOLDING_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_WITHHOLDING.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_WITHHOLDING.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_WITHHOLDING.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_WITHHOLDING.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_WITHHOLDING.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_WITHHOLDING.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_WITHHOLDING.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_WITHHOLDING.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_WITHHOLDING.DESCRIPTION` |  |  |
| `C_PAYMENTTERM_ID` | `ADEMPIERE__C_WITHHOLDING.C_PAYMENTTERM_ID` |  |  |
| `ISTAXWITHHOLDING` | `ADEMPIERE__C_WITHHOLDING.ISTAXWITHHOLDING` |  |  |
| `ISTAXPRORATED` | `ADEMPIERE__C_WITHHOLDING.ISTAXPRORATED` |  |  |
| `ISPAIDTO3PARTY` | `ADEMPIERE__C_WITHHOLDING.ISPAIDTO3PARTY` |  |  |
| `BENEFICIARY` | `ADEMPIERE__C_WITHHOLDING.BENEFICIARY` |  |  |
| `ISPERCENTWITHHOLDING` | `ADEMPIERE__C_WITHHOLDING.ISPERCENTWITHHOLDING` |  |  |
| `PERCENT` | `ADEMPIERE__C_WITHHOLDING.PERCENT` |  |  |
| `FIXAMT` | `ADEMPIERE__C_WITHHOLDING.FIXAMT` |  |  |
| `THRESHOLDMIN` | `ADEMPIERE__C_WITHHOLDING.THRESHOLDMIN` |  |  |
| `THRESHOLDMAX` | `ADEMPIERE__C_WITHHOLDING.THRESHOLDMAX` |  |  |
| `MINAMT` | `ADEMPIERE__C_WITHHOLDING.MINAMT` |  |  |
| `MAXAMT` | `ADEMPIERE__C_WITHHOLDING.MAXAMT` |  |  |
| `C_WITHHOLDING_UU` | `ADEMPIERE__C_WITHHOLDING.C_WITHHOLDING_UU` |  |  |
