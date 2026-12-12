---
title: "AD_IMPORTTEMPLATE"
order: 60
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.71552a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_IMPORTTEMPLATE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ImportTemplate`, access level 7 - System - Client - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_importtemplate_id` | Import Template | numeric(10,0) | PK | yes |  | Import Template |
| `ad_importtemplate_uu` | AD_ImportTemplate_UU | character varying(36) |  |  |  | AD_ImportTemplate_UU; default `NULL::character varying` |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) | yes |  | Tab within a Window; default `NULL::numeric` |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | yes |  | Data entry or display window; default `NULL::numeric` |
| `characterset` | Character Set | character varying(20) |  | yes |  | Character Set; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User who created this records |
| `csvaliasheader` | CSV Alias Header | character varying(2000) |  |  |  | CSV Alias Header; default `NULL::character varying` |
| `csvheader` | CSV Header | character varying(2000) |  | yes |  | CSV Header; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `separatorchar` | Separator Character | character varying(1) |  | yes |  | Separator Character; default `','::character varying` |
| `quotechar` | Quote Char | character varying(1) |  | yes |  | Quote Char; default `'"'::character varying` |
| `importtemplatetype` | Import Template Type | character varying(4) |  | yes | `CSV` Comma-separated values (CSV), `XLS` XLS, `XLSX` Excel (XLS/XLSX) | Import Template Type; default `'CSV'::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `IMPORTTEMPLATETYPE` | `CSV` | Comma-separated values (CSV) |
| `IMPORTTEMPLATETYPE` | `XLS` | XLS |
| `IMPORTTEMPLATETYPE` | `XLSX` | Excel (XLS/XLSX) |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_importtemplate.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
