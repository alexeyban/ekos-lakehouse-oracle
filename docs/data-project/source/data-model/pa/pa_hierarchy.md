---
title: "PA_HIERARCHY"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.76f5de
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_HIERARCHY

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Hierarchy`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_hierarchy_id` | numeric(10,0) | PK | yes | Reporting Hierarchy |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `ad_tree_org_id` | numeric(10,0) |  | yes | Organization Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_bpartner_id` | numeric(10,0) |  | yes | BPartner Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_project_id` | numeric(10,0) |  | yes | Project Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_salesregion_id` | numeric(10,0) |  | yes | Sales Region Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_product_id` | numeric(10,0) |  | yes | Product Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_campaign_id` | numeric(10,0) |  | yes | Campaign Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_activity_id` | numeric(10,0) |  | yes | Activity Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_account_id` | numeric(10,0) |  | yes | Account Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `pa_hierarchy_uu` | character varying(36) |  |  | PA_Hierarchy_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pa_hierarchy.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
