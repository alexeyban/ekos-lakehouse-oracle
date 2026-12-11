---
title: "TR-370 ADEMPIERE__C_BPARTNER"
order: 769
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ee8f23
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-370 ADEMPIERE__C_BPARTNER

|  |  |
|---|---|
| ID | TR-370 |
| Input | `bronze_idem_ADEMPIERE.C_BPARTNER` (from [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md)) |
| Output | `silver_ADEMPIERE.C_BPARTNER` — [model page](../../target/silver/tables/adempiere__c_bpartner.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BPARTNER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BPARTNER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BPARTNER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISONETIME` = computed as `CASE "ISONETIME" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPROSPECT` = computed as `CASE "ISPROSPECT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISVENDOR` = computed as `CASE "ISVENDOR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISCUSTOMER` = computed as `CASE "ISCUSTOMER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISEMPLOYEE` = computed as `CASE "ISEMPLOYEE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSALESREP` = computed as `CASE "ISSALESREP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISTAXEXEMPT` = computed as `CASE "ISTAXEXEMPT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISDISCOUNTPRINTED` = computed as `CASE "ISDISCOUNTPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `SENDEMAIL` = computed as `CASE "SENDEMAIL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISPOTAXEXEMPT` = computed as `CASE "ISPOTAXEXEMPT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISMANUFACTURER` = computed as `CASE "ISMANUFACTURER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `IS1099VENDOR` = computed as `CASE "IS1099VENDOR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
24. (result) Pass through `C_BPARTNER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `NAME2`, `DESCRIPTION`, `C_BP_GROUP_ID` and 48 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-246 | `ADEMPIERE__C_BPARTNER`.`DELIVERYRULE`: accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] (from application code). | accepted_values ['A', 'F', 'L', 'M', 'O', 'R']: not run |
| BR-247 | `ADEMPIERE__C_BPARTNER`.`DELIVERYVIARULE`: accepted_values ['D', 'P', 'S'] (from application code). | accepted_values ['D', 'P', 'S']: not run |
| BR-248 | `ADEMPIERE__C_BPARTNER`.`FREIGHTCOSTRULE`: accepted_values ['C', 'F', 'I', 'L', 'U'] (from application code). | accepted_values ['C', 'F', 'I', 'L', 'U']: not run |
| BR-249 | `ADEMPIERE__C_BPARTNER`.`INVOICERULE`: accepted_values ['D', 'I', 'O', 'S'] (from application code). | accepted_values ['D', 'I', 'O', 'S']: not run |
| BR-250 | `ADEMPIERE__C_BPARTNER`.`PAYMENTRULE`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| BR-251 | `ADEMPIERE__C_BPARTNER`.`PAYMENTRULEPO`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| BR-252 | `ADEMPIERE__C_BPARTNER`.`SOCREDITSTATUS`: accepted_values ['H', 'O', 'S', 'W', 'X'] (from application code). | accepted_values ['H', 'O', 'S', 'W', 'X']: not run |
| CON-1222 | `silver_ADEMPIERE.C_BPARTNER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BP_GROUP_ID`, `IS1099VENDOR`, `ISACTIVE`, `ISCUSTOMER`, `ISEMPLOYEE`, `ISONETIME`, `ISPOTAXEXEMPT`, `ISPROSPECT`, `ISSALESREP`, `ISSUMMARY`, `ISVENDOR`, `NAME`, `SENDEMAIL`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (21 columns): not run 21 |
| CON-2066 | `silver_ADEMPIERE.C_BPARTNER` has one row per `C_BPARTNER_ID`. | unique: not run |
| CON-3870 | `ADEMPIERE__C_BPARTNER`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3871 | `ADEMPIERE__C_BPARTNER`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-3872 | `ADEMPIERE__C_BPARTNER`.`AD_ORGBP_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3873 | `ADEMPIERE__C_BPARTNER`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3874 | `ADEMPIERE__C_BPARTNER`.`BPARTNER_PARENT_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3875 | `ADEMPIERE__C_BPARTNER`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-3876 | `ADEMPIERE__C_BPARTNER`.`C_DUNNING_ID` references ADEMPIERE__C_DUNNING."C_DUNNING_ID". | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID": not run |
| CON-3877 | `ADEMPIERE__C_BPARTNER`.`C_GREETING_ID` references ADEMPIERE__C_GREETING."C_GREETING_ID". | relationships → ADEMPIERE__C_GREETING."C_GREETING_ID": not run |
| CON-3878 | `ADEMPIERE__C_BPARTNER`.`C_INVOICESCHEDULE_ID` references ADEMPIERE__C_INVOICESCHEDULE."C_INVOICESCHEDULE_ID". | relationships → ADEMPIERE__C_INVOICESCHEDULE."C_INVOICESCHEDULE_ID": not run |
| CON-3879 | `ADEMPIERE__C_BPARTNER`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |
| CON-3880 | `ADEMPIERE__C_BPARTNER`.`C_TAXGROUP_ID` references ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID". | relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID": not run |
| CON-3881 | `ADEMPIERE__C_BPARTNER`.`DEFAULT1099BOX_ID` references ADEMPIERE__C_1099BOX."C_1099BOX_ID". | relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID": not run |
| CON-3882 | `ADEMPIERE__C_BPARTNER`.`INVOICE_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-3883 | `ADEMPIERE__C_BPARTNER`.`LOGO_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-3884 | `ADEMPIERE__C_BPARTNER`.`M_DISCOUNTSCHEMA_ID` references ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID". | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID": not run |
| CON-3885 | `ADEMPIERE__C_BPARTNER`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-3886 | `ADEMPIERE__C_BPARTNER`.`PO_DISCOUNTSCHEMA_ID` references ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID". | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID": not run |
| CON-3887 | `ADEMPIERE__C_BPARTNER`.`PO_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |
| CON-3888 | `ADEMPIERE__C_BPARTNER`.`PO_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-3889 | `ADEMPIERE__C_BPARTNER`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BPARTNER_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BPARTNER` — [model page](../../target/silver/tables/adempiere__c_bpartner.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bpartner-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
