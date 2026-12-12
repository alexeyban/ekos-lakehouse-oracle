---
title: "Data dictionary — GL"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.25533b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — GL

Every column of area **GL**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `gl_budget_id` | numeric(10,0) | no | identifier | Budget | General Ledger Budget |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `isprimary` | character(1) | no | flag | Primary | Indicates if this is the primary budget | `Y`, `N`<br>check `isprimary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `budgetstatus` | character(1) | yes | code | Budget Status | Indicates the current status of this budget | `A` = Approved; `D` = Draft |
| [GL_BUDGET](../../source/data-model/gl/gl_budget.md) | `gl_budget_uu` | character varying(36) | yes | text | GL_Budget_UU | GL_Budget_UU |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `gl_budgetcontrol_id` | numeric(10,0) | no | identifier | Budget Control | Budget Control |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `gl_budget_id` | numeric(10,0) | no | identifier | Budget | General Ledger Budget | → [GL_BUDGET](../../source/data-model/gl/gl_budget.md) |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `commitmenttype` | character(1) | no | code | Commitment Type | Create Commitment and/or Reservations for Budget Control | `A` = PO/SO Commitment &amp; Reservation; `B` = PO Commitment &amp; Reservation; `C` = PO Commitment only; `N` = None; `O` = PO/SO Commitment; `S` = SO Commitment only |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `isbeforeapproval` | character(1) | no | flag | Before Approval | The Check is before the (manual) approval | `Y`, `N`<br>check `isbeforeapproval = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `budgetcontrolscope` | character(1) | no | code | Control Scope | Scope of the Budget Control | `P` = Period only; `T` = Total; `Y` = Year To Date |
| [GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md) | `gl_budgetcontrol_uu` | character varying(36) | yes | text | GL_BudgetControl_UU | GL_BudgetControl_UU |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `gl_category_id` | numeric(10,0) | no | identifier | GL Category | General Ledger Category |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `categorytype` | character(1) | no | code | Category Type | Source of the Journal with this category | `D` = Document; `I` = Import; `M` = Manual; `S` = System generated |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `docbasetype` | character(3) | yes | text |  |  |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `gl_category_uu` | character varying(36) | yes | text | GL_Category_UU | GL_Category_UU |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `value` | character varying(60) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [GL_CATEGORY](../../source/data-model/gl/gl_category.md) | `printname` | character varying(60) | yes | text | Print Text | The label text to be printed on a document or correspondence. |  |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `gl_category_id` | numeric(10,0) | no | identifier |  |  | → [GL_CATEGORY](../../source/data-model/gl/gl_category.md) |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `gl_category_trl_uu` | character varying(36) | yes | text |  |  |  |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `name` | character varying(60) | yes | text |  |  |  |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `printname` | character varying(60) | yes | text |  |  |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `gl_distribution_id` | numeric(10,0) | no | identifier | GL Distribution | General Ledger Distribution |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `postingtype` | character(1) | yes | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_doctype_id` | numeric(10,0) | yes | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyorg` | character(1) | no | flag | Any Organization | Match any value of the Organization segment | `Y`, `N`<br>check `anyorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])`<br>check `anyorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyacct` | character(1) | no | flag | Any Account | Match any value of the Account segment | `Y`, `N`<br>check `anyacct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `account_id` | numeric(10,0) | yes | identifier | Account | Account used | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyproduct` | character(1) | no | flag | Any Product | Match any value of the Product segment | `Y`, `N`<br>check `anyproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anybpartner` | character(1) | no | flag | Any Bus.Partner | Match any value of the Business Partner segment | `Y`, `N`<br>check `anybpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyproject` | character(1) | no | flag | Any Project | Match any value of the Project segment | `Y`, `N`<br>check `anyproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anycampaign` | character(1) | no | flag | Any Campaign | Match any value of the Campaign segment | `Y`, `N`<br>check `anycampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyactivity` | character(1) | no | flag | Any Activity | Match any value of the Activity segment | `Y`, `N`<br>check `anyactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anysalesregion` | character(1) | no | flag | Any Sales Region | Match any value of the Sales Region segment | `Y`, `N`<br>check `anysalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region | Sales coverage region | → [C_SALESREGION](../../source/data-model/c/c_salesregion.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyorgtrx` | character(1) | no | flag | Any Trx Organization | Match any value of the Transaction Organization segment | `Y`, `N`<br>check `anyorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anylocto` | character(1) | no | flag | Any Location To | Match any value of the Location To segment | `Y`, `N`<br>check `anylocto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_locto_id` | numeric(10,0) | yes | identifier | Location To | Location that inventory was moved to | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anylocfrom` | character(1) | no | flag | Any Location From | Match any value of the Location From segment | `Y`, `N`<br>check `anylocfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `c_locfrom_id` | numeric(10,0) | yes | identifier | Location From | Location that inventory was moved from | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyuser1` | character(1) | no | flag | Any User 1 | Match any value of the User 1 segment | `Y`, `N`<br>check `anyuser1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `anyuser2` | character(1) | no | flag | Any User 2 | Match any value of the User 2 segment | `Y`, `N`<br>check `anyuser2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `percenttotal` | numeric | no | amount | Total Percent | Sum of the Percent details |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `isvalid` | character(1) | no | flag | Valid | Element is valid | `Y`, `N`<br>check `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `iscreatereversal` | character(1) | no | flag | Create Reversal | Indicates that reversal movement will be created, if disabled the original movement will be deleted. | `Y`, `N`<br>check `iscreatereversal = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `gl_distribution_uu` | character varying(36) | yes | text | GL_Distribution_UU | GL_Distribution_UU |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `gl_distributionline_id` | numeric(10,0) | no | identifier | GL Distribution Line | General Ledger Distribution Line |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `gl_distribution_id` | numeric(10,0) | no | identifier | GL Distribution | General Ledger Distribution | → [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `percent` | numeric | no | number | Percent | Percentage |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteorg` | character(1) | no | flag | Overwrite Organization | Overwrite the account segment Organization with the value specified | `Y`, `N`<br>check `overwriteorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])`<br>check `overwriteorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteacct` | character(1) | no | flag | Overwrite Account | Overwrite the account segment Account with the value specified | `Y`, `N`<br>check `overwriteacct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `account_id` | numeric(10,0) | yes | identifier | Account | Account used | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteproduct` | character(1) | no | flag | Overwrite Product | Overwrite the account segment Product with the value specified | `Y`, `N`<br>check `overwriteproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwritebpartner` | character(1) | no | flag | Overwrite Bus.Partner | Overwrite the account segment Business Partner with the value specified | `Y`, `N`<br>check `overwritebpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteproject` | character(1) | no | flag | Overwrite Project | Overwrite the account segment Project with the value specified | `Y`, `N`<br>check `overwriteproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwritecampaign` | character(1) | no | flag | Overwrite Campaign | Overwrite the account segment Campaign with the value specified | `Y`, `N`<br>check `overwritecampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteactivity` | character(1) | no | flag | Overwrite Activity | Overwrite the account segment Activity with the value specified | `Y`, `N`<br>check `overwriteactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwritesalesregion` | character(1) | no | flag | Overwrite Sales Region | Overwrite the account segment Sales Region with the value specified | `Y`, `N`<br>check `overwritesalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `c_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region | Sales coverage region | → [C_SALESREGION](../../source/data-model/c/c_salesregion.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteorgtrx` | character(1) | no | flag | Overwrite Trx Organization | Overwrite the account segment Transaction Organization with the value specified | `Y`, `N`<br>check `overwriteorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization |  |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwritelocto` | character(1) | no | flag | Overwrite Location To | Overwrite the account segment Location From with the value specified | `Y`, `N`<br>check `overwritelocto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `c_locto_id` | numeric(10,0) | yes | identifier | Location To | Location that inventory was moved to | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwritelocfrom` | character(1) | no | flag | Overwrite Location From | Overwrite the account segment Location From with the value specified | `Y`, `N`<br>check `overwritelocfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `c_locfrom_id` | numeric(10,0) | yes | identifier | Location From | Location that inventory was moved from | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteuser1` | character(1) | no | flag | Overwrite User1 | Overwrite the account segment User 1 with the value specified | `Y`, `N`<br>check `overwriteuser1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `overwriteuser2` | character(1) | no | flag | Overwrite User2 | Overwrite the account segment User 2 with the value specified | `Y`, `N`<br>check `overwriteuser2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `gl_distributionline_uu` | character varying(36) | yes | text | GL_DistributionLine_UU | GL_DistributionLine_UU |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `gl_fund_id` | numeric(10,0) | no | identifier | GL Fund | General Ledger Funds Control |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `amt` | numeric | no | amount | Amount | Amount |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `datefrom` | timestamp without time zone | yes | timestamp | Date From | Starting date for a range |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `dateto` | timestamp without time zone | yes | timestamp | Date To | End date of a date range |  |
| [GL_FUND](../../source/data-model/gl/gl_fund.md) | `gl_fund_uu` | character varying(36) | yes | text | GL_Fund_UU | GL_Fund_UU |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `gl_fundrestriction_id` | numeric(10,0) | no | identifier | Fund Restriction | Restriction of Funds |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `gl_fund_id` | numeric(10,0) | no | identifier | GL Fund | General Ledger Funds Control | → [GL_FUND](../../source/data-model/gl/gl_fund.md) |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `c_elementvalue_id` | numeric(10,0) | no | identifier | Account Element | Account Element | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md) | `gl_fundrestriction_uu` | character varying(36) | yes | text | GL_FundRestriction_UU | GL_FundRestriction_UU |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `gl_journal_id` | numeric(10,0) | no | identifier | Journal | General Ledger Journal |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `c_doctype_id` | numeric(10,0) | no | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `documentno` | character varying(30) | no | text | Document No | Document sequence number of the document |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `docstatus` | character(2) | no | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/gl/gl_journal.md#codes) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `docaction` | character(2) | no | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/gl/gl_journal.md#codes) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `isapproved` | character(1) | no | flag | Approved | Indicates if this document requires approval | `Y`, `N`<br>check `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `isprinted` | character(1) | no | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `description` | character varying(255) | no | text | Description | Optional short description of the record |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `postingtype` | character(1) | no | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `gl_budget_id` | numeric(10,0) | yes | identifier | Budget | General Ledger Budget | → [GL_BUDGET](../../source/data-model/gl/gl_budget.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `gl_category_id` | numeric(10,0) | no | identifier | GL Category | General Ledger Category | → [GL_CATEGORY](../../source/data-model/gl/gl_category.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `datedoc` | timestamp without time zone | no | timestamp | Document Date | Date of the Document |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `dateacct` | timestamp without time zone | no | timestamp | Account Date | Accounting Date |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `c_period_id` | numeric(10,0) | no | identifier | Period | Period of the Calendar | → [C_PERIOD](../../source/data-model/c/c_period.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `c_currency_id` | numeric(10,0) | yes | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `currencyrate` | numeric | no | number | Rate | Currency Conversion Rate |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `gl_journalbatch_id` | numeric(10,0) | yes | identifier | Journal Batch | General Ledger Journal Batch | → [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `totaldr` | numeric | no | amount | Total Debit | Total debit in document currency |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `totalcr` | numeric | no | amount | Total Credit | Total Credit in document currency |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `controlamt` | numeric | yes | amount | Control Amount | If not zero, the Debit amount of the document must be equal this amount |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `posted` | character(1) | no | flag | Posted | Posting status | `Y`, `N` |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `c_conversiontype_id` | numeric(10,0) | no | identifier | Currency Type | Currency Conversion Rate Type | → [C_CONVERSIONTYPE](../../source/data-model/c/c_conversiontype.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `reversal_id` | numeric(10,0) | yes | identifier | Reversal ID | ID of document reversal | → [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `processedon` | numeric | yes | number | Processed On | The date+time (expressed in decimal format) when the document has been processed |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `gl_journal_uu` | character varying(36) | yes | text | GL_Journal_UU | GL_Journal_UU |  |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `copyfrom` | character(1) | yes | text | Copy From | Copy From Record |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `gl_journalbatch_id` | numeric(10,0) | no | identifier | Journal Batch | General Ledger Journal Batch |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `documentno` | character varying(30) | no | text | Document No | Document sequence number of the document |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `description` | character varying(255) | no | text | Description | Optional short description of the record |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `postingtype` | character(1) | no | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `gl_category_id` | numeric(10,0) | yes | identifier | GL Category | General Ledger Category | → [GL_CATEGORY](../../source/data-model/gl/gl_category.md) |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `datedoc` | timestamp without time zone | yes | timestamp | Document Date | Date of the Document |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `dateacct` | timestamp without time zone | yes | timestamp | Account Date | Accounting Date |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `c_period_id` | numeric(10,0) | yes | identifier | Period | Period of the Calendar | → [C_PERIOD](../../source/data-model/c/c_period.md) |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `c_currency_id` | numeric(10,0) | yes | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `totaldr` | numeric | no | amount | Total Debit | Total debit in document currency |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `totalcr` | numeric | no | amount | Total Credit | Total Credit in document currency |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `controlamt` | numeric | yes | amount | Control Amount | If not zero, the Debit amount of the document must be equal this amount |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N`<br>check `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `copyfrom` | character(1) | yes | text | Copy From | Copy From Record |  |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `c_doctype_id` | numeric(10,0) | no | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `docstatus` | character(2) | no | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/gl/gl_journalbatch.md#codes) |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `docaction` | character(2) | no | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/gl/gl_journalbatch.md#codes) |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `isapproved` | character(1) | yes | flag | Approved | Indicates if this document requires approval | `Y`, `N` |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `reversal_id` | numeric(10,0) | yes | identifier | Reversal ID | ID of document reversal | → [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) |
| [GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md) | `gl_journalbatch_uu` | character varying(36) | yes | text | GL_JournalBatch_UU | GL_JournalBatch_UU |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `gl_journalgenerator_id` | numeric(10,0) | no | identifier | GL Journal Generator | GL Journal Generator |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `c_elementvalueadjustdr_id` | numeric(10,0) | yes | identifier | Account Adjust DR | Account Adjust DR | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `c_elementvalueadjustcr_id` | numeric(10,0) | yes | identifier | Account Adjust CR | Account Adjust CR | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `c_doctype_id` | numeric(10,0) | yes | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `gl_category_id` | numeric(10,0) | yes | identifier | GL Category | General Ledger Category | → [GL_CATEGORY](../../source/data-model/gl/gl_category.md) |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `generategljournal` | character(1) | yes | text | Generate GL Journal | Generate GL Journal |  |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `c_acctschema_id` | numeric(10,0) | yes | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `postingtype` | character(1) | yes | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) | `gl_journalgenerator_uu` | character varying(36) | yes | text | GL_JournalGenerator_UU | GL_JournalGenerator_UU |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `gl_journalgeneratorline_id` | numeric(10,0) | no | identifier | Generator Line | Generator Line |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `gl_journalgenerator_id` | numeric(10,0) | no | identifier | GL Journal Generator | GL Journal Generator | → [GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md) |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `c_elementvaluedr_id` | numeric(10,0) | yes | identifier | Account DR | Account DR | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `c_elementvaluecr_id` | numeric(10,0) | yes | identifier | Account CR | Account CR | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `bpdimensiontype` | character(1) | yes | code | Type of BP Dimension | Type of BP Dimension | `C` = Column; `F` = Fixed; `S` = Same |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `bpcolumn` | character varying(124) | yes | text | BP Column | BP Column |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `iscopyalldimensions` | character(1) | no | flag | Copy All Dimensions | Copy All Dimensions | `Y`, `N`<br>check `iscopyalldimensions = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `issameproduct` | character(1) | no | flag | Same Product | Same Product | `Y`, `N`<br>check `issameproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `amtmultiplier` | numeric | yes | amount | Multiplier Amount | Multiplier Amount for generating commissions |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `roundfactor` | numeric(10,0) | yes | number | Round Factor | Round Factor |  |
| [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) | `gl_journalgeneratorline_uu` | character varying(36) | yes | text | GL_JournalGeneratorLine_UU | GL_JournalGeneratorLine_UU |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `gl_journalgeneratorsource_id` | numeric(10,0) | no | identifier | Generator Source | Generator Source |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `gl_journalgeneratorline_id` | numeric(10,0) | no | identifier | Generator Line | Generator Line | → [GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md) |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `c_elementvalue_id` | numeric(10,0) | no | identifier | Account Element | Account Element | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `amtmultiplier` | numeric | no | amount | Multiplier Amount | Multiplier Amount for generating commissions |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `roundfactor` | numeric(10,0) | yes | number | Round Factor | Round Factor |  |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `gl_category_id` | numeric(10,0) | yes | identifier | GL Category | General Ledger Category | → [GL_CATEGORY](../../source/data-model/gl/gl_category.md) |
| [GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md) | `gl_journalgeneratorsource_uu` | character varying(36) | yes | text | GL_JournalGeneratorSource_UU | GL_JournalGeneratorSource_UU |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `gl_journalline_id` | numeric(10,0) | no | identifier | Journal Line | General Ledger Journal Line |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `gl_journal_id` | numeric(10,0) | no | identifier | Journal | General Ledger Journal | → [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `isgenerated` | character(1) | no | flag | Generated | This Line is generated | `Y`, `N`<br>check `isgenerated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `amtsourcedr` | numeric | no | amount | Source Debit | Source Debit Amount |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `amtsourcecr` | numeric | no | amount | Source Credit | Source Credit Amount |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_currency_id` | numeric(10,0) | no | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `currencyrate` | numeric | no | number | Rate | Currency Conversion Rate |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `dateacct` | timestamp without time zone | no | timestamp | Account Date | Accounting Date |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `amtacctdr` | numeric | no | amount | Accounted Debit | Accounted Debit Amount |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `amtacctcr` | numeric | no | amount | Accounted Credit | Accounted Credit Amount |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_uom_id` | numeric(10,0) | yes | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_validcombination_id` | numeric(10,0) | yes | identifier | Combination | Valid Account Combination | → [C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_conversiontype_id` | numeric(10,0) | no | identifier | Currency Type | Currency Conversion Rate Type | → [C_CONVERSIONTYPE](../../source/data-model/c/c_conversiontype.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `a_processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `a_asset_group_id` | numeric(10,0) | yes | identifier | Asset Group | Group of Assets | → [A_ASSET_GROUP](../../source/data-model/a/a_asset_group.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `a_asset_id` | numeric(10,0) | yes | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `a_createasset` | character(1) | yes | flag | Create Asset | Create Asset | `Y`, `N`<br>check `a_createasset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `a_processed` | character(1) | yes | flag | Processed | Processed | `Y`, `N`<br>check `a_processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `gl_journalline_uu` | character varying(36) | yes | text | GL_JournalLine_UU | GL_JournalLine_UU |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization |  |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `account_id` | numeric(10,0) | yes | identifier | Account | Account used | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_locfrom_id` | numeric(10,0) | yes | identifier | Location From | Location that inventory was moved from | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_locto_id` | numeric(10,0) | yes | identifier | Location To | Location that inventory was moved to | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region | Sales coverage region | → [C_SALESREGION](../../source/data-model/c/c_salesregion.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `c_subacct_id` | numeric(10,0) | yes | identifier | Sub Account | Sub account for Element Value | → [C_SUBACCT](../../source/data-model/c/c_subacct.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `alias_validcombination_id` | numeric(10,0) | yes | identifier | Alias List | Valid Account Alias List | → [C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) |
