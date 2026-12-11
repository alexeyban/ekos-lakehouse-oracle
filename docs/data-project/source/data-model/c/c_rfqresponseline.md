---
title: "C_RFQRESPONSELINE"
order: 160
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.76c831
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_RFQRESPONSELINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQResponseLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_rfqresponseline_id` | numeric(10,0) | PK | yes | RfQ Response Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_rfqline_id` | numeric(10,0) |  | yes | RfQ Line | [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) |  |  |
| `c_rfqresponse_id` | numeric(10,0) |  | yes | RfQ Response | [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `isselectedwinner` | character(1) |  | yes | Selected Winner |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `dateworkstart` | timestamp without time zone |  |  | Work Start |  |  |  |
| `deliverydays` | numeric(10,0) |  |  | Delivery Days |  |  |  |
| `dateworkcomplete` | timestamp without time zone |  |  | Work Complete |  |  |  |
| `c_rfqresponseline_uu` | character varying(36) |  |  | C_RfQResponseLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_rfqresponseline.c_rfqresponseline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqresponseline.c_rfqresponseline_isselectedwinner_check` | `isselectedwinner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqresponseline.c_rfqresponseline_isselfservice_check` | `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) | c_rfqresponseline.c_rfqline_id → c_rfqline.c_rfqline_id | CASCADE |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | c_rfqresponseline.c_rfqresponse_id → c_rfqresponse.c_rfqresponse_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_RFQRESPONSELINEQTY](../../../source/data-model/c/c_rfqresponselineqty.md) | c_rfqresponselineqty.c_rfqresponseline_id → c_rfqresponseline.c_rfqresponseline_id | CASCADE |

```mermaid
erDiagram
  C_RFQLINE ||--o{ C_RFQRESPONSELINE : ""
  C_RFQRESPONSE ||--o{ C_RFQRESPONSELINE : ""
  C_RFQRESPONSELINE ||--o{ C_RFQRESPONSELINEQTY : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| routine | `c_rfqresponseline_v` | read |  |  |
| routine | `c_rfqresponseline_vt` | read |  |  |
| routine | `rv_c_rfqresponse` | read |  |  |

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_RFQRESPONSELINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_rfqresponseline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
