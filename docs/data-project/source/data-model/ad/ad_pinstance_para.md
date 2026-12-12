---
title: "AD_PINSTANCE_PARA"
order: 109
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e249fb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PINSTANCE_PARA

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PInstance_Para`, access level 6 - System - Client.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `ad_pinstance_id` | Process Instance | numeric(10,0) | yes | Instance of the process |
| `seqno` | Sequence | numeric(10,0) | yes | Method of ordering records; lowest number comes first |
| `parametername` | Parameter Name | character varying(60) |  | Parameter Name |
| `p_string` | Process String | character varying(4000) |  | Process Parameter |
| `p_string_to` | Process String To | character varying(4000) |  | Process Parameter |
| `p_number` | Process Number | numeric |  | Process Parameter |
| `p_number_to` | Process Number To | numeric |  | Process Parameter |
| `p_date` | Process Date | timestamp without time zone |  | Process Parameter |
| `p_date_to` | Process Date To | timestamp without time zone |  | Process Parameter |
| `info` | Info | character varying(4000) |  | Information |
| `info_to` | Info To | character varying(4000) |  | Info To |
| `ad_client_id` | Tenant | numeric(10,0) |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | User who updated this records |
| `isactive` | Active | character(1) |  | The record is active in the system; default `'Y'::bpchar` |
| `ad_pinstance_para_uu` | AD_PInstance_Para_UU | character varying(36) |  | AD_PInstance_Para_UU; default `NULL::character varying` |
| `isnotclause` | Not Clause | character(1) | yes | Indicates if a chosen multiple component value must be negate; default `'N'::bpchar` |

key is given for 2 of 20 rows only: `ad_pinstance_id` (PK → [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md)); `seqno` (PK).

values is given for 2 of 20 rows only: `isactive` (`Y` yes, `N` no); `isnotclause` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_pinstance_para.ad_pinstance_para_isnotclause_check` | `isnotclause = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | ad_pinstance_para.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_PINSTANCE ||--o{ AD_PINSTANCE_PARA : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.report.jasper` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

44 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-10-31T14:20 | iD10 | `modify_column` | IsNotClause | IDEMPIERE-5468 |
| 2022-10-31T14:20 | iD10 | `modify_column` | IsNotClause | IDEMPIERE-5468 |
| 2022-10-31T14:20 | iD10 | `add_column` | IsNotClause | IDEMPIERE-5468 |
| 2022-10-31T14:20 | iD10 | `add_column` | IsNotClause | IDEMPIERE-5468 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | P_STRING | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PINSTANCE_PARA_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PARAMETERNAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_pinstance_para.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
