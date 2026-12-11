---
title: "TR-704 ADEMPIERE__M_RMA"
order: 1103
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8d73ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-704 ADEMPIERE__M_RMA

|  |  |
|---|---|
| ID | TR-704 |
| Input | `bronze_idem_ADEMPIERE.M_RMA` (from [ADEMPIERE.M_RMA](../../source/tables/adempiere.m_rma.md)) |
| Output | `silver_ADEMPIERE.M_RMA` — [model page](../../target/silver/tables/adempiere__m_rma.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_RMA`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `M_RMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `NAME`, `DESCRIPTION`, `INOUT_ID`, `C_ORDER_ID` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-432 | `ADEMPIERE__M_RMA`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-433 | `ADEMPIERE__M_RMA`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1554 | `silver_ADEMPIERE.M_RMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `INOUT_ID`, `ISACTIVE`, `ISAPPROVED`, `ISSOTRX`, `M_RMA_ID`, `NAME`, `PROCESSED`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2397 | `silver_ADEMPIERE.M_RMA` has one row per `M_RMA_ID`. | unique: not run |
| CON-5369 | `ADEMPIERE__M_RMA`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5370 | `ADEMPIERE__M_RMA`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5371 | `ADEMPIERE__M_RMA`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5372 | `ADEMPIERE__M_RMA`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-5373 | `ADEMPIERE__M_RMA`.`INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5374 | `ADEMPIERE__M_RMA`.`M_RMATYPE_ID` references ADEMPIERE__M_RMATYPE."M_RMATYPE_ID". | relationships → ADEMPIERE__M_RMATYPE."M_RMATYPE_ID": not run |
| CON-5375 | `ADEMPIERE__M_RMA`.`REF_RMA_ID` references ADEMPIERE__M_RMA."M_RMA_ID". | relationships → ADEMPIERE__M_RMA."M_RMA_ID": not run |
| CON-5376 | `ADEMPIERE__M_RMA`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 27 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_RMA` — [model page](../../target/silver/tables/adempiere__m_rma.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_rma-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
