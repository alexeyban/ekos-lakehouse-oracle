---
title: "ADEMPIERE.C_BANK"
order: 459
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.aa86e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BANK

<!-- ekos:manual id="source-adempiere.c_bank" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BANK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ROUTINGNO` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `C_LOCATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 12 | `SWIFTCODE` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISOWNBANK` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `C_BANK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_LOCATION_ID → C_LOCATION_ID | CLOCATION_CBANK |
| ← referenced by | [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md) | TRANSFERBANK_ID → C_BANK_ID | CBANK_ADORGINFO |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT](../../source/tables/adempiere.c_bankaccount.md) | C_BANK_ID → C_BANK_ID | CBANK_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BP_BANKACCOUNT](../../source/tables/adempiere.c_bp_bankaccount.md) | C_BANK_ID → C_BANK_ID | CBANK_CBPBANKACCOUNT |

```mermaid
erDiagram
  ADEMPIERE_C_BANK {
    NUMBER C_BANK_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 ROUTINGNO
    NUMBER C_LOCATION_ID FK
    VARCHAR2 SWIFTCODE
    CHAR ISOWNBANK
    VARCHAR2 DESCRIPTION
    VARCHAR2 C_BANK_UU
  }
  ADEMPIERE_C_LOCATION {
    NUMBER C_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER C_CITY_ID FK
    NUMBER C_ADDRESSVALIDATION_ID FK
  }
  ADEMPIERE_AD_ORGINFO {
    NUMBER AD_ORG_ID PK,FK
    NUMBER C_LOCATION_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER PARENT_ORG_ID FK
    NUMBER AD_ORGTYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER TRANSFERBANK_ID FK
    NUMBER TRANSFERCASHBOOK_ID FK
    NUMBER DROPSHIP_WAREHOUSE_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER LOGO_ID FK
  }
  ADEMPIERE_C_BANKACCOUNT {
    NUMBER C_BANKACCOUNT_ID PK
    NUMBER C_BANK_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_BP_BANKACCOUNT {
    NUMBER C_BP_BANKACCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BANK_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
  }
  ADEMPIERE_C_BANK }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_BANK : "TRANSFERBANK_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_C_BANKACCOUNT }o--|| ADEMPIERE_C_BANK : "C_BANK_ID"
  ADEMPIERE_C_BP_BANKACCOUNT }o--o| ADEMPIERE_C_BANK : "C_BANK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BANK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_BANK](../../target/silver/tables/adempiere__c_bank.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BANK_ID` | `ADEMPIERE__C_BANK.C_BANK_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BANK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BANK.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BANK.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BANK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BANK.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BANK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BANK.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_BANK.NAME` |  |  |
| `ROUTINGNO` | `ADEMPIERE__C_BANK.ROUTINGNO` |  |  |
| `C_LOCATION_ID` | `ADEMPIERE__C_BANK.C_LOCATION_ID` |  |  |
| `SWIFTCODE` | `ADEMPIERE__C_BANK.SWIFTCODE` |  |  |
| `ISOWNBANK` | `ADEMPIERE__C_BANK.ISOWNBANK` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BANK.DESCRIPTION` |  |  |
| `C_BANK_UU` | `ADEMPIERE__C_BANK.C_BANK_UU` |  |  |
