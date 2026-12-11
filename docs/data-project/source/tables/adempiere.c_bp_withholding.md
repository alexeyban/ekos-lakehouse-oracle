---
title: "ADEMPIERE.C_BP_WITHHOLDING"
order: 481
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f46874
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BP_WITHHOLDING

<!-- ekos:manual id="source-adempiere.c_bp_withholding" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 2 | `C_WITHHOLDING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_WITHHOLDING.C_WITHHOLDING_ID](../../source/tables/adempiere.c_withholding.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISMANDATORYWITHHOLDING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISTEMPORARYEXEMPT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `EXEMPTREASON` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 13 | `C_BP_WITHHOLDING_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPWITHHOLDING |
| → references | [ADEMPIERE.C_WITHHOLDING](../../source/tables/adempiere.c_withholding.md) | C_WITHHOLDING_ID → C_WITHHOLDING_ID | CWITHHOLDING_CBPWITHHOLDING |

```mermaid
erDiagram
  ADEMPIERE_C_BP_WITHHOLDING {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_WITHHOLDING_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISMANDATORYWITHHOLDING
    CHAR ISTEMPORARYEXEMPT
    VARCHAR2 EXEMPTREASON
    VARCHAR2 C_BP_WITHHOLDING_UU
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
  ADEMPIERE_C_WITHHOLDING {
    NUMBER C_WITHHOLDING_ID PK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER BENEFICIARY FK
  }
  ADEMPIERE_C_BP_WITHHOLDING }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_WITHHOLDING }o--|| ADEMPIERE_C_WITHHOLDING : "C_WITHHOLDING_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_WITHHOLDING }o--o| ADEMPIERE_C_BPARTNER : "BENEFICIARY"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BP_WITHHOLDING` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_BP_WITHHOLDING](../../target/silver/tables/adempiere__c_bp_withholding.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BPARTNER_ID` | `ADEMPIERE__C_BP_WITHHOLDING.C_BPARTNER_ID` |  |  |
| `C_WITHHOLDING_ID` | `ADEMPIERE__C_BP_WITHHOLDING.C_WITHHOLDING_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BP_WITHHOLDING.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BP_WITHHOLDING.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BP_WITHHOLDING.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BP_WITHHOLDING.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BP_WITHHOLDING.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BP_WITHHOLDING.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BP_WITHHOLDING.UPDATEDBY` |  |  |
| `ISMANDATORYWITHHOLDING` | `ADEMPIERE__C_BP_WITHHOLDING.ISMANDATORYWITHHOLDING` |  |  |
| `ISTEMPORARYEXEMPT` | `ADEMPIERE__C_BP_WITHHOLDING.ISTEMPORARYEXEMPT` |  |  |
| `EXEMPTREASON` | `ADEMPIERE__C_BP_WITHHOLDING.EXEMPTREASON` |  |  |
| `C_BP_WITHHOLDING_UU` | `ADEMPIERE__C_BP_WITHHOLDING.C_BP_WITHHOLDING_UU` |  |  |
