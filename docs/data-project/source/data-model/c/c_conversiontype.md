---
title: "C_CONVERSIONTYPE"
order: 60
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7dad28
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CONVERSIONTYPE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ConversionType`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_conversiontype_id` | Currency Type | numeric(10,0) | yes |  | Currency Conversion Rate Type |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `c_conversiontype_uu` | C_ConversionType_UU | character varying(36) |  |  | C_ConversionType_UU; default `NULL::character varying` |

key is given for 1 of 13 rows only: `c_conversiontype_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_conversiontype.c_conversiontype_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_banktransfer.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CONVERSION_RATE](../../../source/data-model/c/c_conversion_rate.md) | c_conversion_rate.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_INVOICEBATCH](../../../source/data-model/c/c_invoicebatch.md) | c_invoicebatch.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| `I_CONVERSION_RATE` | i_conversion_rate.c_conversiontype_id → c_conversiontype.c_conversiontype_id | SET NULL |
| `I_GLJOURNAL` | i_gljournal.c_conversiontype_id → c_conversiontype.c_conversiontype_id | SET NULL |
| [M_DISCOUNTSCHEMALINE](../../../source/data-model/m/m_discountschemaline.md) | m_discountschemaline.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| `T_INVOICEGL` | t_invoicegl.c_conversiontypereval_id → c_conversiontype.c_conversiontype_id | CASCADE |

```mermaid
erDiagram
  C_CONVERSIONTYPE ||--o{ A_ASSET_ADDITION : ""
  C_CONVERSIONTYPE ||--o{ C_BANKTRANSFER : ""
  C_CONVERSIONTYPE ||--o{ C_CONVERSION_RATE : ""
  C_CONVERSIONTYPE ||--o{ C_INVOICE : ""
  C_CONVERSIONTYPE ||--o{ C_INVOICEBATCH : ""
  C_CONVERSIONTYPE ||--o{ C_ORDER : ""
  C_CONVERSIONTYPE ||--o{ C_PAYMENT : ""
  C_CONVERSIONTYPE ||--o{ C_PAYMENTTRANSACTION : ""
  C_CONVERSIONTYPE ||--o{ GL_JOURNAL : ""
  C_CONVERSIONTYPE ||--o{ GL_JOURNALLINE : ""
  C_CONVERSIONTYPE ||--o{ I_CONVERSION_RATE : ""
  C_CONVERSIONTYPE ||--o{ I_GLJOURNAL : ""
  C_CONVERSIONTYPE ||--o{ M_DISCOUNTSCHEMALINE : ""
  C_CONVERSIONTYPE ||--o{ M_INVENTORY : ""
  C_CONVERSIONTYPE ||--o{ T_INVOICEGL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| routine | [currencyRate](../../../source/logic/currencyrate.md) | read |

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_CONVERSIONTYPE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_conversiontype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
