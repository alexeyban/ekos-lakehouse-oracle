---
title: "ADEMPIERE.AD_LABEL"
order: 163
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7ea104
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LABEL

<!-- ekos:manual id="source-adempiere.ad_label" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LABEL_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_LABEL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | null | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | null | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_LABELCATEGORY_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_LABELCATEGORY.AD_LABELCATEGORY_ID](../../source/tables/adempiere.ad_labelcategory.md) |  |  |  |
| 13 | `AD_LABELSTYLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_STYLE.AD_STYLE_ID](../../source/tables/adempiere.ad_style.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LABELCATEGORY](../../source/tables/adempiere.ad_labelcategory.md) | AD_LABELCATEGORY_ID → AD_LABELCATEGORY_ID | ADLABELCATEGORY_ADLABEL |
| → references | [ADEMPIERE.AD_STYLE](../../source/tables/adempiere.ad_style.md) | AD_LABELSTYLE_ID → AD_STYLE_ID | ADLABELSTYLE_ADLABEL |
| ← referenced by | [ADEMPIERE.AD_LABELASSIGNMENT](../../source/tables/adempiere.ad_labelassignment.md) | AD_LABEL_ID → AD_LABEL_ID | ADLABEL_ADLABELASSIGNMENT |
| ← referenced by | [ADEMPIERE.AD_LABEL_TRL](../../source/tables/adempiere.ad_label_trl.md) | AD_LABEL_ID → AD_LABEL_ID | ADLABEL_ADLABELTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_LABEL {
    NUMBER AD_LABEL_ID PK
    VARCHAR2 AD_LABEL_UU
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 DESCRIPTION
    VARCHAR2 NAME
    NUMBER AD_LABELCATEGORY_ID FK
    NUMBER AD_LABELSTYLE_ID FK
  }
  ADEMPIERE_AD_LABELCATEGORY {
    NUMBER AD_LABELCATEGORY_ID PK
    NUMBER AD_LABELSTYLE_ID FK
  }
  ADEMPIERE_AD_STYLE {
    NUMBER AD_STYLE_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_LABELASSIGNMENT {
    NUMBER AD_LABELASSIGNMENT_ID PK
    NUMBER AD_LABEL_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_LABEL_TRL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_LABEL_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_LABEL }o--o| ADEMPIERE_AD_LABELCATEGORY : "AD_LABELCATEGORY_ID"
  ADEMPIERE_AD_LABEL }o--o| ADEMPIERE_AD_STYLE : "AD_LABELSTYLE_ID"
  ADEMPIERE_AD_LABELCATEGORY }o--o| ADEMPIERE_AD_STYLE : "AD_LABELSTYLE_ID"
  ADEMPIERE_AD_LABELASSIGNMENT }o--|| ADEMPIERE_AD_LABEL : "AD_LABEL_ID"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_LABEL : "AD_LABEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LABEL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LABEL](../../target/silver/tables/adempiere__ad_label.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LABEL_ID` | `ADEMPIERE__AD_LABEL.AD_LABEL_ID` |  |  |
| `AD_LABEL_UU` | `ADEMPIERE__AD_LABEL.AD_LABEL_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LABEL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LABEL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_LABEL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LABEL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LABEL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LABEL.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LABEL.ISACTIVE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LABEL.DESCRIPTION` |  |  |
| `NAME` | `ADEMPIERE__AD_LABEL.NAME` |  |  |
| `AD_LABELCATEGORY_ID` | `ADEMPIERE__AD_LABEL.AD_LABELCATEGORY_ID` |  |  |
| `AD_LABELSTYLE_ID` | `ADEMPIERE__AD_LABEL.AD_LABELSTYLE_ID` |  |  |
