---
title: "AD_INFORELATED"
order: 66
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.131b89
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_INFORELATED

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoRelated`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_inforelated_id` | numeric(10,0) | PK | yes | Info Related |  |  |  |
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
| `ad_infowindow_id` | numeric(10,0) |  | yes | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `relatedinfo_id` | numeric(10,0) |  | yes | Related Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `relatedcolumn_id` | numeric(10,0) |  | yes | Related Info Column | [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) |  |  |
| `ad_inforelated_uu` | character varying(36) |  |  | AD_InfoRelated_UU |  |  |  |
| `parentrelatedcolumn_id` | numeric(10,0) |  |  | Parent Related Column | [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_inforelated.ad_inforelated_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_inforelated.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_inforelated.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_inforelated.parentrelatedcolumn_id → ad_infocolumn.ad_infocolumn_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_inforelated.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_inforelated.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_inforelated.createdby → ad_user.ad_user_id | NO ACTION |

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-10-15T09:40 | i7.1z | `add_column` | DisplayLogic | IDEMPIERE-4459 |
| 2020-10-15T09:40 | i7.1z | `add_column` | DisplayLogic | IDEMPIERE-4459 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_INFORELATED_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_inforelated.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
