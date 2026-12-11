---
title: "M_DISCOUNTSCHEMA"
order: 26
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9d01e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_DISCOUNTSCHEMA

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DiscountSchema`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_discountschema_id` | numeric(10,0) | PK | yes | Discount Schema |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `validfrom` | timestamp without time zone |  | yes | Valid from |  |  |  |
| `discounttype` | character(1) |  | yes | Discount Type |  |  |  |
| `script` | character varying(2000) |  |  | Script |  |  |  |
| `flatdiscount` | numeric |  |  | Flat Discount % |  |  |  |
| `isquantitybased` | character(1) |  | yes | Quantity based |  |  |  |
| `cumulativelevel` | character(1) |  |  | Accumulation Level |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `isbpartnerflatdiscount` | character(1) |  | yes | B.Partner Flat Discount |  |  |  |
| `m_discountschema_uu` | character varying(36) |  |  | M_DiscountSchema_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.m_discountschema.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
