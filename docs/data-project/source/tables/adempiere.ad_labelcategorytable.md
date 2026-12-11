---
title: "ADEMPIERE.AD_LABELCATEGORYTABLE"
order: 166
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fa57fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_LABELCATEGORYTABLE

<!-- ekos:manual id="source-adempiere.ad_labelcategorytable" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LABELCATEGORYTABLE_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_LABELCATEGORYTABLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | null | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | null | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `AD_LABELCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_LABELCATEGORY.AD_LABELCATEGORY_ID](../../source/tables/adempiere.ad_labelcategory.md) |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LABELCATEGORY](../../source/tables/adempiere.ad_labelcategory.md) | AD_LABELCATEGORY_ID → AD_LABELCATEGORY_ID | ADLABELCATEGORY_ADLABCATTABLE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADLABELCATEGORYTABLE |

```mermaid
erDiagram
  ADEMPIERE_AD_LABELCATEGORYTABLE {
    NUMBER AD_LABELCATEGORYTABLE_ID PK
    VARCHAR2 AD_LABELCATEGORYTABLE_UU
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 DESCRIPTION
    NUMBER AD_LABELCATEGORY_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_LABELCATEGORY {
    NUMBER AD_LABELCATEGORY_ID PK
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
  ADEMPIERE_AD_LABELCATEGORYTABLE }o--|| ADEMPIERE_AD_LABELCATEGORY : "AD_LABELCATEGORY_ID"
  ADEMPIERE_AD_LABELCATEGORYTABLE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_LABELCATEGORYTABLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_LABELCATEGORYTABLE](../../target/silver/tables/adempiere__ad_labelcategorytable.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LABELCATEGORYTABLE_ID` | `ADEMPIERE__AD_LABELCATEGORYTABLE.AD_LABELCATEGORYTABLE_ID` |  |  |
| `AD_LABELCATEGORYTABLE_UU` | `ADEMPIERE__AD_LABELCATEGORYTABLE.AD_LABELCATEGORYTABLE_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_LABELCATEGORYTABLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_LABELCATEGORYTABLE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_LABELCATEGORYTABLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_LABELCATEGORYTABLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_LABELCATEGORYTABLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_LABELCATEGORYTABLE.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_LABELCATEGORYTABLE.ISACTIVE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_LABELCATEGORYTABLE.DESCRIPTION` |  |  |
| `AD_LABELCATEGORY_ID` | `ADEMPIERE__AD_LABELCATEGORYTABLE.AD_LABELCATEGORY_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_LABELCATEGORYTABLE.AD_TABLE_ID` |  |  |
