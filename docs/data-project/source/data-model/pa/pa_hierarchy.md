---
title: "PA_HIERARCHY"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4031b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_HIERARCHY

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Hierarchy`, access level 2 - Client.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `pa_hierarchy_id` | Reporting Hierarchy | numeric(10,0) | PK | yes | Optional Reporting Hierarchy - If not selected the default hierarchy trees are used. |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `ad_tree_org_id` | Organization Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) | yes | Trees are used for (financial) reporting and security access (via role) |
| `ad_tree_bpartner_id` | BPartner Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) | yes | Trees are used for (financial) reporting |
| `ad_tree_project_id` | Project Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) | yes | Trees are used for (financial) reporting |
| `ad_tree_salesregion_id` | Sales Region Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) | yes | Trees are used for (financial) reporting |
| `ad_tree_product_id` | Product Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) | yes | Trees are used for (financial) reporting |
| `ad_tree_campaign_id` | Campaign Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) | yes | Trees are used for (financial) reporting |
| `ad_tree_activity_id` | Activity Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) | yes | Trees are used for (financial) reporting |
| `ad_tree_account_id` | Account Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) | yes | Tree for Natural Account Tree |
| `pa_hierarchy_uu` | PA_Hierarchy_UU | character varying(36) |  |  | PA_Hierarchy_UU; default `NULL::character varying` |

values is given for 1 of 20 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `pa_hierarchy.pa_hierarchy_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | pa_hierarchy.ad_tree_account_id → ad_tree.ad_tree_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_MEASURE](../../../source/data-model/pa/pa_measure.md) | pa_measure.pa_hierarchy_id → pa_hierarchy.pa_hierarchy_id | NO ACTION |

```mermaid
erDiagram
  AD_TREE ||--o{ PA_HIERARCHY : ""
  PA_HIERARCHY ||--o{ PA_MEASURE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

32 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_hierarchy.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
