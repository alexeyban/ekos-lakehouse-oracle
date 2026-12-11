---
title: "AD_REF_TABLE"
order: 142
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.38f83f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_REF_TABLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Ref_Table`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_reference_id` | numeric(10,0) | PK | yes | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_key` | numeric(10,0) |  | yes | Key column |  |  |  |
| `ad_display` | numeric(10,0) |  | yes | Display column |  |  |  |
| `isvaluedisplayed` | character(1) |  | yes | Display Value |  |  |  |
| `whereclause` | character varying(2000) |  |  | Sql WHERE |  |  |  |
| `orderbyclause` | character varying(2000) |  |  | Sql ORDER BY |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_ref_table_uu` | character varying(36) |  |  | AD_Ref_Table_UU |  |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_ref_table.ad_ref_table_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_ref_table.ad_ref_table_isvaluedisplayed_check` | `isvaluedisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_ref_table.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_ref_table.ad_display → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_ref_table.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_ref_table.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_ref_table.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_ref_table.ad_reference_id → ad_reference.ad_reference_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_ref_table.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_ref_table.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_REF_TABLE : ""
  AD_COLUMN ||--o{ AD_REF_TABLE : ""
  AD_ENTITYTYPE ||--o{ AD_REF_TABLE : ""
  AD_INFOWINDOW ||--o{ AD_REF_TABLE : ""
  AD_ORG ||--o{ AD_REF_TABLE : ""
  AD_REFERENCE ||--o{ AD_REF_TABLE : ""
  AD_TABLE ||--o{ AD_REF_TABLE : ""
  AD_WINDOW ||--o{ AD_REF_TABLE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.idempiere.webservices` | read |  |  |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-06-06T06:55 | iD13 | `add_column` | IsDisplayIdentifier | IDEMPIERE-6163 |
| 2024-06-06T06:55 | iD13 | `add_column` | DisplaySQL | IDEMPIERE-6163 |
| 2024-06-06T06:55 | iD13 | `add_column` | IsDisplayIdentifier | IDEMPIERE-6163 |
| 2024-06-06T06:55 | iD13 | `add_column` | DisplaySQL | IDEMPIERE-6163 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.DisplaySQL` | unexplained |
| `model_column_missing` | `columns.IsDisplayIdentifier` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_ref_table.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
