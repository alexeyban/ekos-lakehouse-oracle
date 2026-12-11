---
title: "AD_PINSTANCE_PARA"
order: 109
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cd10ee
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PINSTANCE_PARA

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PInstance_Para`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_pinstance_id` | numeric(10,0) | PK | yes | Process Instance | [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) |  |  |
| `seqno` | numeric(10,0) | PK | yes | Sequence |  |  |  |
| `parametername` | character varying(60) |  |  | Parameter Name |  |  |  |
| `p_string` | character varying(4000) |  |  | Process String |  |  |  |
| `p_string_to` | character varying(4000) |  |  | Process String To |  |  |  |
| `p_number` | numeric |  |  | Process Number |  |  |  |
| `p_number_to` | numeric |  |  | Process Number To |  |  |  |
| `p_date` | timestamp without time zone |  |  | Process Date |  |  |  |
| `p_date_to` | timestamp without time zone |  |  | Process Date To |  |  |  |
| `info` | character varying(4000) |  |  | Info |  |  |  |
| `info_to` | character varying(4000) |  |  | Info To |  |  |  |
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `ad_pinstance_para_uu` | character varying(36) |  |  | AD_PInstance_Para_UU |  |  |  |
| `isnotclause` | character(1) |  | yes | Not Clause |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.report.jasper` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_pinstance_para.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
