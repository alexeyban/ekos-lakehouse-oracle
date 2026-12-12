---
title: "C_BP_SHIPPINGACCT"
order: 35
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.96d5f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BP_SHIPPINGACCT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_ShippingAcct`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `c_bp_shippingacct_id` | Business Partner Shipping Account | numeric(10,0) | PK | yes | Business Partner Shipping Account |
| `c_bp_shippingacct_uu` | C_BP_ShippingAcct_UU | character varying(36) |  |  | C_BP_ShippingAcct_UU; default `NULL::character varying` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  | Identifies the (ship to) address for this Business Partner; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `dutiesshipperaccount` | Duties Shipper Account | character varying(40) |  |  | Duties Shipper Account; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `m_shippingprocessor_id` | Shipping Processor | numeric(10,0) | → [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) |  | Shipping Processor; default `NULL::numeric` |
| `shipperaccount` | Shipper Account Number | character varying(40) |  |  | Shipper Account Number; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `shippermeter` | Shipper Meter | character varying(255) |  |  | Shipper Meter; default `NULL::character varying` |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_bp_shippingacct.c_bp_shippingacct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bp_shippingacct.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_bp_shippingacct.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) | c_bp_shippingacct.m_shippingprocessor_id → m_shippingprocessor.m_shippingprocessor_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.c_bp_shippingacct_id → c_bp_shippingacct.c_bp_shippingacct_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.c_bp_shippingacct_id → c_bp_shippingacct.c_bp_shippingacct_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ C_BP_SHIPPINGACCT : ""
  C_BPARTNER_LOCATION ||--o{ C_BP_SHIPPINGACCT : ""
  C_BP_SHIPPINGACCT ||--o{ M_PACKAGE : ""
  C_BP_SHIPPINGACCT ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPINGPROCESSOR ||--o{ C_BP_SHIPPINGACCT : ""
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

34 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SHIPPERACCOUNT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_BP_SHIPPINGACCT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SHIPPERMETER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DUTIESSHIPPERACCOUNT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bp_shippingacct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
