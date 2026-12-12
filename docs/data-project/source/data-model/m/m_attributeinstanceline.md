---
title: "M_ATTRIBUTEINSTANCELINE"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b72fbb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_ATTRIBUTEINSTANCELINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_AttributeInstanceLine`, access level 3 - Client - Org.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

required: yes (all 12 rows).

| column | business name | type | key | notes |
|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | User who created this records |
| `isactive` | Active | character(1) |  | The record is active in the system; default `'Y'::bpchar` |
| `line` | Line No | numeric(10,0) |  | Unique line for this document |
| `m_attributeinstanceline_id` | Attribute Instance Values | numeric(10,0) | PK | Selected attribute values of an attribute instance |
| `m_attributeinstanceline_uu` | M_AttributeInstanceLine_UU | character varying(36) |  | M_AttributeInstanceLine_UU; default `NULL::character varying` |
| `m_attributeinstance_uu` | M_AttributeInstance_UU | character varying(36) | → [M_ATTRIBUTEINSTANCE](../../../source/data-model/m/m_attributeinstance.md) | M_AttributeInstance_UU |
| `m_attributevalue_id` | Attribute Value | numeric(10,0) | → [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) | Product Attribute Value |
| `updated` | Updated | timestamp without time zone |  | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | User who updated this records |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_attributeinstanceline.m_attributeinstanceline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_attributeinstanceline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_attributeinstanceline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_attributeinstanceline.createdby → ad_user.ad_user_id | NO ACTION |
| [M_ATTRIBUTEINSTANCE](../../../source/data-model/m/m_attributeinstance.md) | m_attributeinstanceline.m_attributeinstance_uu → m_attributeinstance.m_attributeinstance_uu | CASCADE |
| [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) | m_attributeinstanceline.m_attributevalue_id → m_attributevalue.m_attributevalue_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_ATTRIBUTEINSTANCELINE : ""
  AD_ORG ||--o{ M_ATTRIBUTEINSTANCELINE : ""
  AD_USER ||--o{ M_ATTRIBUTEINSTANCELINE : ""
  M_ATTRIBUTEINSTANCE ||--o{ M_ATTRIBUTEINSTANCELINE : ""
  M_ATTRIBUTEVALUE ||--o{ M_ATTRIBUTEINSTANCELINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

18 change(s); the latest:

release: iD12 (all 15 rows).

tickets: IDEMPIERE-5859 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-02-27T16:13 | `modify_column` | M_AttributeInstanceLine_UU |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `modify_column` | M_AttributeInstanceLine_UU |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `create_table` |  |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `modify_column` | M_AttributeInstanceLine_UU |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `modify_column` | M_AttributeInstanceLine_UU |
| 2024-02-27T16:13 | `add_constraint` |  |
| 2024-02-27T16:13 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_attributeinstanceline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
