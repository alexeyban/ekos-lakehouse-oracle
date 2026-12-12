---
title: "WS_WEBSERVICEFIELDINPUT"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f0b2e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# WS_WEBSERVICEFIELDINPUT

Area [WS](../../../source/data-model/ws/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.idempiere.webservices.model.X_WS_WebServiceFieldInput`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  |  | User who updated this records |
| `ws_webservicefieldinput_id` | Web Service Field Input | numeric(10,0) | PK | yes |  | Web Service Field Input |
| `ws_webservicetype_id` | Web Service Type | numeric(10,0) | → [WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) | yes |  | Web Service Type |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation; default `NULL::numeric` |
| `columnname` | DB Column Name | character varying(63) |  |  |  | Name of the column in the database |
| `identifierlogic` | Identifier Logic | character varying(2000) |  |  |  | Identifier Logic |
| `isidentifier` | Identifier | character(1) |  |  | `Y` yes, `N` no | This column is part of the record identifier; default `'N'::bpchar` |
| `isnullidentifier` | Allow Null Value | character(1) |  |  | `Y` yes, `N` no | Should allow null value for identifier field; default `'N'::bpchar` |
| `ws_webservicefieldinput_uu` | WS_WebServiceFieldInput_UU | character varying(36) |  |  |  | WS_WebServiceFieldInput_UU; default `NULL::character varying` |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ws_webservicefieldinput.ws_webservicefieldinput_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ws_webservicefieldinput.ws_webservicefieldinput_isidentifier_check` | `isidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ws_webservicefieldinput.ws_webservicefieldinput_isnullidentifier_check` | `isnullidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ws_webservicefieldinput.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ws_webservicefieldinput.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) | ws_webservicefieldinput.ws_webservicetype_id → ws_webservicetype.ws_webservicetype_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_COLUMN ||--o{ WS_WEBSERVICEFIELDINPUT : ""
  AD_REFERENCE ||--o{ WS_WEBSERVICEFIELDINPUT : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDINPUT : ""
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
| component | `org.idempiere.webservices` | read |  |  |

## Schema history

59 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | COLUMNNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDENTIFIERLOGIC | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | WS_WEBSERVICEFIELDINPUT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ws_webservicefieldinput.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
