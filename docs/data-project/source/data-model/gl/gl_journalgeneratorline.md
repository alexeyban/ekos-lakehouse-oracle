---
title: "GL_JOURNALGENERATORLINE"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.941e8a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_JOURNALGENERATORLINE

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_JournalGeneratorLine`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `gl_journalgeneratorline_id` | Generator Line | numeric(10,0) | PK | yes |  | Generator Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `gl_journalgenerator_id` | GL Journal Generator | numeric(10,0) | → [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) | yes |  | GL Journal Generator |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `c_elementvaluedr_id` | Account DR | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | Account DR; default `NULL::numeric` |
| `c_elementvaluecr_id` | Account CR | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account CR; default `NULL::numeric` |
| `bpdimensiontype` | Type of BP Dimension | character(1) |  |  | `C` Column, `F` Fixed, `S` Same | Type of BP Dimension; default `NULL::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner; default `NULL::numeric` |
| `bpcolumn` | BP Column | character varying(124) |  |  |  | BP Column |
| `iscopyalldimensions` | Copy All Dimensions | character(1) |  | yes | `Y` yes, `N` no | Copy All Dimensions; default `'N'::bpchar` |
| `issameproduct` | Same Product | character(1) |  | yes | `Y` yes, `N` no | Same Product; default `'N'::bpchar` |
| `amtmultiplier` | Multiplier Amount | numeric |  |  |  | Multiplier Amount for generating commissions; default `(1)::numeric` |
| `roundfactor` | Round Factor | numeric(10,0) |  |  |  | Round Factor; default `(0)::numeric` |
| `gl_journalgeneratorline_uu` | GL_JournalGeneratorLine_UU | character varying(36) |  |  |  | GL_JournalGeneratorLine_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BPDIMENSIONTYPE` | `C` | Column |
| `BPDIMENSIONTYPE` | `F` | Fixed |
| `BPDIMENSIONTYPE` | `S` | Same |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_journalgeneratorline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
