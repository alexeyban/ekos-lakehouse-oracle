---
title: "C_BP_EDI"
order: 30
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4f37c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BP_EDI

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_EDI`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bp_edi_id` | numeric(10,0) | PK | yes | EDI Definition |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `editype` | character(1) |  | yes | EDI Type |  |  |  |
| `isaudited` | character(1) |  | yes | Activate Audit |  |  |  |
| `customerno` | character varying(20) |  | yes | Customer No |  |  |  |
| `ad_sequence_id` | numeric(10,0) |  | yes | Sequence | [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |  |  |
| `email_to` | character varying(60) |  |  | To EMail |  |  |  |
| `email_from` | character varying(60) |  |  | From EMail |  |  |  |
| `email_from_uid` | character varying(20) |  |  | From EMail User ID |  |  |  |
| `email_from_pwd` | character varying(20) |  |  | From EMail Password |  |  |  |
| `email_error_to` | character varying(60) |  | yes | Error EMail |  |  |  |
| `isinfosent` | character(1) |  | yes | Send Info |  |  |  |
| `email_info_to` | character varying(60) |  | yes | Info EMail |  |  |  |
| `sendinquiry` | character(1) |  | yes | Send Inquiry |  |  |  |
| `receiveinquiryreply` | character(1) |  | yes | Received Inquiry Reply |  |  |  |
| `sendorder` | character(1) |  | yes | Send Order |  |  |  |
| `receiveorderreply` | character(1) |  | yes | Receive Order Reply |  |  |  |
| `c_bp_edi_uu` | character varying(36) |  |  | C_BP_EDI_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_bp_edi.c_bp_edi_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bp_edi.c_bp_edi_isaudited_check` | `isaudited = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bp_edi.c_bp_edi_isinfosent_check` | `isinfosent = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bp_edi.c_bp_edi_receiveinquiryreply_check` | `receiveinquiryreply = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bp_edi.c_bp_edi_receiveorderreply_check` | `receiveorderreply = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bp_edi.c_bp_edi_sendinquiry_check` | `sendinquiry = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bp_edi.c_bp_edi_sendorder_check` | `sendorder = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | c_bp_edi.ad_sequence_id → ad_sequence.ad_sequence_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bp_edi.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | c_bp_edi.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_EDI](../../../source/data-model/m/m_edi.md) | m_edi.c_bp_edi_id → c_bp_edi.c_bp_edi_id | NO ACTION |

```mermaid
erDiagram
  AD_SEQUENCE ||--o{ C_BP_EDI : ""
  C_BPARTNER ||--o{ C_BP_EDI : ""
  C_BP_EDI ||--o{ M_EDI : ""
  M_WAREHOUSE ||--o{ C_BP_EDI : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | EMAIL_ERROR_TO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_10_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CUSTOMERNO | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_bp_edi.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
