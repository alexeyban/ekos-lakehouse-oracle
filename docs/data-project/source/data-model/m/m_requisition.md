---
title: "M_REQUISITION"
order: 97
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ef6ac1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_REQUISITION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Requisition`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_requisition_id` | numeric(10,0) | PK | yes | Requisition |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `m_pricelist_id` | numeric(10,0) |  | yes | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `priorityrule` | character(1) |  | yes | Priority |  |  |  |
| `daterequired` | timestamp without time zone |  | yes | Date Required |  |  |  |
| `totallines` | numeric |  | yes | Total Lines |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `datedoc` | timestamp without time zone |  | yes | Document Date |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `m_requisition_uu` | character varying(36) |  |  | M_Requisition_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_requisition.m_requisition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_requisition.m_requisition_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_requisition.m_requisition_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_requisition.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_requisition.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | m_requisition.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_requisition.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_requisitionline.m_requisition_id → m_requisition.m_requisition_id | CASCADE |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.m_requisition_id → m_requisition.m_requisition_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ M_REQUISITION : ""
  C_DOCTYPE ||--o{ M_REQUISITION : ""
  M_PRICELIST ||--o{ M_REQUISITION : ""
  M_REQUISITION ||--o{ M_REQUISITIONLINE : ""
  M_REQUISITION ||--o{ PP_MRP : ""
  M_WAREHOUSE ||--o{ M_REQUISITION : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | [documentNo](../../../source/logic/documentno.md) | read |  |  |
| routine | `rv_m_requisition` | read |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_REQUISITION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_requisition.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
