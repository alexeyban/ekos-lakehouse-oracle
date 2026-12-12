---
title: "PA_REPORTCOLUMN"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.741c82
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_REPORTCOLUMN

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportColumn`, access level 7 - System - Client - Org.

## Columns

59 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_reportcolumn_id` | Report Column | numeric(10,0) | PK | yes |  | Column in Report |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `pa_reportcolumnset_id` | Report Column Set | numeric(10,0) | → [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) | yes |  | Collection of Columns for Report |
| `name` | Name | character varying(255) |  | yes |  | Alphanumeric identifier of the entity |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'Y'::bpchar` |
| `postingtype` | Posting Type | character(1) |  | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `gl_budget_id` | Budget | numeric(10,0) | → [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  | General Ledger Budget |
| `columntype` | Column Type | character(1) |  | yes | `C` Calculation, `R` Relative Period, `S` Segment Value | Column Type |
| `relativeperiod` | Relative Period | numeric(10,0) |  |  |  | Period offset (0 is current) |
| `currencytype` | Currency Type | character(1) |  |  | `A` Accounting Currency, `S` Source Currency | Currency Type |
| `calculationtype` | Calculation | character(1) |  |  | `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), [1 more](#codes) | Calculation |
| `amounttype` |  | character(2) |  |  |  |  |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `isadhocconversion` | Ad hoc Conversion | character(1) |  |  | `Y` yes, `N` no | Perform conversion for all amounts to currency; default `'N'::bpchar` |
| `oper_1_id` | Operand 1 | numeric(10,0) | → [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) |  |  | First operand for calculation |
| `oper_2_id` | Operand 2 | numeric(10,0) | → [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) (code) |  |  | Second operand for calculation |
| `elementtype` | Type | character(2) |  |  | `AC` Account, `AY` Activity, `BP` BPartner, [14 more](#codes) | Element Type (account or user defined) |
| `org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Organizational entity within tenant |
| `c_elementvalue_id` | Account Element | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account Element |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `userelement1_id` | User Column 1 | numeric(10,0) |  |  |  | User defined accounting Element |
| `userelement2_id` | User Column 2 | numeric(10,0) |  |  |  | User defined accounting Element |
| `isincludenullsorg` | Include Nulls in Org | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the organization; default `'N'::bpchar` |
| `isincludenullselementvalue` | Include Nulls in Account | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the account; default `'N'::bpchar` |
| `isincludenullsbpartner` | Include Nulls in BPartner | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the business partner; default `'N'::bpchar` |
| `isincludenullsproduct` | Include Nulls in Product | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the product; default `'N'::bpchar` |
| `isincludenullslocation` | Include Nulls in Location | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the location; default `'N'::bpchar` |
| `isincludenullsproject` | Include Nulls in Project | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the project; default `'N'::bpchar` |
| `isincludenullssalesregion` | Include Nulls in Sales Region | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the sales region; default `'N'::bpchar` |
| `isincludenullsactivity` | Include Nulls in Activity | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the activity; default `'N'::bpchar` |
| `isincludenullscampaign` | Include Nulls in Campaign | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the campaign; default `'N'::bpchar` |
| `isincludenullsuserelement1` | Include Nulls in User Element 1 | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the user element 1; default `'N'::bpchar` |
| `isincludenullsuserelement2` | Include Nulls in User Element 2 | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the user element 2; default `'N'::bpchar` |
| `factor` | Factor | character(1) |  |  | `M` Million, `k` Thousand | Scaling factor. |
| `formatpattern` | Format Pattern | character varying(22) |  |  |  | The pattern used to format a number or date. |
| `isincludenullsorgtrx` | Include Nulls in Org Trx | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the organization transaction; default `'N'::bpchar` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `paperiodtype` | Period Type | character(1) |  |  | `N` Natural, `P` Period, `T` Total, [1 more](#codes) | PA Period Type; default `'P'::bpchar` |
| `paamounttype` | Amount Type | character(1) |  |  | `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, [3 more](#codes) | PA Amount Type for reporting; default `'B'::bpchar` |
| `pa_reportcolumn_uu` | PA_ReportColumn_UU | character varying(36) |  |  |  | PA_ReportColumn_UU; default `NULL::character varying` |
| `oper_2_linename` | Operand 2 Line Name | character varying(512) |  |  |  | Name of the financial report line to take values from; default `NULL::character varying` |
| `isallowoppositesign` | Allow Opposite Sign | character(1) |  |  | `Y` yes, `N` no | Allow column values to be displayed with the opposite sign; default `'N'::bpchar` |
| `relativeperiodto` | Relative Period To | numeric |  |  |  | Period offset (0 is current) |
| `roundfactor` | Round Factor | numeric(10,0) |  |  |  | Round Factor; default `NULL::numeric` |
| `multiplier` | Multiplier | numeric |  |  |  | Type Multiplier (Credit = -1) |

## Check constraints

| name | expression |
|---|---|
| `pa_reportcolumn.pa_reportcolumn_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isadhocconversion_check` | `isadhocconversion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isallowoppositesign_check` | `isallowoppositesign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsactivity_check` | `isincludenullsactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsbpartner_check` | `isincludenullsbpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullscampaign_check` | `isincludenullscampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullselementvalue_check` | `isincludenullselementvalue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullslocation_check` | `isincludenullslocation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsorg_check` | `isincludenullsorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsorgtrx_check` | `isincludenullsorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsproduct_check` | `isincludenullsproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsproject_check` | `isincludenullsproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullssalesregion_check` | `isincludenullssalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsuserelement1_check` | `isincludenullsuserelement1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsuserelement2_check` | `isincludenullsuserelement2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pa_reportcolumn.org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | pa_reportcolumn.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pa_reportcolumn.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | pa_reportcolumn.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | pa_reportcolumn.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | pa_reportcolumn.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | pa_reportcolumn.c_location_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pa_reportcolumn.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | pa_reportcolumn.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | pa_reportcolumn.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pa_reportcolumn.m_product_id → m_product.m_product_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.oper_1_id → pa_reportcolumn.pa_reportcolumn_id | SET NULL |
| [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) | pa_reportcolumn.pa_reportcolumnset_id → pa_reportcolumnset.pa_reportcolumnset_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.oper_1_id → pa_reportcolumn.pa_reportcolumn_id | SET NULL |
| [PA_REPORTCOLUMN_TRL](../../../source/data-model/pa/pa_reportcolumn_trl.md) | pa_reportcolumn_trl.pa_reportcolumn_id → pa_reportcolumn.pa_reportcolumn_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ PA_REPORTCOLUMN : ""
  C_ACTIVITY ||--o{ PA_REPORTCOLUMN : ""
  C_BPARTNER ||--o{ PA_REPORTCOLUMN : ""
  C_CAMPAIGN ||--o{ PA_REPORTCOLUMN : ""
  C_CURRENCY ||--o{ PA_REPORTCOLUMN : ""
  C_ELEMENTVALUE ||--o{ PA_REPORTCOLUMN : ""
  C_LOCATION ||--o{ PA_REPORTCOLUMN : ""
  C_PROJECT ||--o{ PA_REPORTCOLUMN : ""
  C_SALESREGION ||--o{ PA_REPORTCOLUMN : ""
  GL_BUDGET ||--o{ PA_REPORTCOLUMN : ""
  M_PRODUCT ||--o{ PA_REPORTCOLUMN : ""
  PA_REPORTCOLUMN ||--o{ PA_REPORTCOLUMN : ""
  PA_REPORTCOLUMN ||--o{ PA_REPORTCOLUMN_TRL : ""
  PA_REPORTCOLUMNSET ||--o{ PA_REPORTCOLUMN : ""
```

## Codes

The values the application's code names for 8 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CALCULATIONTYPE` | `A` | Add (Op1+Op2) |
| `CALCULATIONTYPE` | `P` | Percentage (Op1 of Op2) |
| `CALCULATIONTYPE` | `R` | Add Range (Op1 to Op2) |
| `CALCULATIONTYPE` | `S` | Subtract (Op1-Op2) |
| `COLUMNTYPE` | `C` | Calculation |
| `COLUMNTYPE` | `R` | Relative Period |
| `COLUMNTYPE` | `S` | Segment Value |
| `CURRENCYTYPE` | `A` | Accounting Currency |
| `CURRENCYTYPE` | `S` | Source Currency |
| `ELEMENTTYPE` | `AC` | Account |
| `ELEMENTTYPE` | `AY` | Activity |
| `ELEMENTTYPE` | `BP` | BPartner |
| `ELEMENTTYPE` | `CO` | Combination |
| `ELEMENTTYPE` | `LF` | Location From |
| `ELEMENTTYPE` | `LT` | Location To |
| `ELEMENTTYPE` | `MC` | Campaign |
| `ELEMENTTYPE` | `OO` | Organization |
| `ELEMENTTYPE` | `OT` | Org Trx |
| `ELEMENTTYPE` | `PJ` | Project |
| `ELEMENTTYPE` | `PR` | Product |
| `ELEMENTTYPE` | `SA` | Sub Account |
| `ELEMENTTYPE` | `SR` | Sales Region |
| `ELEMENTTYPE` | `U1` | User Element List 1 |
| `ELEMENTTYPE` | `U2` | User Element List 2 |
| `ELEMENTTYPE` | `X1` | User Column 1 |
| `ELEMENTTYPE` | `X2` | User Column 2 |
| `FACTOR` | `M` | Million |
| `FACTOR` | `k` | Thousand |
| `PAAMOUNTTYPE` | `B` | Balance (expected sign) |
| `PAAMOUNTTYPE` | `C` | Credit Only |
| `PAAMOUNTTYPE` | `D` | Debit Only |
| `PAAMOUNTTYPE` | `Q` | Quantity (expected sign) |
| `PAAMOUNTTYPE` | `R` | Quantity (accounted sign) |
| `PAAMOUNTTYPE` | `S` | Balance (accounted sign) |
| `PAPERIODTYPE` | `N` | Natural |
| `PAPERIODTYPE` | `P` | Period |
| `PAPERIODTYPE` | `T` | Total |
| `PAPERIODTYPE` | `Y` | Year |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

61 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-10-11T17:20 | i9 | `add_column` | RoundFactor | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | Multiplier | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | Multiplier | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | RoundFactor | IDEMPIERE-5445 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Name | IDEMPIERE-4550 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Name | IDEMPIERE-4550 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_reportcolumn.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
