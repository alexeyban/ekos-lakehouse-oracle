---
title: "AD_USERBPACCESS"
order: 212
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.cb3413
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERBPACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserBPAccess`, access level 2 - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_userbpaccess_id` | User BP Access | numeric(10,0) | PK | yes |  | User/contact access to Business Partner information and resources |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact |
| `bpaccesstype` | Access Type | character(1) |  | yes | `A` Assets, Download, `B` Business Documents, `R` Requests | Type of Access of the user/contact to Business Partner information and resources |
| `r_requesttype_id` | Request Type | numeric(10,0) | → [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  |  | Type of request (e.g. Inquiry, Complaint, ..) |
| `docbasetype` | Document Base Type | character varying(10) |  |  | `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, [29 more](#codes) | Logical type of document |
| `ad_userbpaccess_uu` | AD_UserBPAccess_UU | character varying(36) |  |  |  | AD_UserBPAccess_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_userbpaccess.ad_userbpaccess_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_userbpaccess.ad_user_id → ad_user.ad_user_id | CASCADE |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | ad_userbpaccess.r_requesttype_id → r_requesttype.r_requesttype_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ AD_USERBPACCESS : ""
  R_REQUESTTYPE ||--o{ AD_USERBPACCESS : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label where one is recorded. No value is read from a row.

| column | value | meaning |
|---|---|---|
| `bpaccesstype` | `A` | Assets, Download |
| `bpaccesstype` | `B` | Business Documents |
| `bpaccesstype` | `R` | Requests |
| `docbasetype` | `APC` | AP Credit Memo |
| `docbasetype` | `API` | AP Invoice |
| `docbasetype` | `APP` | AP Payment |
| `docbasetype` | `ARC` | AR Credit Memo |
| `docbasetype` | `ARF` | AR Pro Forma Invoice |
| `docbasetype` | `ARI` | AR Invoice |
| `docbasetype` | `ARR` | AR Receipt |
| `docbasetype` | `CMA` | Payment Allocation |
| `docbasetype` | `CMB` | Bank Statement |
| `docbasetype` | `CMC` | Cash Journal |
| `docbasetype` | `DOO` | Distribution Order |
| `docbasetype` | `FAA` | Fixed Assets Addition |
| `docbasetype` | `FAD` | Fixed Assets Disposal |
| `docbasetype` | `FDP` | Fixed Assets Depreciation |
| `docbasetype` | `GLD` | GL Document |
| `docbasetype` | `GLJ` | GL Journal |
| `docbasetype` | `HRP` | Payroll |
| `docbasetype` | `MCC` | Manufacturing Cost Collector |
| `docbasetype` | `MMI` | Material Physical Inventory |
| `docbasetype` | `MMM` | Material Movement |
| `docbasetype` | `MMP` | Material Production |
| `docbasetype` | `MMR` | Material Receipt |
| `docbasetype` | `MMS` | Material Delivery |
| `docbasetype` | `MOF` | Maintenance Order |
| `docbasetype` | `MOP` | Manufacturing Order |
| `docbasetype` | `MQO` | Quality Order |
| `docbasetype` | `MXI` | Match Invoice |
| `docbasetype` | `MXP` | Match PO |
| `docbasetype` | `PJI` | Project Issue |
| `docbasetype` | `POO` | Purchase Order |
| `docbasetype` | `POR` | Purchase Requisition |
| `docbasetype` | `SOO` | Sales Order |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

11 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-26T18:37 | iD10 | `modify_column` | DocBaseType | IDEMPIERE-4550 |
| 2022-03-26T18:37 | iD10 | `modify_column` | DocBaseType | IDEMPIERE-4550 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_USERBPACCESS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userbpaccess.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
