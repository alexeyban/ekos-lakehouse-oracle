---
title: "ADEMPIERE.AD_IMPFORMAT"
order: 150
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cae808
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_IMPFORMAT

<!-- ekos:manual id="source-adempiere.ad_impformat" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_IMPFORMAT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  | AD_Table_ID Definition |
| 12 | `FORMATTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  | F=Fixed, C=Comma, T=Tab, X=XML |
| 13 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `SEPARATORCHAR` | `VARCHAR2(1 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `AD_IMPFORMAT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADIMPFORMAT |
| ← referenced by | [ADEMPIERE.AD_IMPFORMAT_ROW](../../source/tables/adempiere.ad_impformat_row.md) | AD_IMPFORMAT_ID → AD_IMPFORMAT_ID | ADIMPFORMAT_ADIMPFORMATROW |
| ← referenced by | [ADEMPIERE.AD_PACKAGE_EXP_COMMON](../../source/tables/adempiere.ad_package_exp_common.md) | AD_IMPFORMAT_ID → AD_IMPFORMAT_ID | ADIMPFORMAT_ADPACKAGEEXPCOMMON |
| ← referenced by | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL](../../source/tables/adempiere.ad_package_exp_detail.md) | AD_IMPFORMAT_ID → AD_IMPFORMAT_ID | ADIMPFORMAT_ADPACKAGEEXPDETAIL |

```mermaid
erDiagram
  ADEMPIERE_AD_IMPFORMAT {
    NUMBER AD_IMPFORMAT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_TABLE_ID FK "AD_Table_ID Definition"
    CHAR FORMATTYPE "F=Fixed, C=Comma, T=Tab, X=XML"
    CHAR PROCESSING
    VARCHAR2 SEPARATORCHAR
    VARCHAR2 AD_IMPFORMAT_UU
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
  ADEMPIERE_AD_IMPFORMAT_ROW {
    NUMBER AD_IMPFORMAT_ROW_ID PK
    NUMBER AD_IMPFORMAT_ID FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_AD_PACKAGE_EXP_COMMON {
    NUMBER AD_PACKAGE_EXP_COMMON_ID PK
    NUMBER AD_FORM_ID FK
    NUMBER AD_IMPFORMAT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WORKBENCH_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_MENU_ID FK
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
  ADEMPIERE_AD_IMPFORMAT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_IMPFORMAT_ROW }o--|| ADEMPIERE_AD_IMPFORMAT : "AD_IMPFORMAT_ID"
  ADEMPIERE_AD_PACKAGE_EXP_COMMON }o--o| ADEMPIERE_AD_IMPFORMAT : "AD_IMPFORMAT_ID"
  ADEMPIERE_AD_PACKAGE_EXP_COMMON }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_PACKAGE_EXP_DETAIL }o--o| ADEMPIERE_AD_IMPFORMAT : "AD_IMPFORMAT_ID"
  ADEMPIERE_AD_PACKAGE_EXP_DETAIL }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_IMPFORMAT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_IMPFORMAT](../../target/silver/tables/adempiere__ad_impformat.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_IMPFORMAT_ID` | `ADEMPIERE__AD_IMPFORMAT.AD_IMPFORMAT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_IMPFORMAT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_IMPFORMAT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_IMPFORMAT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_IMPFORMAT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_IMPFORMAT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_IMPFORMAT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_IMPFORMAT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_IMPFORMAT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_IMPFORMAT.DESCRIPTION` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_IMPFORMAT.AD_TABLE_ID` |  |  |
| `FORMATTYPE` | `ADEMPIERE__AD_IMPFORMAT.FORMATTYPE` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_IMPFORMAT.PROCESSING` |  |  |
| `SEPARATORCHAR` | `ADEMPIERE__AD_IMPFORMAT.SEPARATORCHAR` |  |  |
| `AD_IMPFORMAT_UU` | `ADEMPIERE__AD_IMPFORMAT.AD_IMPFORMAT_UU` |  |  |
