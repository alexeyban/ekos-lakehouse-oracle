---
title: "ADEMPIERE.AD_LABELASSIGNMENT"
order: 164
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.846c4f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LABELASSIGNMENT

<!-- ekos:manual id="source-adempiere.ad_labelassignment" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LABELASSIGNMENT_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_LABELASSIGNMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | null | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | null | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `AD_LABEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_LABEL.AD_LABEL_ID](../../source/tables/adempiere.ad_label.md) |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 13 | `RECORD_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LABEL](../../source/tables/adempiere.ad_label.md) | AD_LABEL_ID → AD_LABEL_ID | ADLABEL_ADLABELASSIGNMENT |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADLABELASSIGNMENT |

```mermaid
erDiagram
  ADEMPIERE_AD_LABELASSIGNMENT {
    NUMBER AD_LABELASSIGNMENT_ID PK
    VARCHAR2 AD_LABELASSIGNMENT_UU
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 DESCRIPTION
    NUMBER AD_LABEL_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    VARCHAR2 RECORD_UU
  }
  ADEMPIERE_AD_LABEL {
    NUMBER AD_LABEL_ID PK
    NUMBER AD_LABELCATEGORY_ID FK
    NUMBER AD_LABELSTYLE_ID FK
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
  ADEMPIERE_AD_LABELASSIGNMENT }o--|| ADEMPIERE_AD_LABEL : "AD_LABEL_ID"
  ADEMPIERE_AD_LABELASSIGNMENT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LABELASSIGNMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LABELASSIGNMENT](../../target/silver/tables/adempiere__ad_labelassignment.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LABELASSIGNMENT_ID` | `ADEMPIERE__AD_LABELASSIGNMENT.AD_LABELASSIGNMENT_ID` |  |  |
| `AD_LABELASSIGNMENT_UU` | `ADEMPIERE__AD_LABELASSIGNMENT.AD_LABELASSIGNMENT_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LABELASSIGNMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LABELASSIGNMENT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_LABELASSIGNMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LABELASSIGNMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LABELASSIGNMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LABELASSIGNMENT.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LABELASSIGNMENT.ISACTIVE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LABELASSIGNMENT.DESCRIPTION` |  |  |
| `AD_LABEL_ID` | `ADEMPIERE__AD_LABELASSIGNMENT.AD_LABEL_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_LABELASSIGNMENT.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_LABELASSIGNMENT.RECORD_ID` |  |  |
| `RECORD_UU` | `ADEMPIERE__AD_LABELASSIGNMENT.RECORD_UU` |  |  |
