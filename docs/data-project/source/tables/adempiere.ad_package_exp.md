---
title: "ADEMPIERE.AD_PACKAGE_EXP"
order: 186
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6e7b75
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PACKAGE_EXP

<!-- ekos:manual id="source-adempiere.ad_package_exp" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PACKAGE_EXP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_PACKAGE_TYPE` | `VARCHAR2(1 CHAR)` | null |  |  |  |  |  |  |
| 10 | `EMAIL` | `VARCHAR2(30 CHAR)` | null | yes |  |  |  | email |  |
| 11 | `INSTRUCTIONS` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROCESSED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `RELEASENO` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `VERSION` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `USERNAME` | `VARCHAR2(30 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 18 | `PK_VERSION` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 19 | `FILE_DIRECTORY` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `DESCRIPTION` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `AD_PACKAGE_EXP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `DATEFROM` | `DATE` | null | yes |  |  |  |  |  |
| 23 | `ISEXPORTDICTIONARYENTITY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL](../../source/tables/adempiere.ad_package_exp_detail.md) | AD_PACKAGE_EXP_ID → AD_PACKAGE_EXP_ID | ADPACKAGEEXP_ADPACKAGEEXPDETAI |

```mermaid
erDiagram
  ADEMPIERE_AD_PACKAGE_EXP {
    NUMBER AD_PACKAGE_EXP_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_PACKAGE_TYPE
    VARCHAR2 EMAIL
    VARCHAR2 INSTRUCTIONS
    VARCHAR2 NAME
    CHAR PROCESSED
    VARCHAR2 RELEASENO
    VARCHAR2 VERSION
    VARCHAR2 USERNAME
    CHAR PROCESSING
    VARCHAR2 PK_VERSION
    VARCHAR2 FILE_DIRECTORY
    VARCHAR2 DESCRIPTION
    VARCHAR2 AD_PACKAGE_EXP_UU
    DATE DATEFROM
    CHAR ISEXPORTDICTIONARYENTITY
  }
  ADEMPIERE_AD_PACKAGE_EXP_DETAIL {
    NUMBER AD_PACKAGE_EXP_DETAIL_ID PK
    NUMBER AD_FORM_ID FK
    NUMBER AD_IMPFORMAT_ID FK
    NUMBER AD_MENU_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WORKBENCH_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PACKAGE_EXP_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_MODELVALIDATOR_ID FK
    NUMBER AD_ENTITYTYPE_ID FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_PACKAGE_EXP_DETAIL }o--|| ADEMPIERE_AD_PACKAGE_EXP : "AD_PACKAGE_EXP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PACKAGE_EXP](../../target/silver/tables/adempiere__ad_package_exp.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PACKAGE_EXP_ID` | `ADEMPIERE__AD_PACKAGE_EXP.AD_PACKAGE_EXP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PACKAGE_EXP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PACKAGE_EXP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PACKAGE_EXP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PACKAGE_EXP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PACKAGE_EXP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PACKAGE_EXP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PACKAGE_EXP.UPDATEDBY` |  |  |
| `AD_PACKAGE_TYPE` | `ADEMPIERE__AD_PACKAGE_EXP.AD_PACKAGE_TYPE` |  |  |
| `EMAIL` | `ADEMPIERE__AD_PACKAGE_EXP.EMAIL` |  |  |
| `INSTRUCTIONS` | `ADEMPIERE__AD_PACKAGE_EXP.INSTRUCTIONS` |  |  |
| `NAME` | `ADEMPIERE__AD_PACKAGE_EXP.NAME` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_PACKAGE_EXP.PROCESSED` |  |  |
| `RELEASENO` | `ADEMPIERE__AD_PACKAGE_EXP.RELEASENO` |  |  |
| `VERSION` | `ADEMPIERE__AD_PACKAGE_EXP.VERSION` |  |  |
| `USERNAME` | `ADEMPIERE__AD_PACKAGE_EXP.USERNAME` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_PACKAGE_EXP.PROCESSING` |  |  |
| `PK_VERSION` | `ADEMPIERE__AD_PACKAGE_EXP.PK_VERSION` |  |  |
| `FILE_DIRECTORY` | `ADEMPIERE__AD_PACKAGE_EXP.FILE_DIRECTORY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PACKAGE_EXP.DESCRIPTION` |  |  |
| `AD_PACKAGE_EXP_UU` | `ADEMPIERE__AD_PACKAGE_EXP.AD_PACKAGE_EXP_UU` |  |  |
| `DATEFROM` | `ADEMPIERE__AD_PACKAGE_EXP.DATEFROM` |  |  |
| `ISEXPORTDICTIONARYENTITY` | `ADEMPIERE__AD_PACKAGE_EXP.ISEXPORTDICTIONARYENTITY` |  |  |
