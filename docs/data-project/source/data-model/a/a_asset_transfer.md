---
title: "A_ASSET_TRANSFER"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.df3e0e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_TRANSFER

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Transfer`, access level 7 - System - Client - Org.

## Columns

52 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `a_asset_acct_id` | A_Asset_Acct_ID | numeric(10,0) |  |  | A_Asset_Acct_ID |
| `a_asset_transfer_id` | A_Asset_Transfer_ID | numeric(10,0) | yes |  | A_Asset_Transfer_ID |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `a_accumdepreciation_acct` | Accumulated Depreciation Account | numeric(10,0) |  |  | Accumulated Depreciation Account |
| `a_asset_acct_new` |  | character varying(22) |  |  |  |
| `a_depreciation_acct` | Depreciation Account | numeric(10,0) |  |  | Depreciation Account |
| `a_depreciation_acct_str` | A_Depreciation_Acct_Str | character varying(40) |  |  | A_Depreciation_Acct_Str |
| `a_disposal_loss_new` |  | character varying(22) |  |  | ⚠️ may hold personal data (national id) |
| `a_transfer_balance_is` | A_Transfer_Balance_IS | character(1) | yes | `Y` yes, `N` no | A_Transfer_Balance_IS |
| `a_transfer_balance` | A_Transfer_Balance | character(1) | yes | `Y` yes, `N` no | A_Transfer_Balance; default `'Y'::bpchar` |
| `a_split_percent` | Split Percent | numeric | yes |  | Split Percent; default `(1)::numeric` |
| `a_period_start` | A_Period_Start | numeric(10,0) | yes |  | A_Period_Start |
| `a_period_end` | A_Period_End | numeric(10,0) | yes |  | A_Period_End |
| `a_disposal_revenue_str` | Disposal Revenue Str | character varying(40) |  |  | Disposal Revenue Str |
| `a_disposal_revenue_new` |  | character varying(22) |  |  |  |
| `a_disposal_revenue` | Disposal Revenue | numeric(10,0) |  |  | Disposal Revenue |
| `a_disposal_loss_str` | Disposal Loss Str | character varying(40) |  |  | Disposal Loss Str |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `processing` | Process Now | character(1) | yes | `Y` yes, `N` no | Process Now; default `'N'::bpchar` |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `postingtype` | Posting Type | character(1) | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction; default `'A'::bpchar` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `dateacct` | Account Date | timestamp without time zone | yes |  | Accounting Date |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `c_period_id` | Period | numeric(10,0) |  |  | Period of the Calendar |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | yes |  | Rules for accounting |
| `a_disposal_loss` | Loss on Disposal | numeric(10,0) |  |  | Loss on Disposal |
| `a_depreciation_acct_new` |  | character varying(22) |  |  |  |
| `a_asset_id` | Asset | numeric(10,0) | yes |  | Asset used internally or by customers |
| `a_asset_acct_str` | A_Asset_Acct_Str | character varying(40) |  |  | A_Asset_Acct_Str |
| `a_accumdepreciation_acct_new` |  | character varying(22) |  |  |  |
| `a_accumdepreciation_acct_str` | Old Asset Cost Acct | character varying(40) |  |  | Old Asset Cost Acct |
| `a_asset_acct` | Asset Acct | numeric(10,0) |  |  | Asset Acct |
| `a_asset_transfer_uu` | A_Asset_Transfer_UU | character varying(36) |  |  | A_Asset_Transfer_UU; default `NULL::character varying` |
| `a_accumdepreciation_new_acct` | Accumulated Depreciation Account (new) | numeric(10,0) | yes |  | Accumulated Depreciation Account (new) |
| `a_depreciation_new_acct` | Depreciation Acct (new) | numeric(10,0) | yes |  | Depreciation Acct (new) |
| `a_disposal_loss_acct` | Disposal Loss Acct | numeric(10,0) |  |  | Disposal Loss Acct; default `NULL::numeric` |
| `a_disposal_revenue_new_acct` | Disposal Revenue Acct (new) | numeric(10,0) | yes |  | Disposal Revenue Acct (new) |
| `a_disposal_revenue_acct` | Disposal Revenue Acct | numeric(10,0) |  |  | Disposal Revenue Acct; default `NULL::numeric` |
| `a_disposal_loss_new_acct` | Disposal Loss Acct (new) | numeric(10,0) | yes |  | Disposal Loss Acct (new); ⚠️ may hold personal data (national id) |
| `a_asset_new_acct` | Asset Acct (new) | numeric(10,0) | yes |  | Asset Acct (new) |
| `docaction` | Document Action | character(2) | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character varying(2) | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::character varying` |
| `posted` | Posted | character(1) |  | `Y` yes, `N` no | Posting status; default `NULL::bpchar` |
| `a_capvsexp` | Capital/Expense | character varying(3) | yes | `Cap` Capital, `Exp` Expense | Capital/Expense; default `'Cap'::character varying` |
| `a_accumulated_depr_f` | Accumulated Depreciation (fiscal) | numeric |  |  | Accumulated Depreciation (fiscal) |
| `documentno` | Document No | character varying(30) |  |  | Document sequence number of the document; default `NULL::character varying` |
| `datedoc` | Document Date | timestamp without time zone |  |  | Date of the Document |
| `processedon` | Processed On | numeric |  |  | The date+time (expressed in decimal format) when the document has been processed |

key is given for 5 of 52 rows only: `a_asset_transfer_id` (PK); `a_accumdepreciation_acct` (→ [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md)); `c_period_id` (→ [C_PERIOD](../../../source/data-model/c/c_period.md)); `c_acctschema_id` (→ [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md)); `a_asset_id` (→ [A_ASSET](../../../source/data-model/a/a_asset.md)).

## Check constraints

| name | expression |
|---|---|
| `a_asset_transfer.a_asset_transfer_a_transfer_balance_check` | `a_transfer_balance = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_transfer.a_asset_transfer_a_transfer_balance_is_check` | `a_transfer_balance_is = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_transfer.a_asset_transfer_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_transfer.a_asset_transfer_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_transfer.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_asset_transfer.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_asset_transfer.c_period_id → c_period.c_period_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | a_asset_transfer.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_TRANSFER : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_TRANSFER : ""
  C_PERIOD ||--o{ A_ASSET_TRANSFER : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_TRANSFER : ""
```

## Codes

The values the application's code names for 4 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_CAPVSEXP` | `Cap` | Capital |
| `A_CAPVSEXP` | `Exp` | Expense |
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

80 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_transfer.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
