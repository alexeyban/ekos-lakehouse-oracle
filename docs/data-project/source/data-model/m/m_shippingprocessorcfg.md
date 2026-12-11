---
title: "M_SHIPPINGPROCESSORCFG"
order: 114
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6ed923
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_SHIPPINGPROCESSORCFG

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShippingProcessorCfg`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `hostaddress` | character varying(60) |  | yes | Host Address |  |  |  |
| `hostport` | numeric(10,0) |  | yes | Host port |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `proxyaddress` | character varying(60) |  |  | Proxy address |  |  |  |
| `proxylogon` | character varying(60) |  |  | Proxy logon |  |  |  |
| `proxypassword` | character varying(60) |  |  | Proxy password |  |  |  |
| `proxyport` | numeric(10,0) |  |  | Proxy port |  |  |  |
| `servicepath` | character varying(60) |  |  | Service Path |  |  |  |
| `shippingprocessorclass` | character varying(60) |  |  | Shipping Processor Class |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_shippingprocessorcfg_id` | numeric(10,0) | PK | yes | Shipping Processor Configuration |  |  |  |
| `m_shippingprocessorcfg_uu` | character varying(36) |  |  | M_ShippingProcessorCfg_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_shippingprocessorcfg.x_shippingprocessor_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPERCFG](../../../source/data-model/m/m_shippercfg.md) | m_shippercfg.m_shippingprocessorcfg_id → m_shippingprocessorcfg.m_shippingprocessorcfg_id | NO ACTION |
| [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) | m_shippingprocessor.m_shippingprocessorcfg_id → m_shippingprocessorcfg.m_shippingprocessorcfg_id | NO ACTION |

```mermaid
erDiagram
  M_SHIPPINGPROCESSORCFG ||--o{ M_SHIPPERCFG : ""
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

49 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_9_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HOSTADDRESS | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROXYLOGON | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HOSTADDRESS | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_constraint` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROXYADDRESS | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_shippingprocessorcfg.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
