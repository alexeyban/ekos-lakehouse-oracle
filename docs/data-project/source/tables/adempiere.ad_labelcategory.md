---
title: "ADEMPIERE.AD_LABELCATEGORY"
order: 165
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e1545f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LABELCATEGORY

<!-- ekos:manual id="source-adempiere.ad_labelcategory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LABELCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_LABELCATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | null | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | null | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_LABELSTYLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_STYLE.AD_STYLE_ID](../../source/tables/adempiere.ad_style.md) |  |  |  |
| 13 | `ISCANBEUSEDINALLTABLES` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_STYLE](../../source/tables/adempiere.ad_style.md) | AD_LABELSTYLE_ID → AD_STYLE_ID | ADLABELSTYLE_CLABELCATEGORY |
| ← referenced by | [ADEMPIERE.AD_LABEL](../../source/tables/adempiere.ad_label.md) | AD_LABELCATEGORY_ID → AD_LABELCATEGORY_ID | ADLABELCATEGORY_ADLABEL |
| ← referenced by | [ADEMPIERE.AD_LABELCATEGORYTABLE](../../source/tables/adempiere.ad_labelcategorytable.md) | AD_LABELCATEGORY_ID → AD_LABELCATEGORY_ID | ADLABELCATEGORY_ADLABCATTABLE |
| ← referenced by | [ADEMPIERE.AD_LABELCATEGORY_TRL](../../source/tables/adempiere.ad_labelcategory_trl.md) | AD_LABELCATEGORY_ID → AD_LABELCATEGORY_ID | ADLABELCATEGORY_ADLABELCATEGOR |

```mermaid
erDiagram
  ADEMPIERE_AD_LABELCATEGORY {
    NUMBER AD_LABELCATEGORY_ID PK
    VARCHAR2 AD_LABELCATEGORY_UU
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 DESCRIPTION
    VARCHAR2 NAME
    NUMBER AD_LABELSTYLE_ID FK
    CHAR ISCANBEUSEDINALLTABLES
  }
  ADEMPIERE_AD_STYLE {
    NUMBER AD_STYLE_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_LABEL {
    NUMBER AD_LABEL_ID PK
    NUMBER AD_LABELCATEGORY_ID FK
    NUMBER AD_LABELSTYLE_ID FK
  }
  ADEMPIERE_AD_LABELCATEGORYTABLE {
    NUMBER AD_LABELCATEGORYTABLE_ID PK
    NUMBER AD_LABELCATEGORY_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_LABELCATEGORY_TRL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_LABELCATEGORY_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_LABELCATEGORY }o--o| ADEMPIERE_AD_STYLE : "AD_LABELSTYLE_ID"
  ADEMPIERE_AD_LABEL }o--o| ADEMPIERE_AD_LABELCATEGORY : "AD_LABELCATEGORY_ID"
  ADEMPIERE_AD_LABEL }o--o| ADEMPIERE_AD_STYLE : "AD_LABELSTYLE_ID"
  ADEMPIERE_AD_LABELCATEGORYTABLE }o--|| ADEMPIERE_AD_LABELCATEGORY : "AD_LABELCATEGORY_ID"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_LABELCATEGORY : "AD_LABELCATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LABELCATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LABELCATEGORY](../../target/silver/tables/adempiere__ad_labelcategory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LABELCATEGORY_ID` | `ADEMPIERE__AD_LABELCATEGORY.AD_LABELCATEGORY_ID` |  |  |
| `AD_LABELCATEGORY_UU` | `ADEMPIERE__AD_LABELCATEGORY.AD_LABELCATEGORY_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LABELCATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LABELCATEGORY.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_LABELCATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LABELCATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LABELCATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LABELCATEGORY.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LABELCATEGORY.ISACTIVE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LABELCATEGORY.DESCRIPTION` |  |  |
| `NAME` | `ADEMPIERE__AD_LABELCATEGORY.NAME` |  |  |
| `AD_LABELSTYLE_ID` | `ADEMPIERE__AD_LABELCATEGORY.AD_LABELSTYLE_ID` |  |  |
| `ISCANBEUSEDINALLTABLES` | `ADEMPIERE__AD_LABELCATEGORY.ISCANBEUSEDINALLTABLES` |  |  |
