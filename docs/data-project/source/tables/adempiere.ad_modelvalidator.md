---
title: "ADEMPIERE.AD_MODELVALIDATOR"
order: 180
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0dcecd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_MODELVALIDATOR

<!-- ekos:manual id="source-adempiere.ad_modelvalidator" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_MODELVALIDATOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 13 | `MODELVALIDATIONCLASS` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `SEQNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 15 | `AD_MODELVALIDATOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADMODELVALIDATOR |
| ← referenced by | [ADEMPIERE.AD_PACKAGE_EXP_DETAIL](../../source/tables/adempiere.ad_package_exp_detail.md) | AD_MODELVALIDATOR_ID → AD_MODELVALIDATOR_ID | ADMODVAL_ADPACKAGEEXPDETAIL |

```mermaid
erDiagram
  ADEMPIERE_AD_MODELVALIDATOR {
    NUMBER AD_CLIENT_ID
    NUMBER AD_MODELVALIDATOR_ID PK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 MODELVALIDATIONCLASS
    NUMBER SEQNO
    VARCHAR2 AD_MODELVALIDATOR_UU
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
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
  ADEMPIERE_AD_MODELVALIDATOR }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_PACKAGE_EXP_DETAIL }o--o| ADEMPIERE_AD_ENTITYTYPE : "AD_ENTITYTYPE_ID"
  ADEMPIERE_AD_PACKAGE_EXP_DETAIL }o--o| ADEMPIERE_AD_MODELVALIDATOR : "AD_MODELVALIDATOR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_MODELVALIDATOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_MODELVALIDATOR](../../target/silver/tables/adempiere__ad_modelvalidator.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_MODELVALIDATOR.AD_CLIENT_ID` |  |  |
| `AD_MODELVALIDATOR_ID` | `ADEMPIERE__AD_MODELVALIDATOR.AD_MODELVALIDATOR_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_MODELVALIDATOR.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_MODELVALIDATOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_MODELVALIDATOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_MODELVALIDATOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_MODELVALIDATOR.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_MODELVALIDATOR.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_MODELVALIDATOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_MODELVALIDATOR.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_MODELVALIDATOR.HELP` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_MODELVALIDATOR.ENTITYTYPE` |  |  |
| `MODELVALIDATIONCLASS` | `ADEMPIERE__AD_MODELVALIDATOR.MODELVALIDATIONCLASS` |  |  |
| `SEQNO` | `ADEMPIERE__AD_MODELVALIDATOR.SEQNO` |  |  |
| `AD_MODELVALIDATOR_UU` | `ADEMPIERE__AD_MODELVALIDATOR.AD_MODELVALIDATOR_UU` |  |  |
