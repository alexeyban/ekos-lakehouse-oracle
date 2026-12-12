---
title: "C_ACCTSCHEMA_ELEMENT"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.129d22
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ACCTSCHEMA_ELEMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema_Element`, access level 2 - Client.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_acctschema_element_id` | Acct.Schema Element | numeric(10,0) | PK | yes |  | Acct.Schema Element |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes |  | Rules for accounting |
| `elementtype` | Type | character(2) |  | yes | `AC` Account, `AI` Attribute Set Instance, `AS` Asset, [24 more](#codes) | Element Type (account or user defined) |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `c_element_id` | Element | numeric(10,0) | → [C_ELEMENT](../../../source/data-model/c/c_element.md) |  |  | Accounting Element |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ismandatory` | Mandatory | character(1) |  | yes | `Y` yes, `N` no | Data entry is required in this column; default `'N'::bpchar` |
| `isbalanced` | Balanced | character(1) |  | yes | `Y` yes, `N` no | Balanced; default `'N'::bpchar` |
| `org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Organizational entity within tenant |
| `c_elementvalue_id` | Account Element | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account Element |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `c_acctschema_element_uu` | C_AcctSchema_Element_UU | character varying(36) |  |  |  | C_AcctSchema_Element_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ELEMENTTYPE` | `AC` | Account |
| `ELEMENTTYPE` | `AI` | Attribute Set Instance |
| `ELEMENTTYPE` | `AS` | Asset |
| `ELEMENTTYPE` | `AY` | Activity |
| `ELEMENTTYPE` | `BP` | BPartner |
| `ELEMENTTYPE` | `CC` | Cost Center |
| `ELEMENTTYPE` | `CH` | Charge |
| `ELEMENTTYPE` | `DP` | Department |
| `ELEMENTTYPE` | `EP` | Employee |
| `ELEMENTTYPE` | `F1` | Custom Field 1 |
| `ELEMENTTYPE` | `F2` | Custom Field 2 |
| `ELEMENTTYPE` | `F3` | Custom Field 3 |
| `ELEMENTTYPE` | `F4` | Custom Field 4 |
| `ELEMENTTYPE` | `LF` | Location From |
| `ELEMENTTYPE` | `LT` | Location To |
| `ELEMENTTYPE` | `MC` | Campaign |
| `ELEMENTTYPE` | `OO` | Organization |
| `ELEMENTTYPE` | `OT` | Org Trx |
| `ELEMENTTYPE` | `PJ` | Project |
| `ELEMENTTYPE` | `PR` | Product |
| `ELEMENTTYPE` | `SA` | Sub Account |
| `ELEMENTTYPE` | `SR` | Sales Region |
| `ELEMENTTYPE` | `U1` | User Element List 1 |
| `ELEMENTTYPE` | `U2` | User Element List 2 |
| `ELEMENTTYPE` | `WH` | Warehouse |
| `ELEMENTTYPE` | `X1` | User Column 1 |
| `ELEMENTTYPE` | `X2` | User Column 2 |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 9 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, insert, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |

## Schema history

74 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-5598 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-05-14T13:59 | `add_column` | A_Asset_ID |
| 2024-05-14T13:59 | `modify_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `modify_column` | C_CostCenter_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_CostCenter_ID |
| 2024-05-14T13:59 | `add_column` | C_Charge_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `add_column` | M_Warehouse_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |

## Open conflicts

explanation: unexplained (all 10 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.AD_Column2_ID` |
| `model_column_missing` | `columns.A_Asset_ID` |
| `model_column_missing` | `columns.C_Charge_ID` |
| `model_column_missing` | `columns.C_CostCenter_ID` |
| `model_column_missing` | `columns.C_Department_ID` |
| `mandatory_but_nullable` | `columns.C_Element_ID.nullable` |
| `model_column_missing` | `columns.C_Employee_ID` |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| `model_column_missing` | `columns.M_Warehouse_ID` |
| `mandatory_but_nullable` | `columns.Org_ID.nullable` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_acctschema_element.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
