---
title: "AD_USERBPACCESS"
order: 212
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f62e45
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

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BPACCESSTYPE` | `A` | Assets, Download |
| `BPACCESSTYPE` | `B` | Business Documents |
| `BPACCESSTYPE` | `R` | Requests |
| `DOCBASETYPE` | `APC` | AP Credit Memo |
| `DOCBASETYPE` | `API` | AP Invoice |
| `DOCBASETYPE` | `APP` | AP Payment |
| `DOCBASETYPE` | `ARC` | AR Credit Memo |
| `DOCBASETYPE` | `ARF` | AR Pro Forma Invoice |
| `DOCBASETYPE` | `ARI` | AR Invoice |
| `DOCBASETYPE` | `ARR` | AR Receipt |
| `DOCBASETYPE` | `CMA` | Payment Allocation |
| `DOCBASETYPE` | `CMB` | Bank Statement |
| `DOCBASETYPE` | `CMC` | Cash Journal |
| `DOCBASETYPE` | `DOO` | Distribution Order |
| `DOCBASETYPE` | `FAA` | Fixed Assets Addition |
| `DOCBASETYPE` | `FAD` | Fixed Assets Disposal |
| `DOCBASETYPE` | `FDP` | Fixed Assets Depreciation |
| `DOCBASETYPE` | `GLD` | GL Document |
| `DOCBASETYPE` | `GLJ` | GL Journal |
| `DOCBASETYPE` | `HRP` | Payroll |
| `DOCBASETYPE` | `MCC` | Manufacturing Cost Collector |
| `DOCBASETYPE` | `MMI` | Material Physical Inventory |
| `DOCBASETYPE` | `MMM` | Material Movement |
| `DOCBASETYPE` | `MMP` | Material Production |
| `DOCBASETYPE` | `MMR` | Material Receipt |
| `DOCBASETYPE` | `MMS` | Material Delivery |
| `DOCBASETYPE` | `MOF` | Maintenance Order |
| `DOCBASETYPE` | `MOP` | Manufacturing Order |
| `DOCBASETYPE` | `MQO` | Quality Order |
| `DOCBASETYPE` | `MXI` | Match Invoice |
| `DOCBASETYPE` | `MXP` | Match PO |
| `DOCBASETYPE` | `PJI` | Project Issue |
| `DOCBASETYPE` | `POO` | Purchase Order |
| `DOCBASETYPE` | `POR` | Purchase Requisition |
| `DOCBASETYPE` | `SOO` | Sales Order |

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
