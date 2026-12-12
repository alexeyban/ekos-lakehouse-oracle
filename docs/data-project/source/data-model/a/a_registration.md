---
title: "A_REGISTRATION"
order: 39
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c836e7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_REGISTRATION

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Registration`, access level 3 - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_registration_id` | Registration | numeric(10,0) | PK | yes |  | User Asset Registration |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | Asset used internally or by customers |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `isregistered` | Registered | character(1) |  | yes | `Y` yes, `N` no | The application is registered.; default `'N'::bpchar` |
| `isinproduction` | In Production | character(1) |  | yes | `Y` yes, `N` no | The system is in production; default `'N'::bpchar` |
| `isallowpublish` | Allowed to be Published | character(1) |  | yes | `Y` yes, `N` no | You allow to publish the information, not just statistical summary info; default `'Y'::bpchar` |
| `remote_host` | Remote Host | character varying(120) |  |  |  | Remote host Info |
| `remote_addr` | Remote Addr | character varying(60) |  |  |  | Remote Address |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `assetservicedate` | In Service Date | timestamp without time zone |  |  |  | Date when Asset was put into service |
| `note` | Note | character varying(2000) |  |  |  | Optional additional user defined information |
| `a_registration_uu` | A_Registration_UU | character varying(36) |  |  |  | A_Registration_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `a_registration.a_registration_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_registration.a_registration_isallowpublish_check` | `isallowpublish = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_registration.a_registration_isinproduction_check` | `isinproduction = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_registration.a_registration_isregistered_check` | `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | a_registration.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_registration.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | a_registration.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | a_registration.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_REGISTRATIONVALUE](../../../source/data-model/a/a_registrationvalue.md) | a_registrationvalue.a_registration_id → a_registration.a_registration_id | CASCADE |

```mermaid
erDiagram
  AD_USER ||--o{ A_REGISTRATION : ""
  A_ASSET ||--o{ A_REGISTRATION : ""
  A_REGISTRATION ||--o{ A_REGISTRATIONVALUE : ""
  C_BPARTNER ||--o{ A_REGISTRATION : ""
  M_PRODUCT ||--o{ A_REGISTRATION : ""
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

## Schema history

33 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AssetServiceDate.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_registration.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
