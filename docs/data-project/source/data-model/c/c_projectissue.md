---
title: "C_PROJECTISSUE"
order: 139
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a4a5f3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PROJECTISSUE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ProjectIssue`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_projectissue_id` | numeric(10,0) | PK | yes | Project Issue |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_project_id` | numeric(10,0) |  | yes | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_locator_id` | numeric(10,0) |  | yes | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `movementqty` | numeric |  | yes | Movement Quantity |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `movementdate` | timestamp without time zone |  | yes | Movement Date |  |  |  |
| `s_timeexpenseline_id` | numeric(10,0) |  |  | Expense Line | [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `c_projectissue_uu` | character varying(36) |  |  | C_ProjectIssue_UU |  |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_projectissue.c_projectissue_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_projectissue.c_projectissue_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_projectissue.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.reversal_id → c_projectissue.c_projectissue_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | c_projectissue.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | c_projectissue.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | c_projectissue.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_projectissue.m_product_id → m_product.m_product_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | c_projectissue.s_timeexpenseline_id → s_timeexpenseline.s_timeexpenseline_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.reversal_id → c_projectissue.c_projectissue_id | NO ACTION |
| [C_PROJECTISSUEMA](../../../source/data-model/c/c_projectissuema.md) | c_projectissuema.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.c_projectissue_id → c_projectissue.c_projectissue_id | CASCADE |

```mermaid
erDiagram
  C_PROJECT ||--o{ C_PROJECTISSUE : ""
  C_PROJECTISSUE ||--o{ C_PROJECTISSUE : ""
  C_PROJECTISSUE ||--o{ C_PROJECTISSUEMA : ""
  C_PROJECTISSUE ||--o{ C_PROJECTLINE : ""
  C_PROJECTISSUE ||--o{ M_COSTDETAIL : ""
  C_PROJECTISSUE ||--o{ M_TRANSACTION : ""
  C_PROJECTISSUE ||--o{ T_TRANSACTION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_PROJECTISSUE : ""
  M_INOUTLINE ||--o{ C_PROJECTISSUE : ""
  M_LOCATOR ||--o{ C_PROJECTISSUE : ""
  M_PRODUCT ||--o{ C_PROJECTISSUE : ""
  S_TIMEEXPENSELINE ||--o{ C_PROJECTISSUE : ""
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
| routine | `m_transaction_v` | read |  |  |
| routine | `rv_projectlineissue` | read |  |  |
| routine | `rv_transaction` | read |  |  |
| routine | `rv_unposted` | read |  |  |

## Schema history

34 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-08-17T20:01 | i8.2z | `add_column` | DocStatus | IDEMPIERE-3494 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_projectissue.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
