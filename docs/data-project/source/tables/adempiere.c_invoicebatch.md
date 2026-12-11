---
title: "ADEMPIERE.C_INVOICEBATCH"
order: 536
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c4c90a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_INVOICEBATCH

<!-- ekos:manual id="source-adempiere.c_invoicebatch" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_INVOICEBATCH_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `DATEDOC` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISSOTRX` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `SALESREP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 14 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 15 | `C_CONVERSIONTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CONVERSIONTYPE.C_CONVERSIONTYPE_ID](../../source/tables/adempiere.c_conversiontype.md) |  |  |  |
| 16 | `CONTROLAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 17 | `DOCUMENTAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 18 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `C_INVOICEBATCH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | ADUSER_CINVOICEBATCH |
| → references | [ADEMPIERE.C_CONVERSIONTYPE](../../source/tables/adempiere.c_conversiontype.md) | C_CONVERSIONTYPE_ID → C_CONVERSIONTYPE_ID | CCONVENTIONTYPE_CINVOICEBATCH |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_CINVOICEBATCH |
| ← referenced by | [ADEMPIERE.C_INVOICEBATCHLINE](../../source/tables/adempiere.c_invoicebatchline.md) | C_INVOICEBATCH_ID → C_INVOICEBATCH_ID | CINVOICEBATCH_CINVOICEBLINE |

```mermaid
erDiagram
  ADEMPIERE_C_INVOICEBATCH {
    NUMBER C_INVOICEBATCH_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DOCUMENTNO
    VARCHAR2 DESCRIPTION
    DATE DATEDOC
    CHAR ISSOTRX
    NUMBER SALESREP_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER CONTROLAMT
    NUMBER DOCUMENTAMT
    CHAR PROCESSING
    CHAR PROCESSED
    VARCHAR2 C_INVOICEBATCH_UU
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_C_CONVERSIONTYPE {
    NUMBER C_CONVERSIONTYPE_ID PK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_INVOICEBATCHLINE {
    NUMBER C_INVOICEBATCHLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICEBATCH_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_INVOICELINE_ID FK
  }
  ADEMPIERE_C_INVOICEBATCH }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICEBATCH }o--o| ADEMPIERE_C_CONVERSIONTYPE : "C_CONVERSIONTYPE_ID"
  ADEMPIERE_C_INVOICEBATCH }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_INVOICEBATCH : "C_INVOICEBATCH_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_INVOICEBATCH` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_INVOICEBATCH](../../target/silver/tables/adempiere__c_invoicebatch.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_INVOICEBATCH_ID` | `ADEMPIERE__C_INVOICEBATCH.C_INVOICEBATCH_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_INVOICEBATCH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_INVOICEBATCH.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_INVOICEBATCH.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_INVOICEBATCH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_INVOICEBATCH.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_INVOICEBATCH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_INVOICEBATCH.UPDATEDBY` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__C_INVOICEBATCH.DOCUMENTNO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_INVOICEBATCH.DESCRIPTION` |  |  |
| `DATEDOC` | `ADEMPIERE__C_INVOICEBATCH.DATEDOC` |  |  |
| `ISSOTRX` | `ADEMPIERE__C_INVOICEBATCH.ISSOTRX` |  |  |
| `SALESREP_ID` | `ADEMPIERE__C_INVOICEBATCH.SALESREP_ID` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__C_INVOICEBATCH.C_CURRENCY_ID` |  |  |
| `C_CONVERSIONTYPE_ID` | `ADEMPIERE__C_INVOICEBATCH.C_CONVERSIONTYPE_ID` |  |  |
| `CONTROLAMT` | `ADEMPIERE__C_INVOICEBATCH.CONTROLAMT` |  |  |
| `DOCUMENTAMT` | `ADEMPIERE__C_INVOICEBATCH.DOCUMENTAMT` |  |  |
| `PROCESSING` | `ADEMPIERE__C_INVOICEBATCH.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_INVOICEBATCH.PROCESSED` |  |  |
| `C_INVOICEBATCH_UU` | `ADEMPIERE__C_INVOICEBATCH.C_INVOICEBATCH_UU` |  |  |
