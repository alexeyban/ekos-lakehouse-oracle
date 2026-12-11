---
title: "C_CONVERSIONTYPE"
order: 60
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.259bee
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_CONVERSIONTYPE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ConversionType`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_conversiontype_id` | numeric(10,0) | PK | yes | Currency Type |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `c_conversiontype_uu` | character varying(36) |  |  | C_ConversionType_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | [currencyRate](../../../source/logic/currencyrate.md) | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_conversiontype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
