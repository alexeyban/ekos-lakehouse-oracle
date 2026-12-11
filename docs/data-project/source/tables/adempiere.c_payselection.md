---
title: "ADEMPIERE.C_PAYSELECTION"
order: 568
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5c2e44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PAYSELECTION

Default values for PaySelectionLine

<!-- ekos:manual id="source-adempiere.c_payselection" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PAYSELECTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_BANKACCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BANKACCOUNT.C_BANKACCOUNT_ID](../../source/tables/adempiere.c_bankaccount.md) |  |  | Default Value for Lines |
| 12 | `PAYDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `ISAPPROVED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `TOTALAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `CREATEFROM` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `C_PAYSELECTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `ISONEPAYMENTPERINVOICE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 20 | `REVERSEPREPAREPAYMENT` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BANKACCOUNT](../../source/tables/adempiere.c_bankaccount.md) | C_BANKACCOUNT_ID → C_BANKACCOUNT_ID | CBANKACCOUNT_CPAYSELECTION |
| ← referenced by | [ADEMPIERE.C_PAYSELECTIONCHECK](../../source/tables/adempiere.c_payselectioncheck.md) | C_PAYSELECTION_ID → C_PAYSELECTION_ID | CPAYSELECTION_CPAYSELECTCHECK |
| ← referenced by | [ADEMPIERE.C_PAYSELECTIONLINE](../../source/tables/adempiere.c_payselectionline.md) | C_PAYSELECTION_ID → C_PAYSELECTION_ID | CPAYSEL_CPAYSELLINE |
| ← referenced by | [ADEMPIERE.HR_PROCESS](../../source/tables/adempiere.hr_process.md) | C_PAYSELECTION_ID → C_PAYSELECTION_ID | CPAYSELECTION_HRPROCESS |

```mermaid
erDiagram
  ADEMPIERE_C_PAYSELECTION {
    NUMBER C_PAYSELECTION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_BANKACCOUNT_ID FK "Default Value for Lines"
    DATE PAYDATE
    CHAR ISAPPROVED
    NUMBER TOTALAMT
    CHAR CREATEFROM
    CHAR PROCESSING
    CHAR PROCESSED
    VARCHAR2 C_PAYSELECTION_UU
    CHAR ISONEPAYMENTPERINVOICE
    CHAR REVERSEPREPAREPAYMENT
  }
  ADEMPIERE_C_BANKACCOUNT {
    NUMBER C_BANKACCOUNT_ID PK
    NUMBER C_BANK_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_PAYSELECTIONCHECK {
    NUMBER C_PAYSELECTIONCHECK_ID PK
    NUMBER C_PAYSELECTION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
  }
  ADEMPIERE_C_PAYSELECTIONLINE {
    NUMBER C_PAYSELECTIONLINE_ID PK
    NUMBER C_PAYSELECTION_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYSELECTIONCHECK_ID FK
  }
  ADEMPIERE_HR_PROCESS {
    NUMBER HR_JOB_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_PAYSELECTION_ID FK
    NUMBER HR_PROCESS_ID PK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_PERIOD_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_C_PAYSELECTION }o--|| ADEMPIERE_C_BANKACCOUNT : "C_BANKACCOUNT_ID"
  ADEMPIERE_C_PAYSELECTIONCHECK }o--|| ADEMPIERE_C_PAYSELECTION : "C_PAYSELECTION_ID"
  ADEMPIERE_C_PAYSELECTIONLINE }o--o| ADEMPIERE_C_PAYSELECTIONCHECK : "C_PAYSELECTIONCHECK_ID"
  ADEMPIERE_C_PAYSELECTIONLINE }o--|| ADEMPIERE_C_PAYSELECTION : "C_PAYSELECTION_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_C_PAYSELECTION : "C_PAYSELECTION_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PROCESS : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PAYSELECTION` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_PAYSELECTION](../../target/silver/tables/adempiere__c_payselection.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PAYSELECTION_ID` | `ADEMPIERE__C_PAYSELECTION.C_PAYSELECTION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PAYSELECTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PAYSELECTION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PAYSELECTION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PAYSELECTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PAYSELECTION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PAYSELECTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PAYSELECTION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_PAYSELECTION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_PAYSELECTION.DESCRIPTION` |  |  |
| `C_BANKACCOUNT_ID` | `ADEMPIERE__C_PAYSELECTION.C_BANKACCOUNT_ID` |  |  |
| `PAYDATE` | `ADEMPIERE__C_PAYSELECTION.PAYDATE` |  |  |
| `ISAPPROVED` | `ADEMPIERE__C_PAYSELECTION.ISAPPROVED` |  |  |
| `TOTALAMT` | `ADEMPIERE__C_PAYSELECTION.TOTALAMT` |  |  |
| `CREATEFROM` | `ADEMPIERE__C_PAYSELECTION.CREATEFROM` |  |  |
| `PROCESSING` | `ADEMPIERE__C_PAYSELECTION.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_PAYSELECTION.PROCESSED` |  |  |
| `C_PAYSELECTION_UU` | `ADEMPIERE__C_PAYSELECTION.C_PAYSELECTION_UU` |  |  |
| `ISONEPAYMENTPERINVOICE` | `ADEMPIERE__C_PAYSELECTION.ISONEPAYMENTPERINVOICE` |  |  |
| `REVERSEPREPAREPAYMENT` | `ADEMPIERE__C_PAYSELECTION.REVERSEPREPAREPAYMENT` |  |  |
