---
title: "M_DISCOUNTSCHEMA"
order: 26
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.46d158
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_DISCOUNTSCHEMA

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DiscountSchema`, access level 3 - Client - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `m_discountschema_id` | Discount Schema | numeric(10,0) | yes |  | Schema to calculate the trade discount percentage |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `validfrom` | Valid from | timestamp without time zone | yes |  | Valid from including this date (first day) |
| `discounttype` | Discount Type | character(1) | yes | `B` Breaks, `F` Flat Percent, `P` Pricelist, [1 more](#codes) | Type of trade discount calculation |
| `script` | Script | character varying(2000) |  |  | Dynamic Java Language Script to calculate result |
| `flatdiscount` | Flat Discount % | numeric |  |  | Flat discount percentage |
| `isquantitybased` | Quantity based | character(1) | yes | `Y` yes, `N` no | Trade discount break level based on Quantity (not value); default `'Y'::bpchar` |
| `cumulativelevel` | Accumulation Level | character(1) |  | `L` Line | Level for accumulative calculations |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `isbpartnerflatdiscount` | B.Partner Flat Discount | character(1) | yes | `Y` yes, `N` no | Use flat discount defined on Business Partner Level; default `'N'::bpchar` |
| `m_discountschema_uu` | M_DiscountSchema_UU | character varying(36) |  |  | M_DiscountSchema_UU; default `NULL::character varying` |

key is given for 1 of 19 rows only: `m_discountschema_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `m_discountschema.m_discountschema_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_discountschema.m_discountschema_isquantitybased_check` | `isquantitybased = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.m_discountschema_id → m_discountschema.m_discountschema_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_bp_group.m_discountschema_id → m_discountschema.m_discountschema_id | SET NULL |
| [M_DISCOUNTSCHEMABREAK](../../../source/data-model/m/m_discountschemabreak.md) | m_discountschemabreak.m_discountschema_id → m_discountschema.m_discountschema_id | CASCADE |
| [M_DISCOUNTSCHEMALINE](../../../source/data-model/m/m_discountschemaline.md) | m_discountschemaline.m_discountschema_id → m_discountschema.m_discountschema_id | CASCADE |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | m_pricelist_version.m_discountschema_id → m_discountschema.m_discountschema_id | NO ACTION |

```mermaid
erDiagram
  M_DISCOUNTSCHEMA ||--o{ C_BPARTNER : ""
  M_DISCOUNTSCHEMA ||--o{ C_BP_GROUP : ""
  M_DISCOUNTSCHEMA ||--o{ M_DISCOUNTSCHEMABREAK : ""
  M_DISCOUNTSCHEMA ||--o{ M_DISCOUNTSCHEMALINE : ""
  M_DISCOUNTSCHEMA ||--o{ M_PRICELIST_VERSION : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CUMULATIVELEVEL` | `L` | Line |
| `DISCOUNTTYPE` | `B` | Breaks |
| `DISCOUNTTYPE` | `F` | Flat Percent |
| `DISCOUNTTYPE` | `P` | Pricelist |
| `DISCOUNTTYPE` | `S` | Formula |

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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_DISCOUNTSCHEMA_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SCRIPT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_discountschema.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
