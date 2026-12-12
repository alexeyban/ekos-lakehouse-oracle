---
title: "C_ADDRESSVALIDATIONCFG"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.051ea5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ADDRESSVALIDATIONCFG

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AddressValidationCfg`, access level 6 - System - Client.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `addressvalidationclass` | Address Validation Class | character varying(100) |  |  | Address Validation Class; ⚠️ may hold personal data (postal address) |
| `c_addressvalidationcfg_id` | Address Validation Configuration | numeric(10,0) | PK | yes | Address Validation Configuration; ⚠️ may hold personal data (postal address) |
| `c_addressvalidationcfg_uu` | C_AddressValidationCfg_UU | character varying(36) |  |  | C_AddressValidationCfg_UU; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `hostaddress` | Host Address | character varying(60) |  | yes | Host Address URL or DNS; ⚠️ may hold personal data (postal address) |
| `hostport` | Host port | numeric(10,0) |  | yes | Host Communication Port |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `proxyaddress` | Proxy address | character varying(60) |  |  | Address of your proxy server; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `proxylogon` | Proxy logon | character varying(60) |  |  | Logon of your proxy server; default `NULL::character varying` |
| `proxypassword` | Proxy password | character varying(60) |  |  | Password of your proxy server; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `proxyport` | Proxy port | numeric(10,0) |  |  | Port of your proxy server; default `NULL::numeric` |
| `servicepath` | Service Path | character varying(60) |  |  | Service Path; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 19 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_addressvalidationcfg.c_addressvalidationcfg_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_addressvalidationcfg.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_addressvalidationcfg.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_addressvalidationcfg.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_addressvalidation.C_AddressValidationCfg_ID → c_addressvalidationcfg.c_addressvalidationcfg_id |  |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_addressvalidation.c_addressvalidationcfg_id → c_addressvalidationcfg.c_addressvalidationcfg_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_ADDRESSVALIDATIONCFG : ""
  AD_ORG ||--o{ C_ADDRESSVALIDATIONCFG : ""
  AD_USER ||--o{ C_ADDRESSVALIDATIONCFG : ""
  C_ADDRESSVALIDATIONCFG ||--o{ C_ADDRESSVALIDATION : ""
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

67 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `modify_column` | HOSTADDRESS |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_9_tmp |
| 2020-08-04T01:00 | `modify_column` | HOSTADDRESS |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | C_ADDRESSVALIDATIONCFG_UU |
| 2020-08-04T01:00 | `add_column` | tmp_col_6_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | PROXYPASSWORD |
| 2020-08-04T01:00 | `modify_column` | SERVICEPATH |
| 2020-08-04T01:00 | `modify_column` | PROXYADDRESS |
| 2020-08-04T01:00 | `add_column` | tmp_col_1_tmp |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_addressvalidationcfg.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
