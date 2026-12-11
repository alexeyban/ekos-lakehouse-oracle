---
title: "ADEMPIERE.TEST"
order: 921
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a985cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.TEST

<!-- ekos:manual id="source-adempiere.test" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `TEST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `T_INTEGER` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 13 | `T_NUMBER` | `NUMBER` | null | yes |  |  |  |  |  |
| 14 | `T_DATE` | `DATE` | null |  |  |  |  |  |  |
| 15 | `T_DATETIME` | `DATE` | null |  |  |  |  |  |  |
| 16 | `C_UOM_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 17 | `T_QTY` | `NUMBER` | null | yes |  |  |  |  |  |
| 18 | `C_CURRENCY_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 19 | `T_AMOUNT` | `NUMBER` | null | yes |  |  |  |  |  |
| 20 | `C_LOCATION_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 21 | `ACCOUNT_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 22 | `C_PAYMENT_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 23 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 24 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 25 | `M_LOCATOR_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 26 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 27 | `BINARYDATA` | `BLOB` | null |  |  |  |  |  |  |
| 28 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 29 | `CHARACTERDATA` | `CLOB` | null |  |  |  |  |  |  |
| 30 | `TEST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 31 | `COLOR` | `VARCHAR2(7 CHAR)` | null | yes |  |  |  |  |  |
| 32 | `T_TIMESTAMP` | `TIMESTAMP(6) WITH TIME ZONE` | null | yes |  |  |  |  |  |
| 33 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 34 | `RECORD_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 35 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 36 | `JSONDATA` | `CLOB` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_TEST |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | ACCOUNT_ACCT → C_VALIDCOMBINATION_ID | VC_ACCOUNT_TEST |

```mermaid
erDiagram
  ADEMPIERE_TEST {
    NUMBER TEST_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER T_INTEGER
    NUMBER T_NUMBER
    DATE T_DATE
    DATE T_DATETIME
    NUMBER C_UOM_ID
    NUMBER T_QTY
    NUMBER C_CURRENCY_ID
    NUMBER T_AMOUNT
    NUMBER C_LOCATION_ID
    NUMBER ACCOUNT_ACCT FK
    NUMBER C_PAYMENT_ID
    NUMBER M_PRODUCT_ID
    NUMBER C_BPARTNER_ID
    NUMBER M_LOCATOR_ID
    CHAR PROCESSING
    BLOB BINARYDATA
    CHAR PROCESSED
    CLOB CHARACTERDATA
    VARCHAR2 TEST_UU
    VARCHAR2 COLOR
    TIMESTAMP_WITH_TIME_ZONE T_TIMESTAMP
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    VARCHAR2 RECORD_UU
    CLOB JSONDATA
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_C_VALIDCOMBINATION {
    NUMBER C_VALIDCOMBINATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_SUBACCT_ID FK
  }
  ADEMPIERE_TEST }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_TEST }o--o| ADEMPIERE_C_VALIDCOMBINATION : "ACCOUNT_ACCT"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.TEST` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__TEST](../../target/silver/tables/adempiere__test.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `TEST_ID` | `ADEMPIERE__TEST.TEST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__TEST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__TEST.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__TEST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__TEST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__TEST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__TEST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__TEST.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__TEST.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__TEST.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__TEST.HELP` |  |  |
| `T_INTEGER` | `ADEMPIERE__TEST.T_INTEGER` |  |  |
| `T_NUMBER` | `ADEMPIERE__TEST.T_NUMBER` |  |  |
| `T_DATE` | `ADEMPIERE__TEST.T_DATE` |  |  |
| `T_DATETIME` | `ADEMPIERE__TEST.T_DATETIME` |  |  |
| `C_UOM_ID` | `ADEMPIERE__TEST.C_UOM_ID` |  |  |
| `T_QTY` | `ADEMPIERE__TEST.T_QTY` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__TEST.C_CURRENCY_ID` |  |  |
| `T_AMOUNT` | `ADEMPIERE__TEST.T_AMOUNT` |  |  |
| `C_LOCATION_ID` | `ADEMPIERE__TEST.C_LOCATION_ID` |  |  |
| `ACCOUNT_ACCT` | `ADEMPIERE__TEST.ACCOUNT_ACCT` |  |  |
| `C_PAYMENT_ID` | `ADEMPIERE__TEST.C_PAYMENT_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__TEST.M_PRODUCT_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__TEST.C_BPARTNER_ID` |  |  |
| `M_LOCATOR_ID` | `ADEMPIERE__TEST.M_LOCATOR_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__TEST.PROCESSING` |  |  |
| `BINARYDATA` | `ADEMPIERE__TEST.BINARYDATA` |  |  |
| `PROCESSED` | `ADEMPIERE__TEST.PROCESSED` |  |  |
| `CHARACTERDATA` | `ADEMPIERE__TEST.CHARACTERDATA` |  |  |
| `TEST_UU` | `ADEMPIERE__TEST.TEST_UU` |  |  |
| `COLOR` | `ADEMPIERE__TEST.COLOR` |  |  |
| `T_TIMESTAMP` | `ADEMPIERE__TEST.T_TIMESTAMP` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__TEST.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__TEST.RECORD_ID` |  |  |
| `RECORD_UU` | `ADEMPIERE__TEST.RECORD_UU` |  |  |
| `JSONDATA` | `ADEMPIERE__TEST.JSONDATA` |  |  |
