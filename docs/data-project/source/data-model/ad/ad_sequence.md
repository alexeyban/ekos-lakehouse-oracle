---
title: "AD_SEQUENCE"
order: 165
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0270bd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SEQUENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Sequence`, access level 6 - System - Client.

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_sequence_id` | Sequence | numeric(10,0) | PK | yes |  | Document Sequence |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `vformat` | Value Format | character varying(40) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |
| `isautosequence` | Auto numbering | character(1) |  | yes | `Y` yes, `N` no | Automatically assign the next number; default `'Y'::bpchar` |
| `incrementno` | Increment | numeric(10,0) |  | yes |  | The number to increment the last document number by |
| `startno` | Start No | numeric(10,0) |  | yes |  | Starting number/position |
| `currentnext` | Current Next | numeric(10,0) |  | yes |  | The next number to be used |
| `currentnextsys` | Current Next (System) | numeric(10,0) |  | yes |  | Next sequence for system use |
| `isaudited` | Activate Audit | character(1) |  |  | `Y` yes, `N` no | Activate Audit Trail of what numbers are generated; default `'N'::bpchar` |
| `istableid` | Used for Record ID | character(1) |  |  | `Y` yes, `N` no | The document number  will be used as the record key; default `'N'::bpchar` |
| `prefix` | Prefix | character varying(255) |  |  |  | Prefix before the sequence number |
| `suffix` | Suffix | character varying(255) |  |  |  | Suffix after the number |
| `startnewyear` | Restart sequence every Year | character(1) |  |  | `Y` yes, `N` no | Restart the sequence with Start on every 1/1; default `'N'::bpchar` |
| `datecolumn` | Date Column | character varying(124) |  |  |  | Fully qualified date column |
| `decimalpattern` | Decimal Pattern | character varying(40) |  |  |  | Java Decimal Pattern |
| `ad_sequence_uu` | AD_Sequence_UU | character varying(36) |  |  |  | AD_Sequence_UU; default `NULL::character varying` |
| `startnewmonth` | Restart sequence every month | character(1) |  | yes | `Y` yes, `N` no | Restart sequence every month; default `'N'::bpchar` |
| `isorglevelsequence` | Organization level | character(1) |  | yes | `Y` yes, `N` no | This sequence can be defined for each organization; default `'N'::bpchar` |
| `orgcolumn` | Org Column | character varying(124) |  |  |  | Fully qualified Organization column (AD_Org_ID) |

## Check constraints

| name | expression |
|---|---|
| `ad_sequence.ad_sequence_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_sequence.ad_sequence_isaudited_check` | `isaudited = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_sequence.ad_sequence_isautosequence_check` | `isautosequence = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_sequence.ad_sequence_isorglevelsequence_check` | `isorglevelsequence = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_sequence.ad_sequence_istableid_check` | `istableid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_sequence.ad_sequence_startnewmonth_check` | `startnewmonth = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_sequence.ad_sequence_startnewyear_check` | `startnewyear = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_sequence.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_sequence.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_SEQUENCE_AUDIT](../../../source/data-model/ad/ad_sequence_audit.md) | ad_sequence_audit.ad_sequence_id → ad_sequence.ad_sequence_id | CASCADE |
| [AD_SEQUENCE_NO](../../../source/data-model/ad/ad_sequence_no.md) | ad_sequence_no.ad_sequence_id → ad_sequence.ad_sequence_id | CASCADE |
| [C_BP_EDI](../../../source/data-model/c/c_bp_edi.md) | c_bp_edi.ad_sequence_id → ad_sequence.ad_sequence_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_doctype.docnosequence_id → ad_sequence.ad_sequence_id | NO ACTION |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_paymentprocessor.ad_sequence_id → ad_sequence.ad_sequence_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_SEQUENCE : ""
  AD_ORG ||--o{ AD_SEQUENCE : ""
  AD_SEQUENCE ||--o{ AD_SEQUENCE_AUDIT : ""
  AD_SEQUENCE ||--o{ AD_SEQUENCE_NO : ""
  AD_SEQUENCE ||--o{ C_BP_EDI : ""
  AD_SEQUENCE ||--o{ C_DOCTYPE : ""
  AD_SEQUENCE ||--o{ C_PAYMENTPROCESSOR : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 13 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Sequence_Doc](../../../source/logic/ad_sequence_doc.md) | update |
| routine | [AD_Sequence_DocType](../../../source/logic/ad_sequence_doctype.md) | update |
| routine | [AD_Sequence_Next](../../../source/logic/ad_sequence_next.md) | update |
| routine | [nextID](../../../source/logic/nextid.md) | read, update |
| routine | [nextid](../../../source/logic/nextid.md) | read, update |
| component | `org.adempiere.base.callout` | read |

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | OrgColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | OrgColumn | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_SEQUENCE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DECIMALPATTERN | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_sequence.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
