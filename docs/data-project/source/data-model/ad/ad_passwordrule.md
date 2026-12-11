---
title: "AD_PASSWORDRULE"
order: 105
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ef2baa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PASSWORDRULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PasswordRule`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_passwordrule_id` | numeric(10,0) | PK | yes | Password Policies |  |  |  |
| `alphabeticalcharacter` | numeric(10,0) |  |  | Alphabetical Character |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isdictmatchbackwards` | character(1) |  |  | Match Backwards of Dictionary |  |  |  |
| `digitcharacter` | numeric(10,0) |  |  | Digit Character |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `lowercasecharacter` | numeric(10,0) |  |  | Lowercase Character |  |  |  |
| `maxlength` | numeric(10,0) |  |  | Maximum Length |  |  |  |
| `minlength` | numeric(10,0) |  |  | Minimum Length |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `nonalphanumericcharacter` | numeric(10,0) |  |  | Non Alpha Numeric Character |  |  |  |
| `numericalsequence` | numeric(10,0) |  |  | Numerical Sequence |  |  |  |
| `pathdictionary` | character varying(255) |  |  | Path Dictionary |  |  |  |
| `repeatcharacterregex` | numeric(10,0) |  |  | Repeat Character Regex |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `uppercasecharacter` | numeric(10,0) |  |  | Uppercase Character |  |  |  |
| `isusernamerule` | character(1) |  |  | User Name Rule |  |  |  |
| `isusingdictionary` | character(1) |  |  | Using Dictionary |  |  |  |
| `iswhitespace` | character(1) |  |  | Whitespace |  |  |  |
| `ad_passwordrule_uu` | character varying(36) |  |  | AD_PasswordRule_UU |  |  |  |
| `alphabeticalsequence` | numeric(10,0) |  |  | Alphabetical Sequence |  |  |  |
| `qwertysequence` | numeric(10,0) |  |  | QWERTY Sequence |  |  |  |
| `days_reuse_password` | numeric(10,0) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_passwordrule.ad_passwordrule_dictmatchbackwards_check` | `isdictmatchbackwards = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_passwordrule.ad_passwordrule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_passwordrule.ad_passwordrule_username_check` | `isusernamerule = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_passwordrule.ad_passwordrule_usingdictionary_check` | `isusingdictionary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_passwordrule.ad_passwordrule_whitespace_check` | `iswhitespace = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_client.ad_passwordrule_id → ad_passwordrule.ad_passwordrule_id | NO ACTION |

```mermaid
erDiagram
  AD_PASSWORDRULE ||--o{ AD_CLIENT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PASSWORDRULE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PATHDICTIONARY | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.IsDictMatchBackwards.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.IsUserNameRule.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.IsUsingDictionary.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.IsWhitespace.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_passwordrule.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
