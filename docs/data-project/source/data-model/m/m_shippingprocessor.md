---
title: "M_SHIPPINGPROCESSOR"
order: 113
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cd7eab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_SHIPPINGPROCESSOR

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShippingProcessor`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `connectionkey` | character varying(60) |  |  | Connection Key |  |  |  |
| `connectionpassword` | character varying(60) |  | yes | Connection Password |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_shippingprocessor_id` | numeric(10,0) | PK | yes | Shipping Processor |  |  |  |
| `m_shippingprocessor_uu` | character varying(36) |  |  | M_ShippingProcessor_UU |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `userid` | character varying(60) |  | yes | User ID |  |  |  |
| `m_shippingprocessorcfg_id` | numeric(10,0) |  | yes | Shipping Processor Configuration | [M_SHIPPINGPROCESSORCFG](../../../source/data-model/m/m_shippingprocessorcfg.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_shippingprocessor.m_shippingprocessor_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPINGPROCESSORCFG](../../../source/data-model/m/m_shippingprocessorcfg.md) | m_shippingprocessor.m_shippingprocessorcfg_id → m_shippingprocessorcfg.m_shippingprocessorcfg_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) | c_bp_shippingacct.m_shippingprocessor_id → m_shippingprocessor.m_shippingprocessor_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shipper.m_shippingprocessor_id → m_shippingprocessor.m_shippingprocessor_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_shippingprocessor_id → m_shippingprocessor.m_shippingprocessor_id | NO ACTION |

```mermaid
erDiagram
  M_SHIPPINGPROCESSOR ||--o{ C_BP_SHIPPINGACCT : ""
  M_SHIPPINGPROCESSOR ||--o{ M_SHIPPER : ""
  M_SHIPPINGPROCESSOR ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPINGPROCESSORCFG ||--o{ M_SHIPPINGPROCESSOR : ""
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
| component | `org.adempiere.base.callout` | read |  |  |

## Schema history

69 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONNECTIONKEY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | USERID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONNECTIONPASSWORD | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_shippingprocessor.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
