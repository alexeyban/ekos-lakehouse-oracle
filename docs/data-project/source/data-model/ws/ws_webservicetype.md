---
title: "WS_WEBSERVICETYPE"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.74c2a1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# WS_WEBSERVICETYPE

Area [WS](../../../source/data-model/ws/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.idempiere.webservices.model.X_WS_WebServiceType`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `ws_webservice_id` | numeric(10,0) |  | yes | Web Service | [WS_WEBSERVICE](../../../source/data-model/ws/ws_webservice.md) |  |  |
| `ws_webservicemethod_id` | numeric(10,0) |  | yes | Web Service Method | [WS_WEBSERVICEMETHOD](../../../source/data-model/ws/ws_webservicemethod.md) |  |  |
| `ws_webservicetype_id` | numeric(10,0) | PK | yes | Web Service Type |  |  |  |
| `ws_webservicetype_uu` | character varying(36) |  |  | WS_WebServiceType_UU |  |  |  |
| `insertparameters` | character(1) |  |  | Create Default Parameters |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ws_webservicetype.ws_webservicetype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ws_webservicetype.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [WS_WEBSERVICE](../../../source/data-model/ws/ws_webservice.md) | ws_webservicetype.ws_webservice_id → ws_webservice.ws_webservice_id | NO ACTION |
| [WS_WEBSERVICEMETHOD](../../../source/data-model/ws/ws_webservicemethod.md) | ws_webservicetype.ws_webservicemethod_id → ws_webservicemethod.ws_webservicemethod_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [WS_WEBSERVICEFIELDINPUT](../../../source/data-model/ws/ws_webservicefieldinput.md) | ws_webservicefieldinput.ws_webservicetype_id → ws_webservicetype.ws_webservicetype_id | NO ACTION |
| [WS_WEBSERVICEFIELDOUTPUT](../../../source/data-model/ws/ws_webservicefieldoutput.md) | ws_webservicefieldoutput.ws_webservicetype_id → ws_webservicetype.ws_webservicetype_id | NO ACTION |
| [WS_WEBSERVICETYPEACCESS](../../../source/data-model/ws/ws_webservicetypeaccess.md) | ws_webservicetypeaccess.ws_webservicetype_id → ws_webservicetype.ws_webservicetype_id | CASCADE |
| [WS_WEBSERVICE_PARA](../../../source/data-model/ws/ws_webservice_para.md) | ws_webservice_para.ws_webservicetype_id → ws_webservicetype.ws_webservicetype_id | NO ACTION |

```mermaid
erDiagram
  AD_TABLE ||--o{ WS_WEBSERVICETYPE : ""
  WS_WEBSERVICE ||--o{ WS_WEBSERVICETYPE : ""
  WS_WEBSERVICEMETHOD ||--o{ WS_WEBSERVICETYPE : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDINPUT : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDOUTPUT : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICETYPEACCESS : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICE_PARA : ""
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

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ws_webservicetype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
