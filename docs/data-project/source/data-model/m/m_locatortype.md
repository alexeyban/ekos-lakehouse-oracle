---
title: "M_LOCATORTYPE"
order: 48
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2de40f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_LOCATORTYPE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_LocatorType`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isavailableforreplenishment` | character(1) |  | yes | Available for Replenishment |  |  |  |
| `isavailableforreservation` | character(1) |  | yes | Available for Reservation |  |  |  |
| `isavailableforshipping` | character(1) |  | yes | Available for Shipping |  |  |  |
| `m_locatortype_id` | numeric(10,0) | PK | yes | Locator Type |  |  |  |
| `m_locatortype_uu` | character varying(36) |  |  | M_LocatorType_UU |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [BOMQTYONHANDFORRESERVATION](../../../source/logic/bomqtyonhandforreservation.md) | read |  |  |
| routine | [BOMQtyOnHandForReservation](../../../source/logic/bomqtyonhandforreservation.md) | read |  |  |
| routine | `m_product_stock_v` | read |  |  |
| routine | `m_product_substituterelated_v` | read |  |  |
| routine | `rv_storage` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.m_locatortype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
