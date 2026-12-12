---
title: "C_GREETING"
order: 91
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.32f99b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_GREETING

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Greeting`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_greeting_id` | Greeting | numeric(10,0) | yes |  | Greeting to print on correspondence |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `greeting` | Greeting | character varying(60) |  |  | For letters, e.g. &quot;Dear {0}&quot; or &quot;Dear Mr. {0}&quot; - At runtime, &quot;{0}&quot; is replaced by the name |
| `isfirstnameonly` | First name only | character(1) | yes | `Y` yes, `N` no | Print only the first name in greetings; named like personal data (person name) but a yes/no flag; default `'N'::bpchar` |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `c_greeting_uu` | C_Greeting_UU | character varying(36) |  |  | C_Greeting_UU; default `NULL::character varying` |

key is given for 1 of 13 rows only: `c_greeting_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_greeting.c_greeting_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_greeting.c_greeting_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_greeting.c_greeting_isfirstnameonly_check` | `isfirstnameonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.c_greeting_id → c_greeting.c_greeting_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.c_greeting_id → c_greeting.c_greeting_id | NO ACTION |
| [C_GREETING_TRL](../../../source/data-model/c/c_greeting_trl.md) | c_greeting_trl.c_greeting_id → c_greeting.c_greeting_id | NO ACTION |
| `I_BPARTNER` | i_bpartner.c_greeting_id → c_greeting.c_greeting_id | SET NULL |

```mermaid
erDiagram
  C_GREETING ||--o{ AD_USER : ""
  C_GREETING ||--o{ C_BPARTNER : ""
  C_GREETING ||--o{ C_GREETING_TRL : ""
  C_GREETING ||--o{ I_BPARTNER : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 16 rows).

| actor | name |
|---|---|
| component | `org.adempiere.ui.zk` |
| routine | `C_ORDER_HEADER_V` |
| routine | `M_INOUT_HEADER_V` |
| routine | `c_dunning_header_v` |
| routine | `c_dunning_header_vt` |
| routine | `c_invoice_header_v` |
| routine | `c_invoice_header_vt` |
| routine | `c_order_header_v` |
| routine | `c_order_header_vt` |
| routine | `c_payselection_check_v` |
| routine | `c_payselection_check_vt` |
| routine | `c_project_header_v` |
| routine | `c_project_header_vt` |
| routine | `dd_order_header_v` |
| routine | `m_inout_header_v` |
| routine | `m_inout_header_vt` |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | GREETING | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_GREETING_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_greeting.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
