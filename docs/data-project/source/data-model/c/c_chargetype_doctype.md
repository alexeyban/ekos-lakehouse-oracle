---
title: "C_CHARGETYPE_DOCTYPE"
order: 50
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.33b206
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CHARGETYPE_DOCTYPE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ChargeType_DocType`, access level 3 - Client - Org.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant; default `NULL::numeric` |
| `c_chargetype_id` | Charge Type | numeric(10,0) | PK → [C_CHARGETYPE](../../../source/data-model/c/c_chargetype.md) | yes |  | Charge Type |
| `c_doctype_id` | Document Type | numeric(10,0) | PK → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isallownegative` | Allow Negative | character(1) |  | yes | `Y` yes, `N` no | Allow Negative; default `'Y'::bpchar` |
| `isallowpositive` | Allow Positive | character(1) |  | yes | `Y` yes, `N` no | Allow Positive; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_chargetype_doctype_uu` | C_ChargeType_DocType_UU | character varying(36) |  |  |  | C_ChargeType_DocType_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_chargetype_doctype.c_chargetype_doctype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_chargetype_doctype.c_chargetype_doctype_isallownegative_check` | `isallownegative = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_chargetype_doctype.c_chargetype_doctype_isallowpositive_check` | `isallowpositive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CHARGETYPE](../../../source/data-model/c/c_chargetype.md) | c_chargetype_doctype.c_chargetype_id → c_chargetype.c_chargetype_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_chargetype_doctype.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_CHARGETYPE ||--o{ C_CHARGETYPE_DOCTYPE : ""
  C_DOCTYPE ||--o{ C_CHARGETYPE_DOCTYPE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_CHARGETYPE_DOCTYPE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_chargetype_doctype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
