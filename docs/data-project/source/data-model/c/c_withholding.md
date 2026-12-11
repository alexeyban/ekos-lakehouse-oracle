---
title: "C_WITHHOLDING"
order: 196
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.525d39
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_WITHHOLDING

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Withholding`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_withholding_id` | numeric(10,0) | PK | yes | Withholding |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_paymentterm_id` | numeric(10,0) |  | yes | Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `istaxwithholding` | character(1) |  | yes | Tax withholding |  |  |  |
| `istaxprorated` | character(1) |  | yes | Prorate tax |  |  |  |
| `ispaidto3party` | character(1) |  | yes | Paid to third party |  |  |  |
| `beneficiary` | numeric(10,0) |  |  | Beneficiary |  |  |  |
| `ispercentwithholding` | character(1) |  | yes | Percent withholding |  |  |  |
| `percent` | numeric |  |  | Percent |  |  |  |
| `fixamt` | numeric |  |  | Fix amount |  |  |  |
| `thresholdmin` | numeric |  |  | Threshold min |  |  |  |
| `thresholdmax` | numeric |  |  | Threshold max |  |  |  |
| `minamt` | numeric |  |  | Min Amount |  |  |  |
| `maxamt` | numeric |  |  | Max Amount |  |  |  |
| `c_withholding_uu` | character varying(36) |  |  | C_Withholding_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_withholding.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
