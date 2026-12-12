---
title: "AD_PASSWORDRULE"
order: 105
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bdb833
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PASSWORDRULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PasswordRule`, access level 4 - System.

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `ad_passwordrule_id` | Password Policies | numeric(10,0) | yes |  | Password Policies; ⚠️ may hold personal data (credential) |
| `alphabeticalcharacter` | Alphabetical Character | numeric(10,0) |  |  | Require at least # alphabetical in passwords; default `NULL::numeric` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `isdictmatchbackwards` | Match Backwards of Dictionary | character(1) |  | `Y` yes, `N` no | Match dictionary words backwards; default `'N'::bpchar` |
| `digitcharacter` | Digit Character | numeric(10,0) |  |  | Require at least # digit in passwords; default `NULL::numeric` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `lowercasecharacter` | Lowercase Character | numeric(10,0) |  |  | Require at least # lower case char; default `NULL::numeric` |
| `maxlength` | Maximum Length | numeric(10,0) |  |  | Maximum Length of Data; default `NULL::numeric` |
| `minlength` | Minimum Length | numeric(10,0) |  |  | Minimum Length; default `NULL::numeric` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `nonalphanumericcharacter` | Non Alpha Numeric Character | numeric(10,0) |  |  | Require at least # non-alphanumeric char; default `NULL::numeric` |
| `numericalsequence` | Numerical Sequence | numeric(10,0) |  |  | Length of numerical sequence to validate; default `NULL::numeric` |
| `pathdictionary` | Path Dictionary | character varying(255) |  |  | Path Dictionary; default `NULL::character varying` |
| `repeatcharacterregex` | Repeat Character Regex | numeric(10,0) |  |  | Length of repeated characters to validate; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  | User who updated this records; default `NULL::numeric` |
| `uppercasecharacter` | Uppercase Character | numeric(10,0) |  |  | Require at least # upper case char; default `NULL::numeric` |
| `isusernamerule` | User Name Rule | character(1) |  | `Y` yes, `N` no | Validate the password doesn&#039;t contain user name (ignore case and match backwards); default `'N'::bpchar` |
| `isusingdictionary` | Using Dictionary | character(1) |  | `Y` yes, `N` no | Using Dictionary; default `'N'::bpchar` |
| `iswhitespace` | Whitespace | character(1) |  | `Y` yes, `N` no | Whitespace validation; default `'N'::bpchar` |
| `ad_passwordrule_uu` | AD_PasswordRule_UU | character varying(36) |  |  | AD_PasswordRule_UU; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `alphabeticalsequence` | Alphabetical Sequence | numeric(10,0) |  |  | Length of alphabetical sequence to validate; default `NULL::numeric` |
| `qwertysequence` | QWERTY Sequence | numeric(10,0) |  |  | Length of QWERTY sequences to validate; default `NULL::numeric` |
| `days_reuse_password` |  | numeric(10,0) |  |  | ⚠️ may hold personal data (credential); default `NULL::numeric` |

key is given for 1 of 27 rows only: `ad_passwordrule_id` (PK).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_passwordrule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
