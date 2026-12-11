---
title: "AD_INFOPROCESS"
order: 65
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0e4fd4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_INFOPROCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoProcess`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_infoprocess_id` | numeric(10,0) | PK | yes | Info Process |  |  |  |
| `ad_infoprocess_uu` | character varying(36) |  | yes | AD_InfoProcess_UU |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `imageurl` | character varying(120) |  |  | Image URL |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `ad_process_id` | numeric(10,0) |  | yes | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `layouttype` | character varying(10) |  | yes | Layout Type |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `ad_infocolumn_id` | numeric(10,0) |  |  | Info Column | [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_infoprocess.ad_infoprocess_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_infoprocess.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_infoprocess.ad_infocolumn_id → ad_infocolumn.ad_infocolumn_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infoprocess.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_infoprocess.ad_process_id → ad_process.ad_process_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_INFOPROCESS : ""
  AD_INFOCOLUMN ||--o{ AD_INFOPROCESS : ""
  AD_INFOWINDOW ||--o{ AD_INFOPROCESS : ""
  AD_PROCESS ||--o{ AD_INFOPROCESS : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

77 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | LAYOUTTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IMAGEURL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DISPLAYLOGIC | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_INFOPROCESS_UU | IDEMPIERE-3862 |
| 2019-12-27T17:15 | i7.1 | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-12-27T17:15 | i7.1 | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-21T12:40 | i6.2z | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-21T12:40 | i6.2z | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-15T18:10 | i6.2z | `add_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-15T18:10 | i6.2z | `add_constraint` |  | IDEMPIERE-3952 |
| 2019-04-15T18:10 | i6.2z | `add_constraint` |  | IDEMPIERE-3952 |
| 2019-04-15T18:10 | i6.2z | `add_column` | EntityType | IDEMPIERE-3952 |
| 2014-10-30T19:04 | i2.0z | `add_constraint` |  |  |
| 2014-10-30T19:04 | i2.0z | `add_constraint` |  |  |

## Notes

<!-- ekos:manual id="table.ad_infoprocess.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
