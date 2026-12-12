---
title: "A_ASSET_DISPOSED"
order: 8
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0127e7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_DISPOSED

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Disposed`, access level 3 - Client - Org.

## Columns

39 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_disposed_id` | Asset Disposed | numeric(10,0) | PK | yes |  | Asset Disposed |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes |  | Asset used internally or by customers |
| `a_disposed_date` | Disposed Date | timestamp without time zone |  | yes |  | Disposed Date |
| `a_disposed_reason` | Disposed Reason | character varying(10) |  |  | `C` Charity, `D` Destroyed, `S` Scraped, [3 more](#codes) | Disposed Reason |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  | Period of the Calendar |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `datedoc` | Document Date | timestamp without time zone |  | yes |  | Date of the Document |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `processing` | Process Now | character(1) |  | yes | `Y` yes, `N` no | Process Now |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `a_proceeds` | Asset Proceeds | numeric |  |  |  | Asset Proceeds |
| `a_disposed_method` | Disposed Method | character varying(2) |  | yes | `C` Cash, `C_` Cash_, `PD` Partial Retirement, [5 more](#codes) | Disposed Method |
| `a_asset_trade_id` | Asset Trade | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) (code) |  |  | Asset Trade |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `a_asset_disposed_uu` | A_Asset_Disposed_UU | character varying(36) |  |  |  | A_Asset_Disposed_UU; default `NULL::character varying` |
| `docaction` | Document Action | character(2) |  |  | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character varying(2) |  |  | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::character varying` |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `a_activation_method` | Activation Method | character varying(2) |  | yes | `AA` Activation | Activation Method; default `'AA'::character varying` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `isdisposed` | Disposed | character(1) |  |  | `Y` yes, `N` no | The asset is disposed; default `NULL::bpchar` |
| `a_asset_status` | Asset Status | character varying(2) |  |  | `AC` Activated, `DI` Disposed, `DP` Depreciated, [4 more](#codes) | Asset Status; default `NULL::character varying` |
| `a_disposal_amt` | Disposal Amount | numeric |  | yes |  | Disposal Amount; default `(0)::numeric` |
| `expense` | Expense | numeric |  | yes |  | Expense; default `(0)::numeric` |
| `a_accumulated_depr` | Accumulated Depreciation | numeric |  | yes |  | Accumulated Depreciation; default `(0)::numeric` |
| `postingtype` | Posting Type | character(1) |  | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction; default `'A'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `a_accumulated_depr_delta` | Accumulated Depreciation (delta) | numeric |  | yes |  | Accumulated Depreciation (delta); default `(0)::numeric` |
| `a_asset_cost` | Asset Cost | numeric |  |  |  | Asset Cost |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier; default `NULL::numeric` |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  | Invoice Detail Line; default `NULL::numeric` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type or rules; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `a_asset_disposed.a_asset_disposed_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_disposed.a_asset_disposed_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_disposed.a_asset_disposed_isdisposed_check` | `isdisposed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_disposed.a_asset_disposed_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_disposed.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | a_asset_disposed.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | a_asset_disposed.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | a_asset_disposed.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_asset_disposed.c_period_id → c_period.c_period_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | a_depreciation_exp.a_asset_disposed_id → a_asset_disposed.a_asset_disposed_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_DISPOSED : ""
  A_ASSET_DISPOSED ||--o{ A_DEPRECIATION_EXP : ""
  C_DOCTYPE ||--o{ A_ASSET_DISPOSED : ""
  C_INVOICE ||--o{ A_ASSET_DISPOSED : ""
  C_INVOICELINE ||--o{ A_ASSET_DISPOSED : ""
  C_PERIOD ||--o{ A_ASSET_DISPOSED : ""
```

## Codes

The values the application's code names for 7 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_ACTIVATION_METHOD` | `AA` | Activation |
| `A_ASSET_STATUS` | `AC` | Activated |
| `A_ASSET_STATUS` | `DI` | Disposed |
| `A_ASSET_STATUS` | `DP` | Depreciated |
| `A_ASSET_STATUS` | `NW` | New |
| `A_ASSET_STATUS` | `PR` | Preservation |
| `A_ASSET_STATUS` | `RE` | Retired |
| `A_ASSET_STATUS` | `SO` | Sold |
| `A_DISPOSED_METHOD` | `C` | Cash |
| `A_DISPOSED_METHOD` | `C_` | Cash_ |
| `A_DISPOSED_METHOD` | `PD` | Partial Retirement |
| `A_DISPOSED_METHOD` | `PR` | Preservation |
| `A_DISPOSED_METHOD` | `S` | Simple |
| `A_DISPOSED_METHOD` | `S_` | Simple_ |
| `A_DISPOSED_METHOD` | `T1` | Trade |
| `A_DISPOSED_METHOD` | `T2` | Trade w/cash |
| `A_DISPOSED_REASON` | `C` | Charity |
| `A_DISPOSED_REASON` | `D` | Destroyed |
| `A_DISPOSED_REASON` | `S` | Scraped |
| `A_DISPOSED_REASON` | `S1` | Sold |
| `A_DISPOSED_REASON` | `S2` | Sold w/Trade |
| `A_DISPOSED_REASON` | `T` | Theft |
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

64 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_disposed.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
