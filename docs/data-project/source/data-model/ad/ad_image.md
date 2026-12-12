---
title: "AD_IMAGE"
order: 56
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.97c281
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_IMAGE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Image`, access level 6 - System - Client.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_image_id` | Image | numeric(10,0) | PK | yes | Image or Icon |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `imageurl` | Image URL | character varying(120) |  |  | URL of  image |
| `binarydata` | Binary Data | bytea |  |  | Binary Data |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `ad_image_uu` | AD_Image_UU | character varying(36) |  |  | AD_Image_UU; default `NULL::character varying` |
| `ad_storageprovider_id` | Storage Provider | numeric(10,0) | → [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  | Storage Provider; default `NULL::numeric` |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_image.ad_image_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_image.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) | ad_image.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |

**Declared — referenced by**

on delete: NO ACTION (all 14 rows).

| table | columns |
|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.logo_id → ad_image.ad_image_id |
| [AD_COLOR](../../../source/data-model/ad/ad_color.md) | ad_color.ad_image_id → ad_image.ad_image_id |
| [AD_DESKTOP](../../../source/data-model/ad/ad_desktop.md) | ad_desktop.ad_image_id → ad_image.ad_image_id |
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.logo_id → ad_image.ad_image_id |
| [AD_PRINTTABLEFORMAT](../../../source/data-model/ad/ad_printtableformat.md) | ad_printtableformat.ad_image_id → ad_image.ad_image_id |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_image_id → ad_image.ad_image_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.ad_image_id → ad_image.ad_image_id |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_image_id → ad_image.ad_image_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_window.ad_image_id → ad_image.ad_image_id |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_workbench.ad_image_id → ad_image.ad_image_id |
| [CM_MEDIA](../../../source/data-model/cm/cm_media.md) | cm_media.ad_image_id → ad_image.ad_image_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.logo_id → ad_image.ad_image_id |
| [C_POSKEY](../../../source/data-model/c/c_poskey.md) | c_poskey.ad_image_id → ad_image.ad_image_id |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_image_id → ad_image.ad_image_id |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_IMAGE : ""
  AD_IMAGE ||--o{ AD_CLIENTINFO : ""
  AD_IMAGE ||--o{ AD_COLOR : ""
  AD_IMAGE ||--o{ AD_DESKTOP : ""
  AD_IMAGE ||--o{ AD_ORGINFO : ""
  AD_IMAGE ||--o{ AD_PRINTTABLEFORMAT : ""
  AD_IMAGE ||--o{ AD_TAB : ""
  AD_IMAGE ||--o{ AD_USER : ""
  AD_IMAGE ||--o{ AD_WF_NODE : ""
  AD_IMAGE ||--o{ AD_WINDOW : ""
  AD_IMAGE ||--o{ AD_WORKBENCH : ""
  AD_IMAGE ||--o{ CM_MEDIA : ""
  AD_IMAGE ||--o{ C_BPARTNER : ""
  AD_IMAGE ||--o{ C_POSKEY : ""
  AD_IMAGE ||--o{ PP_ORDER_NODE : ""
  AD_STORAGEPROVIDER ||--o{ AD_IMAGE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-04-16T22:11 | i8.2 | `add_column` | AD_StorageProvider_ID | IDEMPIERE-4762 |
| 2021-04-16T22:11 | i8.2 | `add_column` | AD_StorageProvider_ID | IDEMPIERE-4762 |
| 2021-04-16T22:11 | i8.2 | `add_constraint` |  | IDEMPIERE-4762 |
| 2021-04-16T22:11 | i8.2 | `add_constraint` |  | IDEMPIERE-4762 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IMAGEURL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_image.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
