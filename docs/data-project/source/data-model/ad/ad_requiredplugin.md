---
title: "AD_REQUIREDPLUGIN"
order: 154
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.56b230
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REQUIREDPLUGIN

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_AD_RequiredPlugin`, access level 4 - System.

## Columns

10 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `AD_Client_ID` | Tenant | NUMERIC(10) | yes |  | Tenant for this installation. |
| `AD_Org_ID` | Organization | NUMERIC(10) | yes |  | Organizational entity within tenant |
| `AD_RequiredPlugin_UU` | AD_RequiredPlugin_UU | VARCHAR(36) | yes |  | AD_RequiredPlugin_UU |
| `Created` | Created | TIMESTAMP | yes |  | Date this record was created |
| `CreatedBy` | Created By | NUMERIC(10) | yes |  | User who created this records |
| `IsActive` | Active | CHAR(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `PluginExpectedState` | Expected State | VARCHAR(20) |  | `ACTIVE` ACTIVE, `INSTALLED` INSTALLED, `RESOLVED` RESOLVED, [4 more](#codes) | Expected State |
| `PluginName` | Plugin Name | VARCHAR(1000) |  |  | Plugin Name |
| `Updated` | Updated | TIMESTAMP | yes |  | Date this record was updated |
| `UpdatedBy` | Updated By | NUMERIC(10) | yes |  | User who updated this records |

key is given for 1 of 10 rows only: `AD_RequiredPlugin_UU` (PK).

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PLUGINEXPECTEDSTATE` | `ACTIVE` | ACTIVE |
| `PLUGINEXPECTEDSTATE` | `INSTALLED` | INSTALLED |
| `PLUGINEXPECTEDSTATE` | `RESOLVED` | RESOLVED |
| `PLUGINEXPECTEDSTATE` | `STARTING` | STARTING |
| `PLUGINEXPECTEDSTATE` | `STOPPING` | STOPPING |
| `PLUGINEXPECTEDSTATE` | `UNINSTALLED` | UNINSTALLED |
| `PLUGINEXPECTEDSTATE` | `UNKNOWN` | UNKNOWN |

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

24 change(s); the latest:

release: iD12 (all 15 rows).

tickets: IDEMPIERE-6471 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2025-04-14T14:28 | `create_table` |  |
| 2025-04-14T14:28 | `modify_column` | EntityType |
| 2025-04-14T14:28 | `modify_column` | PluginName |
| 2025-04-14T14:28 | `modify_column` | PluginName |
| 2025-04-14T14:28 | `modify_column` | EntityType |
| 2025-04-14T14:28 | `modify_column` | PluginName |
| 2025-04-14T14:28 | `add_constraint` |  |
| 2025-04-14T14:28 | `add_constraint` |  |
| 2025-04-14T14:28 | `add_constraint` |  |
| 2025-04-14T14:28 | `add_constraint` |  |
| 2025-04-14T14:28 | `modify_column` | PluginName |
| 2025-04-14T14:28 | `add_column` | EntityType |
| 2025-04-14T14:28 | `add_constraint` |  |
| 2025-04-14T14:28 | `modify_column` | PluginName |
| 2025-04-14T14:28 | `modify_column` | PluginName |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_requiredplugin.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
