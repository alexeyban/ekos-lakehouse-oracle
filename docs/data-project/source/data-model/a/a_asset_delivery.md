---
title: "A_ASSET_DELIVERY"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.971bbb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_DELIVERY

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Delivery`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_delivery_id` | numeric(10,0) | PK | yes | Asset Delivery |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `movementdate` | timestamp without time zone |  | yes | Movement Date |  |  |  |
| `serno` | character varying(40) |  |  | Serial No |  |  |  |
| `lot` | character varying(40) |  |  | Lot No |  |  |  |
| `versionno` | character varying(20) |  |  | Version No |  |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `email` | character varying(60) |  |  | EMail Address |  |  |  |
| `messageid` | character varying(120) |  |  | Message ID |  |  |  |
| `deliveryconfirmation` | character varying(120) |  |  | Delivery Confirmation |  |  |  |
| `url` | character varying(120) |  |  | URL |  |  |  |
| `remote_addr` | character varying(60) |  |  | Remote Addr |  |  |  |
| `remote_host` | character varying(60) |  |  | Remote Host |  |  |  |
| `referrer` | character varying(255) |  |  | Referrer |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_productdownload_id` | numeric(10,0) |  |  | Product Download | [M_PRODUCTDOWNLOAD](../../../source/data-model/m/m_productdownload.md) |  |  |
| `a_asset_delivery_uu` | character varying(36) |  |  | A_Asset_Delivery_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_delivery.a_asset_delivery_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | a_asset_delivery.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_delivery.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | a_asset_delivery.m_inoutline_id → m_inoutline.m_inoutline_id | CASCADE |
| [M_PRODUCTDOWNLOAD](../../../source/data-model/m/m_productdownload.md) | a_asset_delivery.m_productdownload_id → m_productdownload.m_productdownload_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ A_ASSET_DELIVERY : ""
  A_ASSET ||--o{ A_ASSET_DELIVERY : ""
  M_INOUTLINE ||--o{ A_ASSET_DELIVERY : ""
  M_PRODUCTDOWNLOAD ||--o{ A_ASSET_DELIVERY : ""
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
| routine | `rv_asset_customer` | read |  |  |
| routine | `rv_asset_delivery` | read |  |  |
| routine | `rv_asset_summonth` | read |  |  |

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | REMOTE_ADDR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | URL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.a_asset_delivery.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
