---
title: "C_ACCTSCHEMA_ELEMENT"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.18b1f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ACCTSCHEMA_ELEMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema_Element`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_acctschema_element_id` | numeric(10,0) | PK | yes | Acct.Schema Element |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `elementtype` | character(2) |  | yes | Type |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `c_element_id` | numeric(10,0) |  |  | Element | [C_ELEMENT](../../../source/data-model/c/c_element.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ismandatory` | character(1) |  | yes | Mandatory |  |  |  |
| `isbalanced` | character(1) |  | yes | Balanced |  |  |  |
| `org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `c_elementvalue_id` | numeric(10,0) |  |  | Account Element | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `c_acctschema_element_uu` | character varying(36) |  |  | C_AcctSchema_Element_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_acctschema_element.c_acctschema_element_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema_element.c_acctschema_element_isbalanced_check` | `isbalanced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema_element.c_acctschema_element_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_acctschema_element.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | c_acctschema_element.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_acctschema_element.org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctschema_element.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_acctschema_element.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_acctschema_element.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_acctschema_element.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ELEMENT](../../../source/data-model/c/c_element.md) | c_acctschema_element.c_element_id → c_element.c_element_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_acctschema_element.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_acctschema_element.c_location_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_acctschema_element.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | c_acctschema_element.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_acctschema_element.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  AD_COLUMN ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  AD_ORG ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ACTIVITY ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_BPARTNER ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_CAMPAIGN ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ELEMENT ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ELEMENTVALUE ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_LOCATION ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_PROJECT ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_SALESREGION ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  M_PRODUCT ||--o{ C_ACCTSCHEMA_ELEMENT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 9 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, insert, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |

## Schema history

74 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | A_Asset_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Charge_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_Warehouse_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.AD_Column2_ID` | unexplained |
| `model_column_missing` | `columns.A_Asset_ID` | unexplained |
| `model_column_missing` | `columns.C_Charge_ID` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `mandatory_but_nullable` | `columns.C_Element_ID.nullable` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` | unexplained |
| `model_column_missing` | `columns.M_Warehouse_ID` | unexplained |
| `mandatory_but_nullable` | `columns.Org_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_acctschema_element.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
