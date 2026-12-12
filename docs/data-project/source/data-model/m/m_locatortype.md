---
title: "M_LOCATORTYPE"
order: 48
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1f7b1e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_LOCATORTYPE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_LocatorType`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isavailableforreplenishment` | Available for Replenishment | character(1) |  | yes | `Y` yes, `N` no | Available for Replenishment; default `'Y'::bpchar` |
| `isavailableforreservation` | Available for Reservation | character(1) |  | yes | `Y` yes, `N` no | Available for Reservation; default `'Y'::bpchar` |
| `isavailableforshipping` | Available for Shipping | character(1) |  | yes | `Y` yes, `N` no | Available for Shipping; default `'Y'::bpchar` |
| `m_locatortype_id` | Locator Type | numeric(10,0) | PK | yes |  | Locator Type |
| `m_locatortype_uu` | M_LocatorType_UU | character varying(36) |  |  |  | M_LocatorType_UU; default `NULL::character varying` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |

## Check constraints

| name | expression |
|---|---|
| `m_locatortype.m_locatortype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_locatortype.m_locatortype_isavailableforreplenishment_check` | `isavailableforreplenishment = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_locatortype.m_locatortype_isavailableforreservation_check` | `isavailableforreservation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_locatortype.m_locatortype_isavailableforshipping_check` | `isavailableforshipping = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_locatortype.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_locatortype.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_locatortype.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_locator.m_locatortype_id → m_locatortype.m_locatortype_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_LOCATORTYPE : ""
  AD_ORG ||--o{ M_LOCATORTYPE : ""
  AD_USER ||--o{ M_LOCATORTYPE : ""
  M_LOCATORTYPE ||--o{ M_LOCATOR : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 7 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.ui.zk` |
| routine | [BOMQTYONHANDFORRESERVATION](../../../source/logic/bomqtyonhandforreservation.md) |
| routine | [BOMQtyOnHandForReservation](../../../source/logic/bomqtyonhandforreservation.md) |
| routine | `m_product_stock_v` |
| routine | `m_product_substituterelated_v` |
| routine | `rv_storage` |

## Schema history

14 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_LOCATORTYPE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2015-06-09T18:30 | i2.1z | `create_table` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `create_table` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |
| 2015-06-09T18:30 | i2.1z | `add_constraint` |  | IDEMPIERE-2668 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_locatortype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
