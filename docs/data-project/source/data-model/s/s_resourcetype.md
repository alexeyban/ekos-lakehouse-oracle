---
title: "S_RESOURCETYPE"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.82d5cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# S_RESOURCETYPE

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_ResourceType`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `s_resourcetype_id` | numeric(10,0) | PK | yes | Resource Type |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `issingleassignment` | character(1) |  | yes | Single Assignment only |  |  |  |
| `c_uom_id` | numeric(10,0) |  | yes | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `allowuomfractions` | character(1) |  | yes | Allow UoM Fractions |  |  |  |
| `timeslotstart` | timestamp without time zone |  |  | Slot Start |  |  |  |
| `timeslotend` | timestamp without time zone |  |  | Slot End |  |  |  |
| `istimeslot` | character(1) |  | yes | Time Slot |  |  |  |
| `isdateslot` | character(1) |  | yes | Day Slot |  |  |  |
| `onsunday` | character(1) |  | yes | Sunday |  |  |  |
| `onmonday` | character(1) |  | yes | Monday |  |  |  |
| `ontuesday` | character(1) |  | yes | Tuesday |  |  |  |
| `onwednesday` | character(1) |  | yes | Wednesday |  |  |  |
| `onthursday` | character(1) |  | yes | Thursday |  |  |  |
| `onfriday` | character(1) |  | yes | Friday |  |  |  |
| `onsaturday` | character(1) |  | yes | Saturday |  |  |  |
| `m_product_category_id` | numeric(10,0) |  | yes | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `c_taxcategory_id` | numeric(10,0) |  | yes | Tax Category | [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) |  |  |
| `chargeableqty` | numeric |  |  | Chargeable Quantity |  |  |  |
| `s_resourcetype_uu` | character varying(36) |  |  | S_ResourceType_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `s_resourcetype.s_resourcetype_allowuomfractions_check` | `allowuomfractions = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_isdateslot_check` | `isdateslot = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_issingleassignment_check` | `issingleassignment = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_istimeslot_check` | `istimeslot = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_onfriday_check` | `onfriday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_onmonday_check` | `onmonday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_onsaturday_check` | `onsaturday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_onsunday_check` | `onsunday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_onthursday_check` | `onthursday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_ontuesday_check` | `ontuesday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourcetype.s_resourcetype_onwednesday_check` | `onwednesday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | s_resourcetype.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | s_resourcetype.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | s_resourcetype.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | s_resource.s_resourcetype_id → s_resourcetype.s_resourcetype_id | CASCADE |

```mermaid
erDiagram
  C_TAXCATEGORY ||--o{ S_RESOURCETYPE : ""
  C_UOM ||--o{ S_RESOURCETYPE : ""
  M_PRODUCT_CATEGORY ||--o{ S_RESOURCETYPE : ""
  S_RESOURCETYPE ||--o{ S_RESOURCE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.s_resourcetype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
