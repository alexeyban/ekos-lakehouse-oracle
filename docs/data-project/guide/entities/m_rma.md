---
title: "RMA (m_rma)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.412b2d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# RMA (m_rma)

RMA (`m_rma`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_rma.md#what-it-is" facts="3c2a441ee70872a7" status="template" -->
One row is one RMA, identified by `m_rma_id`. Sales Transaction (`issotrx`) splits the records: `Y` is a sales RMA, `N` a purchase RMA — filter on it to count one side only.
<!-- /ekos:narrated -->

## Lifecycle

An RMA moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 10 of 31 columns; every column is on the [reference page](../../source/data-model/m/m_rma.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | RMA | `m_rma_id` | Return Material Authorization |
| identity | Document No | `documentno` | Document sequence number of the document |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Shipment/Receipt | `inout_id` | → Shipment/Receipt |
| refers to | Order | `c_order_id` | → Order |
| refers to | Document Type | `c_doctype_id` | → Document Type |
| refers to | Sales Representative | `salesrep_id` | → User/Contact |
| money | Amount | `amt` | Amount |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |

4 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`), Processed (`processed`), Approved (`isapproved`), Sales Transaction (`issotrx`).

## Relationships

Each RMA belongs to one [Shipment/Receipt](../../guide/entities/m_inout.md) (`inout_id`). An RMA may refer to a [business partner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). An RMA may refer to an [order](../../guide/entities/c_order.md) (`c_order_id`). Each RMA belongs to one document type (`c_doctype_id`). An RMA may refer to a currency (`c_currency_id`). It refers to 2 more tables. An RMA has many lines (`M_RMALINE`). 5 table(s) point to it, among them invoice, Shipment/Receipt, m rmatax, request, request history.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_RMA` (full load), conformed in silver as [ADEMPIERE__M_RMA](../../target/silver/tables/adempiere__m_rma.md) ([how it is built](../../target/transformations/TR-704-adempiere__m_rma.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

The application requires `m_rmatype_id` but the database allows NULL there: rows written outside the application may lack them.

1 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `m_rma`; 31 column(s), 8 declared reference(s); application model `org.compiere.model.X_M_RMA`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_rma.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_rma.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
