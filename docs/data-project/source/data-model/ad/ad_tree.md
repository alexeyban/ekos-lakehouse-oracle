---
title: "AD_TREE"
order: 195
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4f195b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TREE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Tree`, access level 6 - System - Client.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_tree_id` | Tree | numeric(10,0) | PK | yes |  | Identifies a Tree |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `treetype` | Type \| Area | character(2) |  | yes | `AY` Activity, `BB` BoM, `BP` BPartner, [17 more](#codes) | Element this tree is built on (i.e Product, Business Partner) |
| `isallnodes` | All Nodes | character(1) |  | yes | `Y` yes, `N` no | All Nodes are included (Complete Tree); default `'Y'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `ad_tree_uu` | AD_Tree_UU | character varying(36) |  |  |  | AD_Tree_UU; default `NULL::character varying` |
| `istreedrivenbyvalue` | Driven by Search Key | character(1) |  | yes | `Y` yes, `N` no | Driven by Search Key; default `'N'::bpchar` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information; default `NULL::numeric` |
| `isloadallnodesimmediately` | Loads directly all nodes | character(1) |  | yes | `Y` yes, `N` no | If checked, all nodes are loaded before tree is displayed; default `'Y'::bpchar` |
| `isvaluedisplayed` | Display Value | character(1) |  | yes | `Y` yes, `N` no | Displays Value column with the Display column; default `'N'::bpchar` |
| `parent_column_id` | Parent Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | The link column on the parent tab.; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_tree.ad_tree_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tree.ad_tree_isallnodes_check` | `isallnodes = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tree.ad_tree_isloadallnodesimmediately_check` | `isloadallnodesimmediately = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tree.ad_tree_istreedrivenbyvalue_check` | `istreedrivenbyvalue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tree.ad_tree_isvaluedisplayed_check` | `isvaluedisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_tree.parent_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_tree.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.ad_tree_activity_id → ad_tree.ad_tree_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_role.ad_tree_menu_id → ad_tree.ad_tree_id | NO ACTION |
| [AD_TREEBAR](../../../source/data-model/ad/ad_treebar.md) | ad_treebar.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODE](../../../source/data-model/ad/ad_treenode.md) | ad_treenode.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODEBP](../../../source/data-model/ad/ad_treenodebp.md) | ad_treenodebp.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODECMC](../../../source/data-model/ad/ad_treenodecmc.md) | ad_treenodecmc.ad_tree_id → ad_tree.ad_tree_id | NO ACTION |
| [AD_TREENODECMM](../../../source/data-model/ad/ad_treenodecmm.md) | ad_treenodecmm.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODECMS](../../../source/data-model/ad/ad_treenodecms.md) | ad_treenodecms.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODECMT](../../../source/data-model/ad/ad_treenodecmt.md) | ad_treenodecmt.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODEMM](../../../source/data-model/ad/ad_treenodemm.md) | ad_treenodemm.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODEPR](../../../source/data-model/ad/ad_treenodepr.md) | ad_treenodepr.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODEU1](../../../source/data-model/ad/ad_treenodeu1.md) | ad_treenodeu1.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODEU2](../../../source/data-model/ad/ad_treenodeu2.md) | ad_treenodeu2.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODEU3](../../../source/data-model/ad/ad_treenodeu3.md) | ad_treenodeu3.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_TREENODEU4](../../../source/data-model/ad/ad_treenodeu4.md) | ad_treenodeu4.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) | cm_webproject.ad_treecmc_id → ad_tree.ad_tree_id | NO ACTION |
| [C_ELEMENT](../../../source/data-model/c/c_element.md) | c_element.ad_tree_id → ad_tree.ad_tree_id | SET NULL |
| [PA_HIERARCHY](../../../source/data-model/pa/pa_hierarchy.md) | pa_hierarchy.ad_tree_account_id → ad_tree.ad_tree_id | NO ACTION |

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_TREE : ""
  AD_TABLE ||--o{ AD_TREE : ""
  AD_TREE ||--o{ AD_CLIENTINFO : ""
  AD_TREE ||--o{ AD_ROLE : ""
  AD_TREE ||--o{ AD_TREEBAR : ""
  AD_TREE ||--o{ AD_TREENODE : ""
  AD_TREE ||--o{ AD_TREENODEBP : ""
  AD_TREE ||--o{ AD_TREENODECMC : ""
  AD_TREE ||--o{ AD_TREENODECMM : ""
  AD_TREE ||--o{ AD_TREENODECMS : ""
  AD_TREE ||--o{ AD_TREENODECMT : ""
  AD_TREE ||--o{ AD_TREENODEMM : ""
  AD_TREE ||--o{ AD_TREENODEPR : ""
  AD_TREE ||--o{ AD_TREENODEU1 : ""
  AD_TREE ||--o{ AD_TREENODEU2 : ""
  AD_TREE ||--o{ AD_TREENODEU3 : ""
  AD_TREE ||--o{ AD_TREENODEU4 : ""
  AD_TREE ||--o{ CM_WEBPROJECT : ""
  AD_TREE ||--o{ C_ELEMENT : ""
  AD_TREE ||--o{ PA_HIERARCHY : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `TREETYPE` | `AY` | Activity |
| `TREETYPE` | `BB` | BoM |
| `TREETYPE` | `BP` | BPartner |
| `TREETYPE` | `CC` | CM Container |
| `TREETYPE` | `CM` | CM Media |
| `TREETYPE` | `CS` | CM Container Stage |
| `TREETYPE` | `CT` | CM Template |
| `TREETYPE` | `EV` | Element Value |
| `TREETYPE` | `MC` | Campaign |
| `TREETYPE` | `MM` | Menu |
| `TREETYPE` | `OO` | Organization |
| `TREETYPE` | `PC` | Product Category |
| `TREETYPE` | `PJ` | Project |
| `TREETYPE` | `PR` | Product |
| `TREETYPE` | `SR` | Sales Region |
| `TREETYPE` | `TL` | Custom Table |
| `TREETYPE` | `U1` | User 1 |
| `TREETYPE` | `U2` | User 2 |
| `TREETYPE` | `U3` | User 3 |
| `TREETYPE` | `U4` | User 4 |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 6 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.pipo.handlers` |
| component | `org.adempiere.ui` |
| routine | [IsMemberOfAcctSchema](../../../source/logic/ismemberofacctschema.md) |
| routine | [ismemberofacctschema](../../../source/logic/ismemberofacctschema.md) |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TREE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2018-12-28T23:33 | i6.1z | `add_column` | Parent_Column_ID | IDEMPIERE-2911 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tree.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
