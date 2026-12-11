---
title: "AD_SEQUENCE"
order: 165
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f564be
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SEQUENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Sequence`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_sequence_id` | numeric(10,0) | PK | yes | Sequence |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `vformat` | character varying(40) |  |  | Value Format |  |  |  |
| `isautosequence` | character(1) |  | yes | Auto numbering |  |  |  |
| `incrementno` | numeric(10,0) |  | yes | Increment |  |  |  |
| `startno` | numeric(10,0) |  | yes | Start No |  |  |  |
| `currentnext` | numeric(10,0) |  | yes | Current Next |  |  |  |
| `currentnextsys` | numeric(10,0) |  | yes | Current Next (System) |  |  |  |
| `isaudited` | character(1) |  |  | Activate Audit |  |  |  |
| `istableid` | character(1) |  |  | Used for Record ID |  |  |  |
| `prefix` | character varying(255) |  |  | Prefix |  |  |  |
| `suffix` | character varying(255) |  |  | Suffix |  |  |  |
| `startnewyear` | character(1) |  |  | Restart sequence every Year |  |  |  |
| `datecolumn` | character varying(124) |  |  | Date Column |  |  |  |
| `decimalpattern` | character varying(40) |  |  | Decimal Pattern |  |  |  |
| `ad_sequence_uu` | character varying(36) |  |  | AD_Sequence_UU |  |  |  |
| `startnewmonth` | character(1) |  | yes | Restart sequence every month |  |  |  |
| `isorglevelsequence` | character(1) |  | yes | Organization level |  |  |  |
| `orgcolumn` | character varying(124) |  |  | Org Column |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [AD_Sequence_Doc](../../../source/logic/ad_sequence_doc.md) | update |  |  |
| routine | [AD_Sequence_DocType](../../../source/logic/ad_sequence_doctype.md) | update |  |  |
| routine | [AD_Sequence_Next](../../../source/logic/ad_sequence_next.md) | update |  |  |
| routine | [nextID](../../../source/logic/nextid.md) | read, update |  |  |
| routine | [nextid](../../../source/logic/nextid.md) | read, update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_sequence.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
