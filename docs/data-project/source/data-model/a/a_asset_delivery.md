---
title: "A_ASSET_DELIVERY"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9ce9a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_DELIVERY

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Delivery`, access level 3 - Client - Org.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `a_asset_delivery_id` | Asset Delivery | numeric(10,0) | PK | yes | Delivery of Asset |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes | Asset used internally or by customers |
| `movementdate` | Movement Date | timestamp without time zone |  | yes | Date a product was moved in or out of inventory |
| `serno` | Serial No | character varying(40) |  |  | Product Serial Number |
| `lot` | Lot No | character varying(40) |  |  | Lot number (alphanumeric) |
| `versionno` | Version No | character varying(20) |  |  | Version Number |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  | Line on Shipment or Receipt document |
| `email` | EMail Address | character varying(60) |  |  | Electronic Mail Address; ⚠️ may hold personal data (email) |
| `messageid` | Message ID | character varying(120) |  |  | EMail Message ID |
| `deliveryconfirmation` | Delivery Confirmation | character varying(120) |  |  | EMail Delivery confirmation |
| `url` | URL | character varying(120) |  |  | Full URL address - e.g. http://www.idempiere.org |
| `remote_addr` | Remote Addr | character varying(60) |  |  | Remote Address |
| `remote_host` | Remote Host | character varying(60) |  |  | Remote host Info |
| `referrer` | Referrer | character varying(255) |  |  | Referring web address |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `m_productdownload_id` | Product Download | numeric(10,0) | → [M_PRODUCTDOWNLOAD](../../../source/data-model/m/m_productdownload.md) |  | Product downloads |
| `a_asset_delivery_uu` | A_Asset_Delivery_UU | character varying(36) |  |  | A_Asset_Delivery_UU; default `NULL::character varying` |

values is given for 1 of 25 rows only: `isactive` (`Y` yes, `N` no).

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

| actor | name | declared |
|---|---|---|
| routine | `rv_asset_customer` | read |
| routine | `rv_asset_delivery` | read |
| routine | `rv_asset_summonth` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_delivery.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
