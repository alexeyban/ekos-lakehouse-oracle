---
title: "M_RMATAX"
order: 101
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.535669
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_RMATAX

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_RMATax`, access level 1 - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `c_tax_id` | Tax | numeric(10,0) | PK → [C_TAX](../../../source/data-model/c/c_tax.md) | yes |  | Tax identifier |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `istaxincluded` | Price includes Tax | character(1) |  | yes | `Y` yes, `N` no | Tax is included in the price |
| `m_rma_id` | RMA | numeric(10,0) | PK → [M_RMA](../../../source/data-model/m/m_rma.md) | yes |  | Return Material Authorization |
| `m_rmatax_uu` | M_RMATax_UU | character varying(36) |  |  |  | M_RMATax_UU; default `NULL::character varying` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `taxamt` | Tax Amount | numeric |  | yes |  | Tax Amount for a document |
| `taxbaseamt` | Tax base Amount | numeric |  | yes |  | Base for calculating the tax amount |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_taxprovider_id` | Tax Provider | numeric(10,0) | → [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) |  |  | Tax Provider; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_rmatax.m_rmatax_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_rmatax.m_rmatax_istaxincluded_check` | `istaxincluded = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_rmatax.m_rmatax_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_TAX](../../../source/data-model/c/c_tax.md) | m_rmatax.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | m_rmatax.c_taxprovider_id → c_taxprovider.c_taxprovider_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rmatax.m_rma_id → m_rma.m_rma_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_TAX ||--o{ M_RMATAX : ""
  C_TAXPROVIDER ||--o{ M_RMATAX : ""
  M_RMA ||--o{ M_RMATAX : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, delete |  |  |

## Schema history

29 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_RMATAX_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2013-12-11T17:45 | i2.0 | `drop_constraint` |  | IDEMPIERE-1132 |
| 2013-12-11T17:45 | i2.0 | `add_constraint` |  | IDEMPIERE-1132 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_rmatax.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
