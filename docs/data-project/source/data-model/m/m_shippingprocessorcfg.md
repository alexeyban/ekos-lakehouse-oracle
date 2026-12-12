---
title: "M_SHIPPINGPROCESSORCFG"
order: 114
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7c4190
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SHIPPINGPROCESSORCFG

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShippingProcessorCfg`, access level 6 - System - Client.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `description` | Description | character varying(255) |  | Optional short description of the record; default `NULL::character varying` |
| `hostaddress` | Host Address | character varying(60) | yes | Host Address URL or DNS; ⚠️ may hold personal data (postal address) |
| `hostport` | Host port | numeric(10,0) | yes | Host Communication Port |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `proxyaddress` | Proxy address | character varying(60) |  | Address of your proxy server; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `proxylogon` | Proxy logon | character varying(60) |  | Logon of your proxy server; default `NULL::character varying` |
| `proxypassword` | Proxy password | character varying(60) |  | Password of your proxy server; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `proxyport` | Proxy port | numeric(10,0) |  | Port of your proxy server; default `NULL::numeric` |
| `servicepath` | Service Path | character varying(60) |  | Service Path; default `NULL::character varying` |
| `shippingprocessorclass` | Shipping Processor Class | character varying(60) |  | Shipping Processor Class; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `m_shippingprocessorcfg_id` | Shipping Processor Configuration | numeric(10,0) | yes | Shipping Processor Configuration |
| `m_shippingprocessorcfg_uu` | M_ShippingProcessorCfg_UU | character varying(36) |  | M_ShippingProcessorCfg_UU; default `NULL::character varying` |

key is given for 1 of 19 rows only: `m_shippingprocessorcfg_id` (PK).

values is given for 1 of 19 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_shippingprocessorcfg.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
