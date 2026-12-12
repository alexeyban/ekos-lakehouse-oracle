---
title: "AD_INFORELATED"
order: 66
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dc1ec7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_INFORELATED

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoRelated`, access level 4 - System.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_inforelated_id` | Info Related | numeric(10,0) | PK | yes | Info Related |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | yes | Info and search/select Window |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first |
| `relatedinfo_id` | Related Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) (code) | yes | Related Info Window; default `(0)::numeric` |
| `relatedcolumn_id` | Related Info Column | numeric(10,0) | → [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) (code) | yes | Related Info Column; default `(0)::numeric` |
| `ad_inforelated_uu` | AD_InfoRelated_UU | character varying(36) |  |  | AD_InfoRelated_UU; default `NULL::character varying` |
| `parentrelatedcolumn_id` | Parent Related Column | numeric(10,0) | → [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) |  | column in parent info window, link with column in this relate info; default `NULL::numeric` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `displaylogic` | Display Logic | character varying(2000) |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |

values is given for 1 of 19 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_inforelated.ad_inforelated_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_inforelated.ad_client_id → ad_client.ad_client_id |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_inforelated.entitytype → ad_entitytype.entitytype |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_inforelated.parentrelatedcolumn_id → ad_infocolumn.ad_infocolumn_id |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_inforelated.ad_infowindow_id → ad_infowindow.ad_infowindow_id |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_inforelated.ad_org_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_inforelated.createdby → ad_user.ad_user_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USERDEF_INFO_RELATED](../../../source/data-model/ad/ad_userdef_info_related.md) | ad_userdef_info_related.ad_inforelated_id → ad_inforelated.ad_inforelated_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_INFORELATED : ""
  AD_ENTITYTYPE ||--o{ AD_INFORELATED : ""
  AD_INFOCOLUMN ||--o{ AD_INFORELATED : ""
  AD_INFORELATED ||--o{ AD_USERDEF_INFO_RELATED : ""
  AD_INFOWINDOW ||--o{ AD_INFORELATED : ""
  AD_ORG ||--o{ AD_INFORELATED : ""
  AD_USER ||--o{ AD_INFORELATED : ""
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
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

77 change(s); the latest:

release: i7.1z (all 15 rows).

| applied | operation | column | tickets |
|---|---|---|---|
| 2020-10-15T09:40 | `add_column` | DisplayLogic | IDEMPIERE-4459 |
| 2020-10-15T09:40 | `add_column` | DisplayLogic | IDEMPIERE-4459 |
| 2020-08-04T01:00 | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `modify_column` | AD_INFORELATED_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_inforelated.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
