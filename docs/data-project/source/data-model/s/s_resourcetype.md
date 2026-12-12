---
title: "S_RESOURCETYPE"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ff5d9c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# S_RESOURCETYPE

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_ResourceType`, access level 3 - Client - Org.

## Columns

29 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `s_resourcetype_id` | Resource Type | numeric(10,0) | PK | yes |  | Resource Type |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `issingleassignment` | Single Assignment only | character(1) |  | yes | `Y` yes, `N` no | Only one assignment at a time (no double-booking or overlapping); default `'N'::bpchar` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `allowuomfractions` | Allow UoM Fractions | character(1) |  | yes | `Y` yes, `N` no | Allow Unit of Measure Fractions; default `'N'::bpchar` |
| `timeslotstart` | Slot Start | timestamp without time zone |  |  |  | Time when timeslot starts |
| `timeslotend` | Slot End | timestamp without time zone |  |  |  | Time when timeslot ends |
| `istimeslot` | Time Slot | character(1) |  | yes | `Y` yes, `N` no | Resource has time slot availability; default `'N'::bpchar` |
| `isdateslot` | Day Slot | character(1) |  | yes | `Y` yes, `N` no | Resource has day slot availability; default `'N'::bpchar` |
| `onsunday` | Sunday | character(1) |  | yes | `Y` yes, `N` no | Available on Sundays; default `'N'::bpchar` |
| `onmonday` | Monday | character(1) |  | yes | `Y` yes, `N` no | Available on Mondays; default `'Y'::bpchar` |
| `ontuesday` | Tuesday | character(1) |  | yes | `Y` yes, `N` no | Available on Tuesdays; default `'Y'::bpchar` |
| `onwednesday` | Wednesday | character(1) |  | yes | `Y` yes, `N` no | Available on Wednesdays; default `'Y'::bpchar` |
| `onthursday` | Thursday | character(1) |  | yes | `Y` yes, `N` no | Available on Thursdays; default `'Y'::bpchar` |
| `onfriday` | Friday | character(1) |  | yes | `Y` yes, `N` no | Available on Fridays; default `'Y'::bpchar` |
| `onsaturday` | Saturday | character(1) |  | yes | `Y` yes, `N` no | Available on Saturday; default `'N'::bpchar` |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | yes |  | Category of a Product |
| `c_taxcategory_id` | Tax Category | numeric(10,0) | → [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | yes |  | Tax Category |
| `chargeableqty` | Chargeable Quantity | numeric |  |  |  | Chargeable Quantity; default `0` |
| `s_resourcetype_uu` | S_ResourceType_UU | character varying(36) |  |  |  | S_ResourceType_UU; default `NULL::character varying` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.s_resourcetype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
