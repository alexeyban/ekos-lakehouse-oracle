---
title: "AD_IMPORTTEMPLATE"
order: 60
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.57fefb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_IMPORTTEMPLATE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ImportTemplate`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_importtemplate_id` | numeric(10,0) | PK | yes | Import Template |  |  |  |
| `ad_importtemplate_uu` | character varying(36) |  |  | AD_ImportTemplate_UU |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_tab_id` | numeric(10,0) |  | yes | Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `ad_window_id` | numeric(10,0) |  | yes | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `characterset` | character varying(20) |  | yes | Character Set |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `csvaliasheader` | character varying(2000) |  |  | CSV Alias Header |  |  |  |
| `csvheader` | character varying(2000) |  | yes | CSV Header |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `separatorchar` | character varying(1) |  | yes | Separator Character |  |  |  |
| `quotechar` | character varying(1) |  | yes | Quote Char |  |  |  |
| `importtemplatetype` | character varying(4) |  | yes | Import Template Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_importtemplate.ad_importtemplate_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_importtemplate.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_importtemplate.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_importtemplate.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_importtemplate.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_importtemplate.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) | ad_importtemplateaccess.ad_importtemplate_id → ad_importtemplate.ad_importtemplate_id | NO ACTION |
| [AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) | ad_importtemplateaccess.AD_ImportTemplate_ID → ad_importtemplate.ad_importtemplate_id |  |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_IMPORTTEMPLATE : ""
  AD_IMPORTTEMPLATE ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_ORG ||--o{ AD_IMPORTTEMPLATE : ""
  AD_TAB ||--o{ AD_IMPORTTEMPLATE : ""
  AD_USER ||--o{ AD_IMPORTTEMPLATE : ""
  AD_WINDOW ||--o{ AD_IMPORTTEMPLATE : ""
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

50 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-03-26T22:47 | iD11 | `add_column` | ImportTemplateType | IDEMPIERE-6040 |
| 2024-03-26T22:47 | iD11 | `add_column` | QuoteChar | IDEMPIERE-6040 |
| 2024-03-26T22:47 | iD11 | `add_column` | SeparatorChar | IDEMPIERE-6040 |
| 2024-03-26T22:47 | iD11 | `add_column` | ImportTemplateType | IDEMPIERE-6040 |
| 2024-03-26T22:47 | iD11 | `add_column` | QuoteChar | IDEMPIERE-6040 |
| 2024-03-26T22:47 | iD11 | `add_column` | SeparatorChar | IDEMPIERE-6040 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CSVALIASHEADER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_IMPORTTEMPLATE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CHARACTERSET | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CSVHEADER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `modify_column` | CharacterSet | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `modify_column` | CSVHeader | IDEMPIERE-2113 |

## Notes

<!-- ekos:manual id="table.ad_importtemplate.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
