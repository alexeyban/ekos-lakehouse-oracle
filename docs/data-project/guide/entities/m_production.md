---
title: "Production (m_production)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.66e403
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Production (m_production)

Production (`m_production`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_production.md#what-it-is" facts="64e930aebe452bd8" status="template" -->
One row is one production, identified by `m_production_id`.
<!-- /ekos:narrated -->

## Lifecycle

A production moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

Every status of Document Status (`docstatus`):

| status | meaning | role |
|---|---|---|
| `??` | Unknown |  |
| `AP` | Approved |  |
| `CL` | Closed | main path or exit |
| `CO` | Completed | main path or exit |
| `DR` | Drafted | main path or exit |
| `IN` | Invalid |  |
| `IP` | In Progress | main path or exit |
| `NA` | Not Approved |  |
| `RE` | Reversed | main path or exit |
| `VO` | Voided | main path or exit |
| `WC` | Waiting Confirmation |  |
| `WP` | Waiting Payment |  |

## Key fields

The fields a reader needs first, 12 of 41 columns; every column is on the [reference page](../../source/data-model/m/m_production.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Production | `m_production_id` | Plan for producing a product |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Project | `c_project_id` | → Project |
| refers to | Campaign | `c_campaign_id` | → Campaign |
| refers to | Activity | `c_activity_id` | → Activity |
| refers to | User Element List 1 | `user1_id` | → Account Element |
| dates | Movement Date | `movementdate` | Date a product was moved in or out of inventory |
| dates | Date Promised | `datepromised` | Date Order was promised |
| codes | Records created | `iscreated` | `N` No, `Y` Yes |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Posted (`posted`), Processed (`processed`), Process Now (`processing`), Complete (`iscomplete`), Use Production Plan (`isuseproductionplan`).

## Relationships

A production may refer to a [business partner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). A production may refer to a [sales order line](../../guide/entities/c_orderline.md) (`c_orderline_id`). A production may refer to a [project](../../guide/entities/c_project.md) (`c_project_id`). A production may refer to a [BOM &amp; formula](../../guide/entities/pp_product_bom.md) (`pp_product_bom_id`). Each production belongs to one document type (`c_doctype_id`). It refers to 9 more tables. A production has many lines (`M_PRODUCTIONLINE`). 2 table(s) point to it, among them project line, production plan.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_PRODUCTION` (incremental load), conformed in silver as [ADEMPIERE__M_PRODUCTION](../../target/silver/tables/adempiere__m_production.md) ([how it is built](../../target/transformations/TR-676-adempiere__m_production.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `m_production`; 41 column(s), 15 declared reference(s); application model `org.compiere.model.X_M_Production`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_production.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_production.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
