---
title: "ADEMPIERE.AD_ATTRIBUTE_VALUE"
order: 108
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8babba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ATTRIBUTE_VALUE

Values for user defined attributes

<!-- ekos:manual id="source-adempiere.ad_attribute_value" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ATTRIBUTE.AD_ATTRIBUTE_ID](../../source/tables/adempiere.ad_attribute.md) |  |  |  |
| 2 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `V_NUMBER` | `NUMBER` | null |  |  |  |  |  |  |
| 4 | `V_DATE` | `DATE` | null |  |  |  |  |  |  |
| 5 | `V_STRING` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 6 | `AD_ATTRIBUTE_VALUE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ATTRIBUTE](../../source/tables/adempiere.ad_attribute.md) | AD_ATTRIBUTE_ID → AD_ATTRIBUTE_ID | ADATTRIBUTE_ADATTRIBUTEVALUE |

```mermaid
erDiagram
  ADEMPIERE_AD_ATTRIBUTE_VALUE {
    NUMBER AD_ATTRIBUTE_ID PK,FK
    NUMBER RECORD_ID PK
    NUMBER V_NUMBER
    DATE V_DATE
    VARCHAR2 V_STRING
    VARCHAR2 AD_ATTRIBUTE_VALUE_UU
  }
  ADEMPIERE_AD_ATTRIBUTE {
    NUMBER AD_ATTRIBUTE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
  }
  ADEMPIERE_AD_ATTRIBUTE_VALUE }o--|| ADEMPIERE_AD_ATTRIBUTE : "AD_ATTRIBUTE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ATTRIBUTE_VALUE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ATTRIBUTE_VALUE](../../target/silver/tables/adempiere__ad_attribute_value.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ATTRIBUTE_ID` | `ADEMPIERE__AD_ATTRIBUTE_VALUE.AD_ATTRIBUTE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_ATTRIBUTE_VALUE.RECORD_ID` |  |  |
| `V_NUMBER` | `ADEMPIERE__AD_ATTRIBUTE_VALUE.V_NUMBER` |  |  |
| `V_DATE` | `ADEMPIERE__AD_ATTRIBUTE_VALUE.V_DATE` |  |  |
| `V_STRING` | `ADEMPIERE__AD_ATTRIBUTE_VALUE.V_STRING` |  |  |
| `AD_ATTRIBUTE_VALUE_UU` | `ADEMPIERE__AD_ATTRIBUTE_VALUE.AD_ATTRIBUTE_VALUE_UU` |  |  |
