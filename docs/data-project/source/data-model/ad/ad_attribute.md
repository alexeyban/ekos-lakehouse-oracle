---
title: "AD_ATTRIBUTE"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.987efa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ATTRIBUTE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Attribute`, access level 7 - System - Client - Org.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_attribute_id` | System Attribute | numeric(10,0) | PK | yes |  | System Attribute |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | yes |  | System Reference and Validation |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule |
| `callout` | Callout | character varying(60) |  |  |  | Fully qualified class names and method - separated by semicolons |
| `valuemin` | Min. Value | character varying(20) |  |  |  | Minimum Value for a field |
| `valuemax` | Max. Value | character varying(20) |  |  |  | Maximum Value for a field |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ; |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'N'::bpchar` |
| `isupdateable` | Updatable | character(1) |  | yes | `Y` yes, `N` no | Determines, if the field can be updated; default `'Y'::bpchar` |
| `ismandatory` | Mandatory | character(1) |  | yes | `Y` yes, `N` no | Data entry is required in this column; default `'N'::bpchar` |
| `isencrypted` | Encrypted | character(1) |  | yes | `Y` yes, `N` no | Display or Storage is encrypted; default `'N'::bpchar` |
| `fieldlength` | Length | numeric(10,0) |  |  |  | Length of the column in the database |
| `displaylength` | Display Length | numeric(10,0) |  |  |  | Length of the display in characters |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed |
| `vformat` | Value Format | character varying(60) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |
| `issameline` | Same Line | character(1) |  | yes | `Y` yes, `N` no | Displayed on same line as previous field; default `'N'::bpchar` |
| `isheading` | Heading only | character(1) |  | yes | `Y` yes, `N` no | Field without Column - Only label is displayed; default `'N'::bpchar` |
| `isfieldonly` | Field Only | character(1) |  | yes | `Y` yes, `N` no | Label is not displayed; default `'N'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first |
| `ad_attribute_uu` | AD_Attribute_UU | character varying(36) |  |  |  | AD_Attribute_UU; default `NULL::character varying` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_attribute.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
