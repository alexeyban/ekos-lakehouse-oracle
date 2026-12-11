---
title: "AD_ATTRIBUTE"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.88984b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ATTRIBUTE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Attribute`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_attribute_id` | numeric(10,0) | PK | yes | System Attribute |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_reference_id` | numeric(10,0) |  | yes | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `callout` | character varying(60) |  |  | Callout |  |  |  |
| `valuemin` | character varying(20) |  |  | Min. Value |  |  |  |
| `valuemax` | character varying(20) |  |  | Max. Value |  |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `isreadonly` | character(1) |  | yes | Read Only |  |  |  |
| `isupdateable` | character(1) |  | yes | Updatable |  |  |  |
| `ismandatory` | character(1) |  | yes | Mandatory |  |  |  |
| `isencrypted` | character(1) |  | yes | Encrypted |  |  |  |
| `fieldlength` | numeric(10,0) |  |  | Length |  |  |  |
| `displaylength` | numeric(10,0) |  |  | Display Length |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `vformat` | character varying(60) |  |  | Value Format |  |  |  |
| `issameline` | character(1) |  | yes | Same Line |  |  |  |
| `isheading` | character(1) |  | yes | Heading only |  |  |  |
| `isfieldonly` | character(1) |  | yes | Field Only |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `ad_attribute_uu` | character varying(36) |  |  | AD_Attribute_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_attribute.ad_attribute_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_attribute.ad_attribute_isencrypted_check` | `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_attribute.ad_attribute_isfieldonly_check` | `isfieldonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_attribute.ad_attribute_isheading_check` | `isheading = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_attribute.ad_attribute_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_attribute.ad_attribute_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_attribute.ad_attribute_issameline_check` | `issameline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_attribute.ad_attribute_isupdateable_check` | `isupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_attribute.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_attribute.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_attribute.ad_val_rule_id → ad_val_rule.ad_val_rule_id | SET NULL |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ATTRIBUTE_VALUE](../../../source/data-model/ad/ad_attribute_value.md) | ad_attribute_value.ad_attribute_id → ad_attribute.ad_attribute_id | CASCADE |

```mermaid
erDiagram
  AD_ATTRIBUTE ||--o{ AD_ATTRIBUTE_VALUE : ""
  AD_REFERENCE ||--o{ AD_ATTRIBUTE : ""
  AD_TABLE ||--o{ AD_ATTRIBUTE : ""
  AD_VAL_RULE ||--o{ AD_ATTRIBUTE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUEMIN | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_attribute.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
