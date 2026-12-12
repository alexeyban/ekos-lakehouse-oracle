---
title: "C_BP_EDI"
order: 30
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d288e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BP_EDI

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_EDI`, access level 3 - Client - Org.

## Columns

28 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_bp_edi_id` | EDI Definition | numeric(10,0) | PK | yes |  | Electronic Data Interchange |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `editype` | EDI Type | character(1) |  | yes | `E` EDIFACT, `M` Email EDI, `X` ASC X12 | EDI Type |
| `isaudited` | Activate Audit | character(1) |  | yes | `Y` yes, `N` no | Activate Audit Trail of what numbers are generated; default `'N'::bpchar` |
| `customerno` | Customer No | character varying(20) |  | yes |  | EDI Identification Number |
| `ad_sequence_id` | Sequence | numeric(10,0) | → [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | yes |  | Document Sequence |
| `email_to` | To EMail | character varying(60) |  |  |  | EMail address to send requests to - e.g. edi@manufacturer.com; ⚠️ may hold personal data (email) |
| `email_from` | From EMail | character varying(60) |  |  |  | Full EMail address used to send requests - e.g. edi@organization.com; ⚠️ may hold personal data (email) |
| `email_from_uid` | From EMail User ID | character varying(20) |  |  |  | User ID of the sending EMail address (on default SMTP Host) - e.g. edi; ⚠️ may hold personal data (email) |
| `email_from_pwd` | From EMail Password | character varying(20) |  |  |  | Password of the sending EMail address; ⚠️ may hold personal data (email) |
| `email_error_to` | Error EMail | character varying(60) |  | yes |  | Email address to send error messages to; ⚠️ may hold personal data (email) |
| `isinfosent` | Send Info | character(1) |  | yes | `Y` yes, `N` no | Send informational messages and copies; default `'N'::bpchar` |
| `email_info_to` | Info EMail | character varying(60) |  | yes |  | EMail address to send informational messages and copies; ⚠️ may hold personal data (email) |
| `sendinquiry` | Send Inquiry | character(1) |  | yes | `Y` yes, `N` no | Quantity Availability Inquiry; default `'Y'::bpchar` |
| `receiveinquiryreply` | Received Inquiry Reply | character(1) |  | yes | `Y` yes, `N` no | Received Inquiry Reply; default `'Y'::bpchar` |
| `sendorder` | Send Order | character(1) |  | yes | `Y` yes, `N` no | Send Order; default `'Y'::bpchar` |
| `receiveorderreply` | Receive Order Reply | character(1) |  | yes | `Y` yes, `N` no | Receive Order Reply; default `'Y'::bpchar` |
| `c_bp_edi_uu` | C_BP_EDI_UU | character varying(36) |  |  |  | C_BP_EDI_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `EDITYPE` | `E` | EDIFACT |
| `EDITYPE` | `M` | Email EDI |
| `EDITYPE` | `X` | ASC X12 |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bp_edi.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
