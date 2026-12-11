---
title: "GL_JOURNALGENERATORLINE"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9c8d18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_JOURNALGENERATORLINE

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_JournalGeneratorLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_journalgeneratorline_id` | numeric(10,0) | PK | yes | Generator Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `gl_journalgenerator_id` | numeric(10,0) |  | yes | GL Journal Generator | [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `c_elementvaluedr_id` | numeric(10,0) |  |  | Account DR | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_elementvaluecr_id` | numeric(10,0) |  |  | Account CR | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `bpdimensiontype` | character(1) |  |  | Type of BP Dimension |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `bpcolumn` | character varying(124) |  |  | BP Column |  |  |  |
| `iscopyalldimensions` | character(1) |  | yes | Copy All Dimensions |  |  |  |
| `issameproduct` | character(1) |  | yes | Same Product |  |  |  |
| `amtmultiplier` | numeric |  |  | Multiplier Amount |  |  |  |
| `roundfactor` | numeric(10,0) |  |  | Round Factor |  |  |  |
| `gl_journalgeneratorline_uu` | character varying(36) |  |  | GL_JournalGeneratorLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `gl_journalgeneratorline.gl_journalgeneratorline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journalgeneratorline.gl_journalgeneratorline_iscopyalldimensions_check` | `iscopyalldimensions = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journalgeneratorline.gl_journalgeneratorline_issameproduct_check` | `issameproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | gl_journalgeneratorline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | gl_journalgeneratorline.c_elementvaluecr_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) | gl_journalgeneratorline.gl_journalgenerator_id → gl_journalgenerator.gl_journalgenerator_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [GL_JOURNALGENERATORSOURCE](../../../source/data-model/gl/gl_journalgeneratorsource.md) | gl_journalgeneratorsource.gl_journalgeneratorline_id → gl_journalgeneratorline.gl_journalgeneratorline_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ GL_JOURNALGENERATORLINE : ""
  C_ELEMENTVALUE ||--o{ GL_JOURNALGENERATORLINE : ""
  GL_JOURNALGENERATOR ||--o{ GL_JOURNALGENERATORLINE : ""
  GL_JOURNALGENERATORLINE ||--o{ GL_JOURNALGENERATORSOURCE : ""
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
| component | `org.adempiere.base` | read |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | BPColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | BPColumn | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.gl_journalgeneratorline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
