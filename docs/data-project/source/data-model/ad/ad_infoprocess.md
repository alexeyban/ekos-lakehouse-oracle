---
title: "AD_INFOPROCESS"
order: 65
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6897eb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_INFOPROCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoProcess`, access level 4 - System.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_infoprocess_id` | Info Process | numeric(10,0) | PK | yes |  | Info Process |
| `ad_infoprocess_uu` | AD_InfoProcess_UU | character varying(36) |  | yes |  | AD_InfoProcess_UU |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `imageurl` | Image URL | character varying(120) |  |  |  | URL of  image; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | yes |  | Process or Report |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window; default `NULL::numeric` |
| `layouttype` | Layout Type | character varying(10) |  | yes | `B` Button, `L` List, `M` Menu | Layout type of info process; default `'B'::character varying` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `ad_infocolumn_id` | Info Column | numeric(10,0) | → [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) |  |  | Info Window Column |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `LAYOUTTYPE` | `B` | Button |
| `LAYOUTTYPE` | `L` | List |
| `LAYOUTTYPE` | `M` | Menu |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_infoprocess.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
