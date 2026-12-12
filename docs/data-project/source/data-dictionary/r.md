---
title: "Data dictionary — R"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.1fb5a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — R

Every column of area **R**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `r_category_id` | numeric(10,0) | no | identifier | Category | Request Category |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [R_CATEGORY](../../source/data-model/r/r_category.md) | `r_category_uu` | character varying(36) | yes | text | R_Category_UU | R_Category_UU |  |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `r_category_id` | numeric(10,0) | no | identifier | Category | Request Category | → [R_CATEGORY](../../source/data-model/r/r_category.md) |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N`<br>check `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md) | `r_categoryupdates_uu` | character varying(36) | yes | text | R_CategoryUpdates_UU | R_CategoryUpdates_UU |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `r_interestarea_id` | numeric(10,0) | no | identifier | Interest Area | Interest Area or Topic | → [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `subscribedate` | timestamp without time zone | yes | timestamp | Subscribe Date | Date the contact actively subscribed |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `optoutdate` | timestamp without time zone | yes | timestamp | Opt-out Date | Date the contact opted out |  |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md) | `r_contactinterest_uu` | character varying(36) | yes | text | R_ContactInterest_UU | R_ContactInterest_UU |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `r_group_id` | numeric(10,0) | no | identifier | Group | Request Group |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_GROUP](../../source/data-model/r/r_group.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [R_GROUP](../../source/data-model/r/r_group.md) | `m_bom_id` | numeric(10,0) | yes | identifier |  |  | → [M_BOM](../../source/data-model/m/m_bom.md) |
| [R_GROUP](../../source/data-model/r/r_group.md) | `m_changenotice_id` | numeric(10,0) | yes | identifier | Change Notice | Bill of Materials (Engineering) Change Notice (Version) | → [M_CHANGENOTICE](../../source/data-model/m/m_changenotice.md) |
| [R_GROUP](../../source/data-model/r/r_group.md) | `pp_product_bom_id` | numeric(10,0) | yes | identifier | BOM &amp; Formula | BOM &amp; Formula | → [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) |
| [R_GROUP](../../source/data-model/r/r_group.md) | `r_group_uu` | character varying(36) | yes | text | R_Group_UU | R_Group_UU |  |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `r_group_id` | numeric(10,0) | no | identifier | Group | Request Group | → [R_GROUP](../../source/data-model/r/r_group.md) |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N`<br>check `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_GROUPUPDATES](../../source/data-model/r/r_groupupdates.md) | `r_groupupdates_uu` | character varying(36) | yes | text | R_GroupUpdates_UU | R_GroupUpdates_UU |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `r_interestarea_id` | numeric(10,0) | no | identifier | Interest Area | Interest Area or Topic |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N` |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) | `r_interestarea_uu` | character varying(36) | yes | text | R_InterestArea_UU | R_InterestArea_UU |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `r_issueknown_id` | numeric(10,0) | no | identifier | Known Issue | Known Issue |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `issuesummary` | character varying(255) | no | text | Issue Summary | Issue Summary |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `releaseno` | character varying(10) | no | text | Release No | Internal Release Number |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `sourceclassname` | character varying(60) | yes | text | Source Class | Source Class Name |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `sourcemethodname` | character varying(60) | yes | text | Source Method | Source Method Name |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `loggername` | character varying(60) | yes | text | Logger | Logger Name |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `lineno` | numeric(10,0) | yes | number | Line | Line No |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `issuestatus` | character varying(2000) | yes | text | Issue Status | Current Status of the Issue |  |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `r_issuestatus_id` | numeric(10,0) | yes | identifier | Issue Status | Status of an Issue | → [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `r_request_id` | numeric(10,0) | yes | identifier | Request | Request from a Business Partner or Prospect | → [R_REQUEST](../../source/data-model/r/r_request.md) |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `r_issuerecommendation_id` | numeric(10,0) | yes | identifier | Issue Recommendation | Recommendations how to fix an Issue | → [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) |
| [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) | `r_issueknown_uu` | character varying(36) | yes | text | R_IssueKnown_UU | R_IssueKnown_UU |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `r_issueproject_id` | numeric(10,0) | no | identifier | Issue Project | Implementation Projects |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `name` | character varying(120) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `a_asset_id` | numeric(10,0) | yes | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `statisticsinfo` | character varying(60) | yes | text | Statistics | Information to help profiling the system for solving support issues |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `profileinfo` | character varying(4000) | yes | text | Profile | Information to help profiling the system for solving support issues |  |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `systemstatus` | character(1) | no | code | System Status | Status of the system - Support priority depends on system status | `E` = Evaluation; `I` = Implementation; `P` = Production |
| [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) | `r_issueproject_uu` | character varying(36) | yes | text | R_IssueProject_UU | R_IssueProject_UU |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `r_issuerecommendation_id` | numeric(10,0) | no | identifier | Issue Recommendation | Recommendations how to fix an Issue |  |
| [R_ISSUERECOMMENDATION](../../source/data-model/r/r_issuerecommendation.md) | `r_issuerecommendation_uu` | character varying(36) | yes | text | R_IssueRecommendation_UU | R_IssueRecommendation_UU |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `r_issuesource_id` | numeric(10,0) | no | identifier |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `r_issuesystem_id` | numeric(10,0) | no | identifier |  |  | → [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `r_issueproject_id` | numeric(10,0) | no | identifier |  |  | → [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `r_issueuser_id` | numeric(10,0) | no | identifier |  |  | → [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `statisticsinfo` | character varying(60) | yes | text |  |  |  |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `profileinfo` | character varying(60) | yes | text |  |  |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `r_issuestatus_id` | numeric(10,0) | no | identifier | Issue Status | Status of an Issue |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_ISSUESTATUS](../../source/data-model/r/r_issuestatus.md) | `r_issuestatus_uu` | character varying(36) | yes | text | R_IssueStatus_UU | R_IssueStatus_UU |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `r_issuesystem_id` | numeric(10,0) | no | identifier | Issue System | System creating the issue |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `dbaddress` | character varying(255) | no | text | DB Address | JDBC URL of the database server |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `statisticsinfo` | character varying(60) | yes | text | Statistics | Information to help profiling the system for solving support issues |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `profileinfo` | character varying(4000) | yes | text | Profile | Information to help profiling the system for solving support issues |  |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `systemstatus` | character(1) | no | code | System Status | Status of the system - Support priority depends on system status | `E` = Evaluation; `I` = Implementation; `P` = Production |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `a_asset_id` | numeric(10,0) | yes | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) | `r_issuesystem_uu` | character varying(36) | yes | text | R_IssueSystem_UU | R_IssueSystem_UU |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `r_issueuser_id` | numeric(10,0) | no | identifier | Issue User | User who reported issues |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `username` | character varying(60) | no | text | User Name | User Name |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) | `r_issueuser_uu` | character varying(36) | yes | text | R_IssueUser_UU | R_IssueUser_UU |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `r_mailtext_id` | numeric(10,0) | no | identifier | Mail Template | Text templates for mailings |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `ishtml` | character(1) | no | flag | HTML | Text has HTML tags | `Y`, `N`<br>check `ishtml = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `mailheader` | character varying(2000) | yes | text | Subject | Mail Header (Subject) |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `mailtext` | text | no | text | Mail Text | Text used for Mail message |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `mailtext2` | character varying(2000) | yes | text | Mail Text 2 | Optional second text part used for Mail message |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `mailtext3` | character varying(2000) | yes | text | Mail Text 3 | Optional third text part used for Mail message |  |
| [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) | `r_mailtext_uu` | character varying(36) | yes | text | R_MailText_UU | R_MailText_UU |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `r_mailtext_id` | numeric(10,0) | no | identifier |  |  | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `mailheader` | character varying(2000) | yes | text |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `mailtext` | text | no | text |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `mailtext2` | character varying(2000) | yes | text |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `mailtext3` | character varying(2000) | yes | text |  |  |  |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `r_mailtext_trl_uu` | character varying(36) | yes | text |  |  |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_request_id` | numeric(10,0) | no | identifier | Request | Request from a Business Partner or Prospect |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `documentno` | character varying(30) | no | text | Document No | Document sequence number of the document |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_requesttype_id` | numeric(10,0) | no | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_group_id` | numeric(10,0) | yes | identifier | Group | Request Group | → [R_GROUP](../../source/data-model/r/r_group.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_category_id` | numeric(10,0) | yes | identifier | Category | Request Category | → [R_CATEGORY](../../source/data-model/r/r_category.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_status_id` | numeric(10,0) | yes | identifier | Status | Request Status | → [R_STATUS](../../source/data-model/r/r_status.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_resolution_id` | numeric(10,0) | yes | identifier | Resolution | Request Resolution | → [R_RESOLUTION](../../source/data-model/r/r_resolution.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_requestrelated_id` | numeric(10,0) | yes | identifier | Related Request | Related Request (Master Issue, ..) | → [R_REQUEST](../../source/data-model/r/r_request.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `priority` | character(1) | no | code | Priority | Indicates if this request is of a high, medium or low priority. | `1` = Urgent; `3` = High; `5` = Medium; `7` = Low; `9` = Minor |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `priorityuser` | character(1) | yes | code | User Importance | Priority of the issue for the User | `1` = Urgent; `3` = High; `5` = Medium; `7` = Low; `9` = Minor |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `duetype` | character(1) | no | code | Due type | Status of the next action for this Request | `3` = Overdue; `5` = Due; `7` = Scheduled |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `summary` | character varying(2000) | no | text | Summary | Textual summary of this request |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `confidentialtype` | character(1) | no | code | Confidentiality | Type of Confidentiality | `A` = Public Information; `C` = Partner Confidential; `I` = Internal; `P` = Private Information |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `isescalated` | character(1) | no | flag | Escalated | This request has been escalated | `Y`, `N`<br>check `isescalated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N`<br>check `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `salesrep_id` | numeric(10,0) | no | identifier | Sales Representative | Sales Representative or Company Agent | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `datelastaction` | timestamp without time zone | yes | timestamp | Date Last Action | Date this request was last acted on |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `datelastalert` | timestamp without time zone | yes | timestamp | Last Alert | Date when last alert were sent |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `lastresult` | character varying(2000) | yes | text | Last Result | Result of last contact |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `isinvoiced` | character(1) | no | flag | Invoiced | Is this invoiced? | `Y`, `N`<br>check `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_order_id` | numeric(10,0) | yes | identifier | Order | Order | → [C_ORDER](../../source/data-model/c/c_order.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_invoice_id` | numeric(10,0) | yes | identifier | Invoice | Invoice Identifier | → [C_INVOICE](../../source/data-model/c/c_invoice.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_payment_id` | numeric(10,0) | yes | identifier | Payment | Payment identifier | → [C_PAYMENT](../../source/data-model/c/c_payment.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `a_asset_id` | numeric(10,0) | yes | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `m_inout_id` | numeric(10,0) | yes | identifier | Shipment/Receipt | Material Shipment Document | → [M_INOUT](../../source/data-model/m/m_inout.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `m_rma_id` | numeric(10,0) | yes | identifier | RMA | Return Material Authorization | → [M_RMA](../../source/data-model/m/m_rma.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `requestamt` | numeric | no | amount | Request Amount | Amount associated with this request |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_mailtext_id` | numeric(10,0) | yes | identifier | Mail Template | Text templates for mailings | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `result` | character varying(2000) | yes | text | Result | Result of the action taken |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `confidentialtypeentry` | character(1) | no | code | Entry Confidentiality | Confidentiality of the individual entry | `A` = Public Information; `C` = Partner Confidential; `I` = Internal; `P` = Private Information |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_standardresponse_id` | numeric(10,0) | yes | identifier | Standard Response | Request Standard Response | → [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `nextaction` | character(1) | yes | code | Next action | Next Action to be taken | `F` = Follow up; `N` = None |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `datenextaction` | timestamp without time zone | yes | timestamp | Date Next Action | Date that this request should be acted on |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `starttime` | timestamp without time zone | yes | timestamp | Start Time | Time started |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `endtime` | timestamp without time zone | yes | timestamp | End Time | End of the time span |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `qtyspent` | numeric | yes | quantity | Quantity Used | Quantity used for this event |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `qtyinvoiced` | numeric | yes | quantity | Quantity Invoiced | Invoiced Quantity |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `m_productspent_id` | numeric(10,0) | yes | identifier | Product Used | Product/Resource/Service used in Request | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `startdate` | timestamp without time zone | yes | timestamp | Start Date | First effective day (inclusive) |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `closedate` | timestamp without time zone | yes | timestamp | Close Date | Close Date |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `c_invoicerequest_id` | numeric(10,0) | yes | identifier | Request Invoice | The generated invoice for this request | → [C_INVOICE](../../source/data-model/c/c_invoice.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `m_changerequest_id` | numeric(10,0) | yes | identifier | Change Request | BOM (Engineering) Change Request | → [M_CHANGEREQUEST](../../source/data-model/m/m_changerequest.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `taskstatus` | character(1) | yes | code | Task Status | Status of the Task | `0` = 0% Not Started; `2` = 20% Started; `4` = 40% Busy; `6` = 60% Good Progress; `8` = 80% Nearly Done; `9` = 90% Finishing; `A` = 95% Almost Done; `C` = 99% Cleaning up; [and 1 more](../../source/data-model/r/r_request.md#codes) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `qtyplan` | numeric | yes | quantity | Quantity Plan | Planned Quantity |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `datecompleteplan` | timestamp without time zone | yes | timestamp | Complete Plan | Planned Completion Date |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `datestartplan` | timestamp without time zone | yes | timestamp | Start Plan | Planned Start Date |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `m_fixchangenotice_id` | numeric(10,0) | yes | identifier | Fixed in | Fixed in Change Notice | → [M_CHANGENOTICE](../../source/data-model/m/m_changenotice.md) |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `r_request_uu` | character varying(36) | yes | text | R_Request_UU | R_Request_UU |  |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_requestaction_id` | numeric(10,0) | no | identifier | Request History | Request has been changed |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_request_id` | numeric(10,0) | no | identifier | Request | Request from a Business Partner or Prospect | → [R_REQUEST](../../source/data-model/r/r_request.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_group_id` | numeric(10,0) | yes | identifier | Group | Request Group | → [R_GROUP](../../source/data-model/r/r_group.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_category_id` | numeric(10,0) | yes | identifier | Category | Request Category | → [R_CATEGORY](../../source/data-model/r/r_category.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_status_id` | numeric(10,0) | yes | identifier | Status | Request Status | → [R_STATUS](../../source/data-model/r/r_status.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_resolution_id` | numeric(10,0) | yes | identifier | Resolution | Request Resolution | → [R_RESOLUTION](../../source/data-model/r/r_resolution.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `salesrep_id` | numeric(10,0) | yes | identifier | Sales Representative | Sales Representative or Company Agent | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `isescalated` | character(1) | yes | code | Escalated | This request has been escalated | `N` = No; `Y` = Yes |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `isinvoiced` | character(1) | yes | flag | Invoiced | Is this invoiced? | `Y`, `N` |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `confidentialtype` | character(1) | yes | code | Confidentiality | Type of Confidentiality | `A` = Public Information; `C` = Partner Confidential; `I` = Internal; `P` = Private Information |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `isselfservice` | character(1) | yes | code | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `N` = No; `Y` = Yes |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `priority` | character(1) | yes | code | Priority | Indicates if this request is of a high, medium or low priority. | `1` = Urgent; `3` = High; `5` = Medium; `7` = Low; `9` = Minor |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `priorityuser` | character(1) | yes | code | User Importance | Priority of the issue for the User | `1` = Urgent; `3` = High; `5` = Medium; `7` = Low; `9` = Minor |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `c_order_id` | numeric(10,0) | yes | identifier | Order | Order | → [C_ORDER](../../source/data-model/c/c_order.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `c_invoice_id` | numeric(10,0) | yes | identifier | Invoice | Invoice Identifier | → [C_INVOICE](../../source/data-model/c/c_invoice.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `c_payment_id` | numeric(10,0) | yes | identifier | Payment | Payment identifier | → [C_PAYMENT](../../source/data-model/c/c_payment.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `summary` | character varying(2000) | yes | text | Summary | Textual summary of this request |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `datenextaction` | timestamp without time zone | yes | timestamp | Date Next Action | Date that this request should be acted on |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_requesttype_id` | numeric(10,0) | yes | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `a_asset_id` | numeric(10,0) | yes | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `m_inout_id` | numeric(10,0) | yes | identifier | Shipment/Receipt | Material Shipment Document | → [M_INOUT](../../source/data-model/m/m_inout.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `m_rma_id` | numeric(10,0) | yes | identifier | RMA | Return Material Authorization | → [M_RMA](../../source/data-model/m/m_rma.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `nullcolumns` | character varying(255) | yes | text | Null Columns | Columns with NULL value |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `taskstatus` | character(1) | yes | code | Task Status | Status of the Task | `0` = 0% Not Started; `2` = 20% Started; `4` = 40% Busy; `6` = 60% Good Progress; `8` = 80% Nearly Done; `9` = 90% Finishing; `A` = 95% Almost Done; `C` = 99% Cleaning up; [and 1 more](../../source/data-model/r/r_requestaction.md#codes) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `datecompleteplan` | timestamp without time zone | yes | timestamp | Complete Plan | Planned Completion Date |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `qtyplan` | numeric | yes | quantity | Quantity Plan | Planned Quantity |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `qtyspent` | numeric | yes | quantity | Quantity Used | Quantity used for this event |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `startdate` | timestamp without time zone | yes | timestamp | Start Date | First effective day (inclusive) |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `enddate` | timestamp without time zone | yes | timestamp | End Date | Last effective date (inclusive) |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `datestartplan` | timestamp without time zone | yes | timestamp | Start Plan | Planned Start Date |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `qtyinvoiced` | numeric | yes | quantity | Quantity Invoiced | Invoiced Quantity |  |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `m_productspent_id` | numeric(10,0) | yes | identifier | Product Used | Product/Resource/Service used in Request | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [R_REQUESTACTION](../../source/data-model/r/r_requestaction.md) | `r_requestaction_uu` | character varying(36) | yes | text | R_RequestAction_UU | R_RequestAction_UU |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `r_requestprocessor_id` | numeric(10,0) | no | identifier | Request Processor | Processor for Requests |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `frequency` | numeric(10,0) | yes | number |  |  |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `frequencytype` | character(1) | yes | text |  |  |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `datenextrun` | timestamp without time zone | yes | timestamp | Date Next Run | Date the process will run next |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `overduealertdays` | numeric(10,0) | no | number | Alert after Days Due | Send email alert after number of days due (0=no alerts) |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `overdueassigndays` | numeric(10,0) | no | number | Escalate after Days Due | Escalation to superior after number of due days (0 = no) |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `supervisor_id` | numeric(10,0) | no | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `keeplogdays` | numeric(10,0) | no | number | Days to keep Log | Number of days to keep the log entries |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `reminddays` | numeric(10,0) | no | number | Reminder Days | Days between sending Reminder Emails for a due or inactive Document |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `inactivityalertdays` | numeric(10,0) | no | number | Inactivity Alert Days | Send Alert when there is no activity after days (0= no alert) |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `r_requesttype_id` | numeric(10,0) | yes | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `r_requestprocessor_uu` | character varying(36) | yes | text | R_RequestProcessor_UU | R_RequestProcessor_UU |  |
| [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) | `ad_schedule_id` | numeric(10,0) | no | identifier | Schedule | Schedule | → [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `r_requestprocessor_route_id` | numeric(10,0) | no | identifier | Request Routing | Automatic routing of requests |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `r_requestprocessor_id` | numeric(10,0) | no | identifier | Request Processor | Processor for Requests | → [R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md) |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `keyword` | character varying(60) | yes | text | Keyword | Case insensitive keyword |  |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `r_requesttype_id` | numeric(10,0) | yes | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md) | `r_requestprocessor_route_uu` | character varying(36) | yes | text | R_RequestProcessor_Route_UU | R_RequestProcessor_Route_UU |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `r_requesttype_id` | numeric(10,0) | no | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `duedatetolerance` | numeric(10,0) | no | number | Due Date Tolerance | Tolerance in days between the Date Next Action and the date the request is regarded as overdue |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isemailwhenoverdue` | character(1) | no | flag | EMail when Overdue | Send EMail when Request becomes overdue | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isemailwhendue` | character(1) | no | flag | EMail when Due | Send EMail when Request becomes due | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isinvoiced` | character(1) | yes | flag | Invoiced | Is this invoiced? | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `autoduedatedays` | numeric(10,0) | yes | number | Auto Due Date Days | Automatic Due Date Days |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `confidentialtype` | character(1) | no | code | Confidentiality | Type of Confidentiality | `A` = Public Information; `C` = Partner Confidential; `I` = Internal; `P` = Private Information |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isautochangerequest` | character(1) | no | flag | Create Change Request | Automatically create BOM (Engineering) Change Request | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isconfidentialinfo` | character(1) | no | flag | Confidential Info | Can enter confidential information | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `r_statuscategory_id` | numeric(10,0) | no | identifier | Status Category | Request Status Category | → [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `isindexed` | character(1) | no | flag | Indexed | Index the document for the internal search engine | `Y`, `N` |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `r_requesttype_uu` | character varying(36) | yes | text | R_RequestType_UU | R_RequestType_UU |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `headercolor` | character varying(7) | yes | text | Header Color | Header color of calendar dashlet |  |
| [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) | `contentcolor` | character varying(7) | yes | text | Content Color | Content color of calendar dashlet |  |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `r_requesttype_id` | numeric(10,0) | no | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N`<br>check `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTTYPEUPDATES](../../source/data-model/r/r_requesttypeupdates.md) | `r_requesttypeupdates_uu` | character varying(36) | yes | text | R_RequestTypeUpdates_UU | R_RequestTypeUpdates_UU |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `r_requestupdate_id` | numeric(10,0) | no | identifier | Request Update | Request Updates |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `r_request_id` | numeric(10,0) | no | identifier | Request | Request from a Business Partner or Prospect | → [R_REQUEST](../../source/data-model/r/r_request.md) |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `confidentialtypeentry` | character(1) | no | code | Entry Confidentiality | Confidentiality of the individual entry | `A` = Public Information; `C` = Partner Confidential; `I` = Internal; `P` = Private Information |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `starttime` | timestamp without time zone | yes | timestamp | Start Time | Time started |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `endtime` | timestamp without time zone | yes | timestamp | End Time | End of the time span |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `qtyspent` | numeric | yes | quantity | Quantity Used | Quantity used for this event |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `qtyinvoiced` | numeric | yes | quantity | Quantity Invoiced | Invoiced Quantity |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `m_productspent_id` | numeric(10,0) | yes | identifier | Product Used | Product/Resource/Service used in Request | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `result` | character varying(2000) | yes | text | Result | Result of the action taken |  |
| [R_REQUESTUPDATE](../../source/data-model/r/r_requestupdate.md) | `r_requestupdate_uu` | character varying(36) | yes | text | R_RequestUpdate_UU | R_RequestUpdate_UU |  |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `r_request_id` | numeric(10,0) | no | identifier | Request | Request from a Business Partner or Prospect | → [R_REQUEST](../../source/data-model/r/r_request.md) |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N`<br>check `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_REQUESTUPDATES](../../source/data-model/r/r_requestupdates.md) | `r_requestupdates_uu` | character varying(36) | yes | text | R_RequestUpdates_UU | R_RequestUpdates_UU |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `r_resolution_id` | numeric(10,0) | no | identifier | Resolution | Request Resolution |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [R_RESOLUTION](../../source/data-model/r/r_resolution.md) | `r_resolution_uu` | character varying(36) | yes | text | R_Resolution_UU | R_Resolution_UU |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `r_standardresponse_id` | numeric(10,0) | no | identifier | Standard Response | Request Standard Response |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `responsetext` | character varying(2000) | no | text | Response Text | Request Response Text |  |
| [R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md) | `r_standardresponse_uu` | character varying(36) | yes | text | R_StandardResponse_UU | R_StandardResponse_UU |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `r_status_id` | numeric(10,0) | no | identifier | Status | Request Status |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_STATUS](../../source/data-model/r/r_status.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [R_STATUS](../../source/data-model/r/r_status.md) | `isopen` | character(1) | no | flag | Open Status | The status is closed | `Y`, `N` |
| [R_STATUS](../../source/data-model/r/r_status.md) | `isclosed` | character(1) | no | flag | Closed Status | The status is closed | `Y`, `N` |
| [R_STATUS](../../source/data-model/r/r_status.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `next_status_id` | numeric(10,0) | yes | identifier | Next Status | Move to next status automatically after timeout | → [R_STATUS](../../source/data-model/r/r_status.md) |
| [R_STATUS](../../source/data-model/r/r_status.md) | `update_status_id` | numeric(10,0) | yes | identifier | Update Status | Automatically change the status after entry from web | → [R_STATUS](../../source/data-model/r/r_status.md) |
| [R_STATUS](../../source/data-model/r/r_status.md) | `timeoutdays` | numeric(10,0) | yes | number | Timeout in Days | Timeout in Days to change Status automatically |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `iswebcanupdate` | character(1) | no | flag | Web Can Update | Entry can be updated from the Web | `Y`, `N` |
| [R_STATUS](../../source/data-model/r/r_status.md) | `isfinalclose` | character(1) | no | flag | Final Close | Entries with Final Close cannot be re-opened | `Y`, `N` |
| [R_STATUS](../../source/data-model/r/r_status.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [R_STATUS](../../source/data-model/r/r_status.md) | `r_statuscategory_id` | numeric(10,0) | no | identifier | Status Category | Request Status Category | → [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) |
| [R_STATUS](../../source/data-model/r/r_status.md) | `r_status_uu` | character varying(36) | yes | text | R_Status_UU | R_Status_UU |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `r_statuscategory_id` | numeric(10,0) | no | identifier | Status Category | Request Status Category |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md) | `r_statuscategory_uu` | character varying(36) | yes | text | R_StatusCategory_UU | R_StatusCategory_UU |  |
