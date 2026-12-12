---
title: "AD_ATTRIBUTE_VALUE"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.40fa40
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ATTRIBUTE_VALUE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Attribute_Value`, access level 7 - System - Client - Org.

## Columns

6 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_attribute_id` | System Attribute | numeric(10,0) | PK → [AD_ATTRIBUTE](../../../source/data-model/ad/ad_attribute.md) | yes | System Attribute |
| `record_id` | Record ID | numeric(10,0) | PK | yes | Direct internal record ID |
| `v_number` | Number | numeric |  |  | Number |
| `v_date` | Date | timestamp without time zone |  |  | Date |
| `v_string` | String | character varying(2000) |  |  | String |
| `ad_attribute_value_uu` | AD_Attribute_Value_UU | character varying(36) |  |  | AD_Attribute_Value_UU; default `NULL::character varying` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ATTRIBUTE](../../../source/data-model/ad/ad_attribute.md) | ad_attribute_value.ad_attribute_id → ad_attribute.ad_attribute_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ATTRIBUTE ||--o{ AD_ATTRIBUTE_VALUE : ""
```

## How it changes

- updates: **no_updated_column**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

10 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_ATTRIBUTE_VALUE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | V_STRING | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_attribute_value.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
