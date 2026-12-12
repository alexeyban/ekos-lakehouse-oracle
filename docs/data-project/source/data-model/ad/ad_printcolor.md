---
title: "AD_PRINTCOLOR"
order: 112
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.95c9de
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTCOLOR

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintColor`, access level 6 - System - Client.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_printcolor_id` | Print Color | numeric(10,0) | yes |  | Color used for printing and display |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `code` | Validation code | character varying(2000) | yes |  | Validation Code |
| `ad_printcolor_uu` | AD_PrintColor_UU | character varying(36) |  |  | AD_PrintColor_UU; default `NULL::character varying` |

key is given for 1 of 12 rows only: `ad_printcolor_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_printcolor.ad_printcolor_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) | ad_orgtype.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTCOLOR_TRL](../../../source/data-model/ad/ad_printcolor_trl.md) | ad_printcolor_trl.ad_printcolor_id → ad_printcolor.ad_printcolor_id | CASCADE |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | ad_printformatitem.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTTABLEFORMAT](../../../source/data-model/ad/ad_printtableformat.md) | ad_printtableformat.functbg_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_bp_group.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [C_CHANNEL](../../../source/data-model/c/c_channel.md) | c_channel.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [C_POSKEY](../../../source/data-model/c/c_poskey.md) | c_poskey.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) | c_poskeylayout.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_product_category.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [PA_COLORSCHEMA](../../../source/data-model/pa/pa_colorschema.md) | pa_colorschema.ad_printcolor1_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.name_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTCOLOR ||--o{ AD_ORGTYPE : ""
  AD_PRINTCOLOR ||--o{ AD_PRINTCOLOR_TRL : ""
  AD_PRINTCOLOR ||--o{ AD_PRINTFORMAT : ""
  AD_PRINTCOLOR ||--o{ AD_PRINTFORMATITEM : ""
  AD_PRINTCOLOR ||--o{ AD_PRINTTABLEFORMAT : ""
  AD_PRINTCOLOR ||--o{ C_BP_GROUP : ""
  AD_PRINTCOLOR ||--o{ C_CHANNEL : ""
  AD_PRINTCOLOR ||--o{ C_POSKEY : ""
  AD_PRINTCOLOR ||--o{ C_POSKEYLAYOUT : ""
  AD_PRINTCOLOR ||--o{ M_PRODUCT_CATEGORY : ""
  AD_PRINTCOLOR ||--o{ PA_COLORSCHEMA : ""
  AD_PRINTCOLOR ||--o{ PA_DOCUMENTSTATUS : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PRINTCOLOR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CODE | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printcolor.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
