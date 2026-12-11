---
title: "M_ATTRIBUTEINSTANCELINE"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.eaa183
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_ATTRIBUTEINSTANCELINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_AttributeInstanceLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `m_attributeinstanceline_id` | numeric(10,0) | PK | yes | Attribute Instance Values |  |  |  |
| `m_attributeinstanceline_uu` | character varying(36) |  | yes | M_AttributeInstanceLine_UU |  |  |  |
| `m_attributeinstance_uu` | character varying(36) |  | yes | M_AttributeInstance_UU |  |  |  |
| `m_attributevalue_id` | numeric(10,0) |  | yes | Attribute Value | [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-02-27T16:13 | iD12 | `modify_column` | M_AttributeInstanceLine_UU | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `modify_column` | M_AttributeInstanceLine_UU | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `create_table` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `modify_column` | M_AttributeInstanceLine_UU | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `modify_column` | M_AttributeInstanceLine_UU | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |
| 2024-02-27T16:13 | iD12 | `add_constraint` |  | IDEMPIERE-5859 |

## Notes

<!-- ekos:manual id="table.m_attributeinstanceline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
