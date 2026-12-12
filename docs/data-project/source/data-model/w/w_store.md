---
title: "W_STORE"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.cb6f2a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# W_STORE

Area [W](../../../source/data-model/w/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

43 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `w_store_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `name` | character varying(60) |  | yes |  |
| `description` | character varying(255) |  |  |  |
| `help` | character varying(2000) |  |  |  |
| `wstoreemail` | character varying(60) |  |  | ⚠️ may hold personal data (email) |
| `wstoreuser` | character varying(60) |  |  |  |
| `wstoreuserpw` | character varying(20) |  |  |  |
| `webinfo` | character varying(2000) |  |  |  |
| `webparam1` | character varying(2000) |  |  |  |
| `webparam2` | character varying(2000) |  |  |  |
| `webparam3` | character varying(2000) |  |  |  |
| `webparam4` | character varying(2000) |  |  |  |
| `webparam5` | character varying(2000) |  |  |  |
| `webparam6` | character varying(2000) |  |  |  |
| `ismenuassets` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenuorders` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenuinvoices` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenushipments` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenupayments` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenurfqs` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenurequests` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenuinterests` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenuregistrations` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismenucontact` | character(1) |  | yes | default `'Y'::bpchar` |
| `emailheader` | character varying(2000) |  |  | ⚠️ may hold personal data (email) |
| `emailfooter` | character varying(2000) |  |  | ⚠️ may hold personal data (email) |
| `salesrep_id` | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  |
| `m_warehouse_id` | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  |
| `m_pricelist_id` | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | yes |  |
| `webcontext` | character varying(20) |  | yes |  |
| `weborderemail` | character varying(60) |  |  | ⚠️ may hold personal data (email) |
| `c_paymentterm_id` | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `isdefault` | character(1) |  | yes | default `'N'::bpchar` |
| `url` | character varying(120) |  | yes | default `'http://localhost'::character varying` |
| `stylesheet` | character varying(60) |  |  |  |
| `w_store_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `w_store.w_store_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenuassets_check` | `ismenuassets = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenucontact_check` | `ismenucontact = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenuinterests_check` | `ismenuinterests = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenuinvoices_check` | `ismenuinvoices = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenuorders_check` | `ismenuorders = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenupayments_check` | `ismenupayments = 'Y'::bpchar OR ismenupayments = 'N'::bpchar` |
| `w_store.w_store_ismenuregistrations_check` | `ismenuregistrations = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenurequests_check` | `ismenurequests = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenurfqs_check` | `ismenurfqs = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store.w_store_ismenushipments_check` | `ismenushipments = 'Y'::bpchar OR ismenushipments = 'N'::bpchar` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | w_store.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | w_store.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | w_store.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | w_store.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | w_store.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [W_MAILMSG](../../../source/data-model/w/w_mailmsg.md) | w_mailmsg.w_store_id → w_store.w_store_id | CASCADE |
| [W_STORE_TRL](../../../source/data-model/w/w_store_trl.md) | w_store_trl.w_store_id → w_store.w_store_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ W_STORE : ""
  AD_USER ||--o{ W_STORE : ""
  C_PAYMENTTERM ||--o{ W_STORE : ""
  M_PRICELIST ||--o{ W_STORE : ""
  M_WAREHOUSE ||--o{ W_STORE : ""
  W_STORE ||--o{ W_MAILMSG : ""
  W_STORE ||--o{ W_STORE_TRL : ""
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

78 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | EMAILHEADER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | WEBCONTEXT | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.w_store.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
