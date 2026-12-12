---
title: "C_WITHHOLDING"
order: 196
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.18132d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_WITHHOLDING

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Withholding`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_withholding_id` | Withholding | numeric(10,0) | PK | yes |  | Withholding type defined |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_paymentterm_id` | Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | yes |  | The terms of Payment (timing, discount) |
| `istaxwithholding` | Tax withholding | character(1) |  | yes | `Y` yes, `N` no | This is a tax related withholding; default `'Y'::bpchar` |
| `istaxprorated` | Prorate tax | character(1) |  | yes | `Y` yes, `N` no | Tax is Prorated; default `'N'::bpchar` |
| `ispaidto3party` | Paid to third party | character(1) |  | yes | `Y` yes, `N` no | Amount paid to someone other than the Business Partner; default `'Y'::bpchar` |
| `beneficiary` | Beneficiary | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Business Partner to whom payment is made |
| `ispercentwithholding` | Percent withholding | character(1) |  | yes | `Y` yes, `N` no | Withholding amount is a percentage of the invoice amount; default `'Y'::bpchar` |
| `percent` | Percent | numeric |  |  |  | Percentage; default `0` |
| `fixamt` | Fix amount | numeric |  |  |  | Fix amounted amount to be levied or paid; default `0` |
| `thresholdmin` | Threshold min | numeric |  |  |  | Minimum gross amount for withholding calculation; default `0` |
| `thresholdmax` | Threshold max | numeric |  |  |  | Maximum gross amount for withholding calculation  (0=no limit); default `0` |
| `minamt` | Min Amount | numeric |  |  |  | Minimum Amount in invoice currency; default `0` |
| `maxamt` | Max Amount | numeric |  |  |  | Maximum Amount in invoice currency; default `0` |
| `c_withholding_uu` | C_Withholding_UU | character varying(36) |  |  |  | C_Withholding_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_withholding.c_withholding_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_withholding.c_withholding_ispaidto3party_check` | `ispaidto3party = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_withholding.c_withholding_ispercentwithholding_check` | `ispercentwithholding = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_withholding.c_withholding_istaxprorated_check` | `istaxprorated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_withholding.c_withholding_istaxwithholding_check` | `istaxwithholding = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_withholding.beneficiary → c_bpartner.c_bpartner_id | NO ACTION |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_withholding.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BP_WITHHOLDING](../../../source/data-model/c/c_bp_withholding.md) | c_bp_withholding.c_withholding_id → c_withholding.c_withholding_id | NO ACTION |
| [C_WITHHOLDING_ACCT](../../../source/data-model/c/c_withholding_acct.md) | c_withholding_acct.c_withholding_id → c_withholding.c_withholding_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ C_WITHHOLDING : ""
  C_PAYMENTTERM ||--o{ C_WITHHOLDING : ""
  C_WITHHOLDING ||--o{ C_BP_WITHHOLDING : ""
  C_WITHHOLDING ||--o{ C_WITHHOLDING_ACCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_WITHHOLDING_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Beneficiary.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_withholding.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
