---
title: "AD_REGISTRATION"
order: 143
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.66827f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_REGISTRATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Registration`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_registration_id` | numeric(10,0) | PK | yes | System Registration |  |  |  |
| `ad_client_id` | numeric(10,0) | PK | yes | Tenant |  |  |  |
| `ad_system_id` | numeric(10,0) | PK | yes | System | [AD_SYSTEM](../../../source/data-model/ad/ad_system.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isregistered` | character(1) |  | yes | Registered |  |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `isinproduction` | character(1) |  | yes | In Production |  |  |  |
| `startproductiondate` | timestamp without time zone |  |  | Start Implementation/Production |  |  |  |
| `isallowpublish` | character(1) |  | yes | Allowed to be Published |  |  |  |
| `isallowstatistics` | character(1) |  | yes | Maintain Statistics |  |  |  |
| `platforminfo` | character varying(255) |  |  | Platform Info |  |  |  |
| `industryinfo` | character varying(255) |  |  | Industry Info |  |  |  |
| `salesvolume` | numeric(10,0) |  |  | Sales Volume in 1.000 |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `numberemployees` | numeric(10,0) |  |  | Employees |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `remote_host` | character varying(120) |  |  | Remote Host |  |  |  |
| `remote_addr` | character varying(60) |  |  | Remote Addr |  |  |  |
| `ad_registration_uu` | character varying(36) |  |  | AD_Registration_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_registration.ad_registration_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isallowpublish_check` | `isallowpublish = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isallowstatistics_check` | `isallowstatistics = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isinproduction_check` | `isinproduction = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isregistered_check` | `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SYSTEM](../../../source/data-model/ad/ad_system.md) | ad_registration.ad_system_id, ad_client_id → ad_system.ad_system_id, ad_client_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | ad_registration.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | ad_registration.c_location_id → c_location.c_location_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_SYSTEM ||--o{ AD_REGISTRATION : ""
  C_CURRENCY ||--o{ AD_REGISTRATION : ""
  C_LOCATION ||--o{ AD_REGISTRATION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | INDUSTRYINFO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_registration.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
