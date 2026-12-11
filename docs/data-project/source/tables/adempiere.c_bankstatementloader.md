---
title: "ADEMPIERE.C_BANKSTATEMENTLOADER"
order: 466
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.24bd46
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BANKSTATEMENTLOADER

<!-- ekos:manual id="source-adempiere.c_bankstatementloader" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BANKSTATEMENTLOADER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_BANKACCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BANKACCOUNT.C_BANKACCOUNT_ID](../../source/tables/adempiere.c_bankaccount.md) |  |  |  |
| 12 | `STMTLOADERCLASS` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `FINANCIALINSTITUTIONID` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 14 | `BRANCHID` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 15 | `USERID` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 16 | `PASSWORD` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | credential |  |
| 17 | `PIN` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 18 | `ACCOUNTNO` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 19 | `HOSTADDRESS` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | postaladdress |  |
| 20 | `HOSTPORT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 21 | `PROXYADDRESS` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | postaladdress |  |
| 22 | `PROXYPORT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 23 | `PROXYLOGON` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 24 | `PROXYPASSWORD` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | credential |  |
| 25 | `FILENAME` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 26 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 27 | `DATEFORMAT` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 28 | `C_BANKSTATEMENTLOADER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BANKACCOUNT](../../source/tables/adempiere.c_bankaccount.md) | C_BANKACCOUNT_ID → C_BANKACCOUNT_ID | CBANKACCT_CBANKSTMTLOADER |

```mermaid
erDiagram
  ADEMPIERE_C_BANKSTATEMENTLOADER {
    NUMBER C_BANKSTATEMENTLOADER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_BANKACCOUNT_ID FK
    VARCHAR2 STMTLOADERCLASS
    VARCHAR2 FINANCIALINSTITUTIONID
    VARCHAR2 BRANCHID
    VARCHAR2 USERID
    VARCHAR2 PASSWORD
    VARCHAR2 PIN
    VARCHAR2 ACCOUNTNO
    VARCHAR2 HOSTADDRESS
    NUMBER HOSTPORT
    VARCHAR2 PROXYADDRESS
    NUMBER PROXYPORT
    VARCHAR2 PROXYLOGON
    VARCHAR2 PROXYPASSWORD
    VARCHAR2 FILENAME
    DATE DATELASTRUN
    VARCHAR2 DATEFORMAT
    VARCHAR2 C_BANKSTATEMENTLOADER_UU
  }
  ADEMPIERE_C_BANKACCOUNT {
    NUMBER C_BANKACCOUNT_ID PK
    NUMBER C_BANK_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_BANKSTATEMENTLOADER }o--|| ADEMPIERE_C_BANKACCOUNT : "C_BANKACCOUNT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLOADER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_BANKSTATEMENTLOADER](../../target/silver/tables/adempiere__c_bankstatementloader.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BANKSTATEMENTLOADER_ID` | `ADEMPIERE__C_BANKSTATEMENTLOADER.C_BANKSTATEMENTLOADER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BANKSTATEMENTLOADER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BANKSTATEMENTLOADER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BANKSTATEMENTLOADER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BANKSTATEMENTLOADER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BANKSTATEMENTLOADER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BANKSTATEMENTLOADER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BANKSTATEMENTLOADER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_BANKSTATEMENTLOADER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BANKSTATEMENTLOADER.DESCRIPTION` |  |  |
| `C_BANKACCOUNT_ID` | `ADEMPIERE__C_BANKSTATEMENTLOADER.C_BANKACCOUNT_ID` |  |  |
| `STMTLOADERCLASS` | `ADEMPIERE__C_BANKSTATEMENTLOADER.STMTLOADERCLASS` |  |  |
| `FINANCIALINSTITUTIONID` | `ADEMPIERE__C_BANKSTATEMENTLOADER.FINANCIALINSTITUTIONID` |  |  |
| `BRANCHID` | `ADEMPIERE__C_BANKSTATEMENTLOADER.BRANCHID` |  |  |
| `USERID` | `ADEMPIERE__C_BANKSTATEMENTLOADER.USERID` |  |  |
| `PASSWORD` | `ADEMPIERE__C_BANKSTATEMENTLOADER.PASSWORD` |  |  |
| `PIN` | `ADEMPIERE__C_BANKSTATEMENTLOADER.PIN` |  |  |
| `ACCOUNTNO` | `ADEMPIERE__C_BANKSTATEMENTLOADER.ACCOUNTNO` |  |  |
| `HOSTADDRESS` | `ADEMPIERE__C_BANKSTATEMENTLOADER.HOSTADDRESS` |  |  |
| `HOSTPORT` | `ADEMPIERE__C_BANKSTATEMENTLOADER.HOSTPORT` |  |  |
| `PROXYADDRESS` | `ADEMPIERE__C_BANKSTATEMENTLOADER.PROXYADDRESS` |  |  |
| `PROXYPORT` | `ADEMPIERE__C_BANKSTATEMENTLOADER.PROXYPORT` |  |  |
| `PROXYLOGON` | `ADEMPIERE__C_BANKSTATEMENTLOADER.PROXYLOGON` |  |  |
| `PROXYPASSWORD` | `ADEMPIERE__C_BANKSTATEMENTLOADER.PROXYPASSWORD` |  |  |
| `FILENAME` | `ADEMPIERE__C_BANKSTATEMENTLOADER.FILENAME` |  |  |
| `DATELASTRUN` | `ADEMPIERE__C_BANKSTATEMENTLOADER.DATELASTRUN` |  |  |
| `DATEFORMAT` | `ADEMPIERE__C_BANKSTATEMENTLOADER.DATEFORMAT` |  |  |
| `C_BANKSTATEMENTLOADER_UU` | `ADEMPIERE__C_BANKSTATEMENTLOADER.C_BANKSTATEMENTLOADER_UU` |  |  |
