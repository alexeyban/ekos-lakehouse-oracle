---
title: "ADEMPIERE.AD_USERDEF_INFO_COLUMN"
order: 299
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5a4dec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERDEF_INFO_COLUMN

<!-- ekos:manual id="source-adempiere.ad_userdef_info_column" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERDEF_INFO_COLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_INFOCOLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOCOLUMN_ID](../../source/tables/adempiere.ad_infocolumn.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `AD_USERDEF_INFO_COLUMN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 15 | `ISDISPLAYED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `ISQUERYCRITERIA` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 18 | `AD_REFERENCE_VALUE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 19 | `AD_VAL_RULE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_VAL_RULE.AD_VAL_RULE_ID](../../source/tables/adempiere.ad_val_rule.md) |  |  |  |
| 20 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `QUERYOPERATOR` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `QUERYFUNCTION` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `SEQNOSELECTION` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 24 | `DEFAULTVALUE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 25 | `ISMANDATORY` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 26 | `ISREADONLY` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 27 | `PLACEHOLDER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 28 | `INPUTFIELDVALIDATION` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 29 | `AD_FIELDSTYLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_STYLE.AD_STYLE_ID](../../source/tables/adempiere.ad_style.md) |  |  |  |
| 30 | `ISAUTOCOMPLETE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 31 | `AD_USERDEF_INFO_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USERDEF_INFO.AD_USERDEF_INFO_ID](../../source/tables/adempiere.ad_userdef_info.md) |  |  |  |
| 32 | `ISQUERYAFTERCHANGE` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_STYLE](../../source/tables/adempiere.ad_style.md) | AD_FIELDSTYLE_ID → AD_STYLE_ID | ADFIELDSTYLE_ADUSERDEFINFOCOLU |
| → references | [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md) | AD_INFOCOLUMN_ID → AD_INFOCOLUMN_ID | ADINFOCOLUMN_ADUSERDEFINFOCOLU |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_VALUE_ID → AD_REFERENCE_ID | ADREFERENCEVALUE_ADUSERDEFINFO |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_ADUSERDEFCOLUMN |
| → references | [ADEMPIERE.AD_USERDEF_INFO](../../source/tables/adempiere.ad_userdef_info.md) | AD_USERDEF_INFO_ID → AD_USERDEF_INFO_ID | ADUSERDEFINFO_ADUSERDEFINFOCOL |
| → references | [ADEMPIERE.AD_VAL_RULE](../../source/tables/adempiere.ad_val_rule.md) | AD_VAL_RULE_ID → AD_VAL_RULE_ID | ADVALRULE_ADUSERDEFINFOCOLUMN |

```mermaid
erDiagram
  ADEMPIERE_AD_USERDEF_INFO_COLUMN {
    NUMBER AD_USERDEF_INFO_COLUMN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_INFOCOLUMN_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 AD_USERDEF_INFO_COLUMN_UU
    NUMBER SEQNO
    CHAR ISDISPLAYED
    CHAR ISQUERYCRITERIA
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    VARCHAR2 DISPLAYLOGIC
    VARCHAR2 QUERYOPERATOR
    VARCHAR2 QUERYFUNCTION
    NUMBER SEQNOSELECTION
    VARCHAR2 DEFAULTVALUE
    CHAR ISMANDATORY
    CHAR ISREADONLY
    VARCHAR2 PLACEHOLDER
    VARCHAR2 INPUTFIELDVALIDATION
    NUMBER AD_FIELDSTYLE_ID FK
    CHAR ISAUTOCOMPLETE
    NUMBER AD_USERDEF_INFO_ID FK
    CHAR ISQUERYAFTERCHANGE
  }
  ADEMPIERE_AD_STYLE {
    NUMBER AD_STYLE_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_INFOCOLUMN {
    NUMBER AD_INFOCOLUMN_ID PK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_AD_USERDEF_INFO {
    NUMBER AD_USERDEF_INFO_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_VAL_RULE {
    NUMBER AD_VAL_RULE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_USERDEF_INFO_COLUMN }o--o| ADEMPIERE_AD_STYLE : "AD_FIELDSTYLE_ID"
  ADEMPIERE_AD_USERDEF_INFO_COLUMN }o--|| ADEMPIERE_AD_INFOCOLUMN : "AD_INFOCOLUMN_ID"
  ADEMPIERE_AD_USERDEF_INFO_COLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_USERDEF_INFO_COLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_USERDEF_INFO_COLUMN }o--|| ADEMPIERE_AD_USERDEF_INFO : "AD_USERDEF_INFO_ID"
  ADEMPIERE_AD_USERDEF_INFO_COLUMN }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--o| ADEMPIERE_AD_STYLE : "AD_FIELDSTYLE_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_COLUMN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERDEF_INFO_COLUMN](../../target/silver/tables/adempiere__ad_userdef_info_column.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERDEF_INFO_COLUMN_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_USERDEF_INFO_COLUMN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.UPDATEDBY` |  |  |
| `AD_INFOCOLUMN_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_INFOCOLUMN_ID` |  |  |
| `NAME` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.HELP` |  |  |
| `AD_USERDEF_INFO_COLUMN_UU` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_USERDEF_INFO_COLUMN_UU` |  |  |
| `SEQNO` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.SEQNO` |  |  |
| `ISDISPLAYED` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.ISDISPLAYED` |  |  |
| `ISQUERYCRITERIA` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.ISQUERYCRITERIA` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_REFERENCE_ID` |  |  |
| `AD_REFERENCE_VALUE_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_REFERENCE_VALUE_ID` |  |  |
| `AD_VAL_RULE_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_VAL_RULE_ID` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.DISPLAYLOGIC` |  |  |
| `QUERYOPERATOR` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.QUERYOPERATOR` |  |  |
| `QUERYFUNCTION` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.QUERYFUNCTION` |  |  |
| `SEQNOSELECTION` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.SEQNOSELECTION` |  |  |
| `DEFAULTVALUE` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.DEFAULTVALUE` |  |  |
| `ISMANDATORY` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.ISMANDATORY` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.ISREADONLY` |  |  |
| `PLACEHOLDER` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.PLACEHOLDER` |  |  |
| `INPUTFIELDVALIDATION` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.INPUTFIELDVALIDATION` |  |  |
| `AD_FIELDSTYLE_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_FIELDSTYLE_ID` |  |  |
| `ISAUTOCOMPLETE` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.ISAUTOCOMPLETE` |  |  |
| `AD_USERDEF_INFO_ID` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.AD_USERDEF_INFO_ID` |  |  |
| `ISQUERYAFTERCHANGE` | `ADEMPIERE__AD_USERDEF_INFO_COLUMN.ISQUERYAFTERCHANGE` |  |  |
