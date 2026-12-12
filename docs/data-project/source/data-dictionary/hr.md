---
title: "Data dictionary — HR"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.06e681
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — HR

Every column of area **HR**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `ad_rule_id` | numeric(10,0) | yes | identifier | Rule | Rule | → [AD_RULE](../../source/data-model/ad/ad_rule.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `amount` | numeric | yes | amount | Amount | Amount in a defined currency |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `columntype` | character(1) | yes | code | Column Type | Column Type | `A` = Amount; `D` = Date; `Q` = Quantity; `T` = Text |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_attribute_acct` | numeric(10,0) | yes | identifier | Payroll Attribute Account | Payroll Attribute Account | → [C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_attribute_id` | numeric(10,0) | no | identifier | Payroll Employee Attribute | Payroll Employee Attribute |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_concept_id` | numeric(10,0) | no | identifier | Payroll Concept | Payroll Concept | → [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_department_id` | numeric(10,0) | yes | identifier | Payroll Department | Payroll Department | → [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_employee_id` | numeric(10,0) | yes | identifier | Payroll Employee | Payroll Employee | → [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_job_id` | numeric(10,0) | yes | identifier | Payroll Job | Payroll Job | → [HR_JOB](../../source/data-model/hr/hr_job.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_payroll_id` | numeric(10,0) | yes | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `isprinted` | character(1) | yes | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `maxvalue` | numeric(10,0) | yes | number | Max Value | Max Value |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `minvalue` | numeric(10,0) | yes | number | Min Value | Min Value |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `servicedate` | timestamp without time zone | yes | timestamp | Service date | Date service was provided |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `textmsg` | character varying(255) | yes | text | Text Message | Text Message |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `validfrom` | timestamp without time zone | no | timestamp | Valid from | Valid from including this date (first day) |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [HR_ATTRIBUTE](../../source/data-model/hr/hr_attribute.md) | `hr_attribute_uu` | character varying(36) | yes | text | HR_Attribute_UU | HR_Attribute_UU |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `accountsign` | character(1) | yes | code | Account Sign | Indicates the Natural Sign of the Account as a Debit or Credit | `C` = Credit; `D` = Debit; `N` = Natural |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `isreadwrite` | character(1) | yes | flag | Read Write | Field is read / write | `Y`, `N`<br>check `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `isreceipt` | character(1) | yes | flag | Receipt | This is a sales transaction (receipt) | `Y`, `N`<br>check `isreceipt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `ispaid` | character(1) | yes | flag | Paid | The document is fully paid | `Y`, `N`<br>check `ispaid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `hr_concept_category_id` | numeric(10,0) | yes | identifier | Payroll Concept Category | Payroll Concept Category | → [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `hr_concept_id` | numeric(10,0) | no | identifier | Payroll Concept | Payroll Concept |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `hr_department_id` | numeric(10,0) | yes | identifier | Payroll Department | Payroll Department | → [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `hr_job_id` | numeric(10,0) | yes | identifier | Payroll Job | Payroll Job | → [HR_JOB](../../source/data-model/hr/hr_job.md) |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `hr_payroll_id` | numeric(10,0) | yes | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `isemployee` | character(1) | yes | flag | Employee | Indicates if  this Business Partner is an employee | `Y`, `N`<br>check `isemployee = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `isprinted` | character(1) | yes | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `isregistered` | character(1) | yes | flag | Registered | The application is registered. | `Y`, `N`<br>check `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `type` | character(1) | no | code | Type | Type of Validation (SQL, Java Script, Java Language) | `C` = Concept; `E` = Rule Engine; `I` = Information; `R` = Reference |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `isdefault` | character(1) | yes | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `columntype` | character(1) | no | code | Column Type | Column Type | `A` = Amount; `D` = Date; `Q` = Quantity; `T` = Text |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) | `hr_concept_uu` | character varying(36) | yes | text | HR_Concept_UU | HR_Concept_UU |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `c_bp_group_id` | numeric(10,0) | yes | identifier | Business Partner Group | Business Partner Group | → [C_BP_GROUP](../../source/data-model/c/c_bp_group.md) |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `isbalancing` | character(1) | yes | flag | Balancing | All transactions within an element value must balance (e.g. cost centers) | `Y`, `N`<br>check `isbalancing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `hr_concept_acct_id` | numeric(10,0) | no | identifier | Payroll Concept Account | Payroll Concept Account |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `hr_concept_id` | numeric(10,0) | no | identifier | Payroll Concept | Payroll Concept | → [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `hr_revenue_acct` | numeric(10,0) | no | number | Payroll Revenue Account | Payroll Revenue Account |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `hr_expense_acct` | numeric(10,0) | no | identifier | Payroll Expense Account | Payroll Expense Account | → [C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md) | `hr_concept_acct_uu` | character varying(36) | yes | text | HR_Concept_Acct_UU | HR_Concept_Acct_UU |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `hr_concept_acct` | numeric(10,0) | yes | identifier | Payroll Concept Account | Payroll Concept Account | → [C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `hr_concept_category_id` | numeric(10,0) | no | identifier | Payroll Concept Category | Payroll Concept Category |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `isdefault` | character(1) | yes | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) | `hr_concept_category_uu` | character varying(36) | yes | text | HR_Concept_Category_UU | HR_Concept_Category_UU |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `hr_contract_id` | numeric(10,0) | no | identifier | Payroll Contract | Payroll Contract |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `netdays` | numeric(10,0) | yes | number | Net Days | Net Days in which payment is due |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) | `hr_contract_uu` | character varying(36) | yes | text | HR_Contract_UU | HR_Contract_UU |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `hr_department_id` | numeric(10,0) | no | identifier | Payroll Department | Payroll Department |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) | `hr_department_uu` | character varying(36) | yes | text | HR_Department_UU | HR_Department_UU |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `code` | character varying(1) | yes | text | Validation code | Validation Code |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `name` | character varying(30) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `c_bpartner_id` | numeric(10,0) | no | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `enddate` | timestamp without time zone | yes | timestamp | End Date | Last effective date (inclusive) |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `hr_department_id` | numeric(10,0) | no | identifier | Payroll Department | Payroll Department | → [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `hr_employee_id` | numeric(10,0) | no | identifier | Payroll Employee | Payroll Employee |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `hr_job_id` | numeric(10,0) | no | identifier | Payroll Job | Payroll Job | → [HR_JOB](../../source/data-model/hr/hr_job.md) |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `hr_payroll_id` | numeric(10,0) | yes | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `name2` | character varying(30) | yes | text | Name 2 | Additional Name |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `nationalcode` | character varying(60) | yes | text | National Code | National Code |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `sscode` | character varying(60) | yes | text | Social Security Code | Social Security Code |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `startdate` | timestamp without time zone | no | timestamp | Start Date | First effective day (inclusive) |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) | `hr_employee_uu` | character varying(36) | yes | text | HR_Employee_UU | HR_Employee_UU |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `hr_department_id` | numeric(10,0) | yes | identifier | Payroll Department | Payroll Department | → [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `hr_job_id` | numeric(10,0) | no | identifier | Payroll Job | Payroll Job |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `isparent` | character(1) | yes | flag | Parent link column | This column is a link to the parent table (e.g. header from lines) - incl. Association key columns | `Y`, `N`<br>check `isparent = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `jobcant` | numeric(10,0) | yes | number | Job Qty | Job Qty |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `next_job_id` | numeric(10,0) | yes | identifier | Next Job | Next Job | → [HR_JOB](../../source/data-model/hr/hr_job.md) |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `supervisor_id` | numeric(10,0) | yes | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_JOB](../../source/data-model/hr/hr_job.md) | `hr_job_uu` | character varying(36) | yes | text | HR_Job_UU | HR_Job_UU |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `hr_department_id` | numeric(10,0) | yes | identifier | Payroll Department | Payroll Department | → [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `hr_employee_id` | numeric(10,0) | yes | identifier | Payroll Employee | Payroll Employee | → [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `hr_listtype_id` | numeric(10,0) | yes | identifier | Payroll List Type | Payroll List Type | → [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `hr_list_id` | numeric(10,0) | no | identifier | Payroll List | Payroll List |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `hr_payroll_id` | numeric(10,0) | yes | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `isemployee` | character(1) | yes | flag | Employee | Indicates if  this Business Partner is an employee | `Y`, `N`<br>check `isemployee = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_LIST](../../source/data-model/hr/hr_list.md) | `hr_list_uu` | character varying(36) | yes | text | HR_List_UU | HR_List_UU |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_1` | numeric | yes | number | Col_1 | Col_1 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_2` | numeric | yes | number | Col_2 | Col_2 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_3` | numeric | yes | number | Col_3 | Col_3 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_4` | numeric | yes | number | Col_4 | Col_4 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_5` | numeric | yes | number | Col_5 | Col_5 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_6` | numeric | yes | number | Col_6 | Col_6 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_7` | numeric | yes | number | Col_7 | Col_7 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `col_8` | numeric | yes | number | Col_8 | Col_8 |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `hr_listline_id` | numeric(10,0) | no | identifier | Payroll List Line | Payroll List Line |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `hr_listversion_id` | numeric(10,0) | yes | identifier | Payroll List Version | Payroll List Version | → [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `maxvalue` | numeric | no | number | Max Value | Max Value |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `minvalue` | numeric | no | number | Min Value | Min Value |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_LISTLINE](../../source/data-model/hr/hr_listline.md) | `hr_listline_uu` | character varying(36) | yes | text | HR_ListLine_UU | HR_ListLine_UU |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `hr_listtype_id` | numeric(10,0) | no | identifier | Payroll List Type | Payroll List Type |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md) | `hr_listtype_uu` | character varying(36) | yes | text | HR_ListType_UU | HR_ListType_UU |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `hr_listbase_id` | numeric(10,0) | yes | identifier | Payroll List Base | Payroll List Base | → [HR_LIST](../../source/data-model/hr/hr_list.md) |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `hr_listversion_id` | numeric(10,0) | no | identifier | Payroll List Version | Payroll List Version |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `hr_list_id` | numeric(10,0) | no | identifier | Payroll List | Payroll List | → [HR_LIST](../../source/data-model/hr/hr_list.md) |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `validfrom` | timestamp without time zone | no | timestamp | Valid from | Valid from including this date (first day) |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `validto` | timestamp without time zone | no | timestamp | Valid to | Valid to including this date (last day) |  |
| [HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md) | `hr_listversion_uu` | character varying(36) | yes | text | HR_ListVersion_UU | HR_ListVersion_UU |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `isregistered` | character(1) | yes | flag | Registered | The application is registered. | `Y`, `N`<br>check `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `hr_concept_category_id` | numeric(10,0) | yes | identifier | Payroll Concept Category | Payroll Concept Category | → [HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `hr_process_id` | numeric(10,0) | yes | identifier | Payroll Process | Payroll Process | → [HR_PROCESS](../../source/data-model/hr/hr_process.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `hr_concept_id` | numeric(10,0) | no | identifier | Payroll Concept | Payroll Concept | → [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `columntype` | character(1) | yes | code | Column Type | Column Type | `A` = Amount; `D` = Date; `Q` = Quantity; `T` = Text |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `hr_department_id` | numeric(10,0) | yes | identifier | Payroll Department | Payroll Department | → [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `hr_job_id` | numeric(10,0) | yes | identifier | Payroll Job | Payroll Job | → [HR_JOB](../../source/data-model/hr/hr_job.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `hr_movement_id` | numeric(10,0) | no | identifier | Payroll Movement | Payroll Movement |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `isprinted` | character(1) | yes | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `servicedate` | timestamp without time zone | yes | timestamp | Service date | Date service was provided |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `textmsg` | character varying(255) | yes | text | Text Message | Text Message |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `validfrom` | timestamp without time zone | no | timestamp | Valid from | Valid from including this date (first day) |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `ad_rule_id` | numeric(10,0) | yes | identifier | Rule | Rule | → [AD_RULE](../../source/data-model/ad/ad_rule.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `amount` | numeric | yes | amount | Amount | Amount in a defined currency |  |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_projectphase_id` | numeric(10,0) | yes | identifier | Project Phase | Phase of a Project | → [C_PROJECTPHASE](../../source/data-model/c/c_projectphase.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_projecttask_id` | numeric(10,0) | yes | identifier | Project Task | Actual Project Task in a Phase | → [C_PROJECTTASK](../../source/data-model/c/c_projecttask.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `pp_cost_collector_id` | numeric(10,0) | yes | identifier | Manufacturing Cost Collector | Manufacturing Cost Collector | → [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_bp_group_id` | numeric(10,0) | yes | identifier | Business Partner Group | Business Partner Group | → [C_BP_GROUP](../../source/data-model/c/c_bp_group.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `c_bp_bankaccount_id` | numeric(10,0) | yes | identifier | Partner Bank Account | Bank Account of the Business Partner | → [C_BP_BANKACCOUNT](../../source/data-model/c/c_bp_bankaccount.md) |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `accountsign` | character(1) | yes | code | Account Sign | Indicates the Natural Sign of the Account as a Debit or Credit | `C` = Credit; `D` = Debit; `N` = Natural |
| [HR_MOVEMENT](../../source/data-model/hr/hr_movement.md) | `hr_movement_uu` | character varying(36) | yes | text | HR_Movement_UU | HR_Movement_UU |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `c_charge_id` | numeric(10,0) | yes | identifier | Charge | Additional document charges | → [C_CHARGE](../../source/data-model/c/c_charge.md) |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `hr_contract_id` | numeric(10,0) | no | identifier | Payroll Contract | Payroll Contract | → [HR_CONTRACT](../../source/data-model/hr/hr_contract.md) |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `paymentrule` | character(1) | no | code | Payment Rule | How you pay the invoice | `A` = Direct Deposit; `C` = Credit Card; `D` = Direct Debit; `K` = Check; `T` = Account; `X` = Cash |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `hr_payroll_id` | numeric(10,0) | no | identifier | Payroll | Payroll |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) | `hr_payroll_uu` | character varying(36) | yes | text | HR_Payroll_UU | HR_Payroll_UU |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `ad_rule_id` | numeric(10,0) | yes | identifier | Rule | Rule | → [AD_RULE](../../source/data-model/ad/ad_rule.md) |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `hr_concept_id` | numeric(10,0) | no | identifier | Payroll Concept | Payroll Concept | → [HR_CONCEPT](../../source/data-model/hr/hr_concept.md) |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `hr_payrollconcept_id` | numeric(10,0) | no | identifier | Payroll Concept | Payroll Concept |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `hr_payroll_id` | numeric(10,0) | no | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `isdisplayed` | character(1) | yes | flag | Displayed | Determines, if this field is displayed | `Y`, `N`<br>check `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `isinclude` | character(1) | yes | flag | Included | Defines whether this content / template is included into another one | `Y`, `N`<br>check `isinclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `isprinted` | character(1) | no | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md) | `hr_payrollconcept_uu` | character varying(36) | yes | text | HR_PayrollConcept_UU | HR_PayrollConcept_UU |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `name` | character varying(40) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `c_period_id` | numeric(10,0) | no | identifier | Period | Period of the Calendar | → [C_PERIOD](../../source/data-model/c/c_period.md) |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `c_year_id` | numeric(10,0) | no | identifier | Year | Calendar Year | → [C_YEAR](../../source/data-model/c/c_year.md) |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `dateacct` | timestamp without time zone | no | timestamp | Account Date | Accounting Date |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `enddate` | timestamp without time zone | yes | timestamp | End Date | Last effective date (inclusive) |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `hr_payroll_id` | numeric(10,0) | no | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `hr_period_id` | numeric(10,0) | no | identifier | Payroll Period | Payroll Period |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `hr_year_id` | numeric(10,0) | yes | identifier | Payroll Year | Payroll Year | → [HR_YEAR](../../source/data-model/hr/hr_year.md) |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `periodaction` | character varying(1) | yes | text | Period Action | Action taken for this period |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `periodno` | numeric(10,0) | no | number | Period No | Unique Period Number |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `periodstatus` | character varying(1) | yes | text | Period Status | Current state of this period |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `processing` | character varying(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `startdate` | timestamp without time zone | no | timestamp | Start Date | First effective day (inclusive) |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_PERIOD](../../source/data-model/hr/hr_period.md) | `hr_period_uu` | character varying(36) | yes | text | HR_Period_UU | HR_Period_UU |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `hr_job_id` | numeric(10,0) | yes | identifier | Payroll Job | Payroll Job | → [HR_JOB](../../source/data-model/hr/hr_job.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `c_doctype_id` | numeric(10,0) | yes | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `c_payselection_id` | numeric(10,0) | yes | identifier | Payment Selection | Payment Selection | → [C_PAYSELECTION](../../source/data-model/c/c_payselection.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `hr_process_id` | numeric(10,0) | no | identifier | Payroll Process | Payroll Process |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `hr_employee_id` | numeric(10,0) | yes | identifier | Payroll Employee | Payroll Employee | → [HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `c_doctypetarget_id` | numeric(10,0) | no | identifier | Target Document Type | Target document type for conversing documents | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `columnsql` | character varying(255) | yes | text | Column SQL | Virtual Column (r/o) |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `dateacct` | timestamp without time zone | no | timestamp | Account Date | Accounting Date |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `docaction` | character(2) | no | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/hr/hr_process.md#codes) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `docstatus` | character varying(2) | no | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/hr/hr_process.md#codes) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `documentno` | character varying(90) | yes | text | Document No | Document sequence number of the document |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `hr_department_id` | numeric(10,0) | yes | identifier | Payroll Department | Payroll Department | → [HR_DEPARTMENT](../../source/data-model/hr/hr_department.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `hr_payroll_id` | numeric(10,0) | no | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `hr_period_id` | numeric(10,0) | yes | identifier | Payroll Period | Payroll Period | → [HR_PERIOD](../../source/data-model/hr/hr_period.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `posted` | character(1) | no | flag | Posted | Posting status | `Y`, `N` |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `c_charge_id` | numeric(10,0) | yes | identifier | Charge | Additional document charges | → [C_CHARGE](../../source/data-model/c/c_charge.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `reversal_id` | numeric(10,0) | yes | identifier | Reversal ID | ID of document reversal | → [HR_PROCESS](../../source/data-model/hr/hr_process.md) |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `processedon` | numeric | yes | number | Processed On | The date+time (expressed in decimal format) when the document has been processed |  |
| [HR_PROCESS](../../source/data-model/hr/hr_process.md) | `hr_process_uu` | character varying(36) | yes | text | HR_Process_UU | HR_Process_UU |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `c_year_id` | numeric(10,0) | no | identifier | Year | Calendar Year | → [C_YEAR](../../source/data-model/c/c_year.md) |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `hr_payroll_id` | numeric(10,0) | no | identifier | Payroll | Payroll | → [HR_PAYROLL](../../source/data-model/hr/hr_payroll.md) |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `hr_year_id` | numeric(10,0) | no | identifier | Payroll Year | Payroll Year |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `netdays` | numeric(10,0) | no | number | Net Days | Net Days in which payment is due |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `qty` | numeric(10,0) | no | quantity | Quantity | Quantity |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `startdate` | timestamp without time zone | no | timestamp | Start Date | First effective day (inclusive) |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [HR_YEAR](../../source/data-model/hr/hr_year.md) | `hr_year_uu` | character varying(36) | yes | text | HR_Year_UU | HR_Year_UU |  |
