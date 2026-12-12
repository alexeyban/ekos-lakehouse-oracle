---
title: "TESTUU_TRL"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f29cf7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TESTUU_TRL

Area [TESTUU](../../../source/data-model/testuu/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  |
| `ad_language` | character varying(6) | PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | yes |  |
| `ad_org_id` | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  |
| `created` | timestamp without time zone |  | yes |  |
| `createdby` | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  |
| `description` | character varying(255) |  |  | default `NULL::character varying` |
| `help` | character varying(2000) |  |  | default `NULL::character varying` |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `istranslated` | character(1) |  | yes | default `'N'::bpchar` |
| `name` | character varying(60) |  | yes |  |
| `testuu_trl_uu` | character varying(36) |  |  | default `NULL::character varying` |
| `testuu_uu` | character varying(36) | PK → [TESTUU](../../../source/data-model/other/testuu.md) | yes |  |
| `updated` | timestamp without time zone |  | yes |  |
| `updatedby` | numeric(10,0) |  | yes |  |

## Check constraints

| name | expression |
|---|---|
| `testuu_trl.testuu_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `testuu_trl.testuu_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | testuu_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | testuu_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | testuu_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | testuu_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [TESTUU](../../../source/data-model/other/testuu.md) | testuu_trl.testuu_uu → testuu.testuu_uu | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ TESTUU_TRL : ""
  AD_LANGUAGE ||--o{ TESTUU_TRL : ""
  AD_ORG ||--o{ TESTUU_TRL : ""
  AD_USER ||--o{ TESTUU_TRL : ""
  TESTUU ||--o{ TESTUU_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

16 change(s); the latest:

release: iD11 (all 15 rows).

tickets: IDEMPIERE-5567 (all 15 rows).

| applied | operation |
|---|---|
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `create_table` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `create_table` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |
| 2023-11-26T15:44 | `add_constraint` |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.testuu_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
