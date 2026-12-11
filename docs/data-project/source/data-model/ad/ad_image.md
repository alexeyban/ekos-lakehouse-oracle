---
title: "AD_IMAGE"
order: 56
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.234f8b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_IMAGE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Image`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_image_id` | numeric(10,0) | PK | yes | Image |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `imageurl` | character varying(120) |  |  | Image URL |  |  |  |
| `binarydata` | bytea |  |  | Binary Data |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_image_uu` | character varying(36) |  |  | AD_Image_UU |  |  |  |
| `ad_storageprovider_id` | numeric(10,0) |  |  | Storage Provider | [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.logo_id → ad_image.ad_image_id | NO ACTION |
| [AD_COLOR](../../../source/data-model/ad/ad_color.md) | ad_color.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_DESKTOP](../../../source/data-model/ad/ad_desktop.md) | ad_desktop.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.logo_id → ad_image.ad_image_id | NO ACTION |
| [AD_PRINTTABLEFORMAT](../../../source/data-model/ad/ad_printtableformat.md) | ad_printtableformat.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_window.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_workbench.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [CM_MEDIA](../../../source/data-model/cm/cm_media.md) | cm_media.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.logo_id → ad_image.ad_image_id | NO ACTION |
| [C_POSKEY](../../../source/data-model/c/c_poskey.md) | c_poskey.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_image_id → ad_image.ad_image_id | NO ACTION |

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

## Notes

<!-- ekos:manual id="table.ad_image.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
