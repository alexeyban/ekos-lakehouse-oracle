---
title: "Logical model — R"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.fa6250
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — R

Entities of area **R** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  R_CATEGORY {
    identifier r_category_id PK "Category"
    text help "Comment/Help"
    identifier m_product_id FK "Product"
    text r_category_uu "R_Category_UU"
  }
  R_CATEGORYUPDATES {
    identifier ad_user_id PK, FK "User/Contact"
    identifier r_category_id PK, FK "Category"
    flag isselfservice "Self-Service"
    text r_categoryupdates_uu "R_CategoryUpdates_UU"
  }
  R_CONTACTINTEREST {
    identifier r_interestarea_id PK, FK "Interest Area"
    timestamp subscribedate "Subscribe Date"
    timestamp optoutdate "Opt-out Date"
    identifier ad_user_id PK, FK "User/Contact"
    text r_contactinterest_uu "R_ContactInterest_UU"
  }
  R_GROUP {
    identifier r_group_id PK "Group"
    text help "Comment/Help"
    identifier m_bom_id FK
    identifier m_changenotice_id FK "Change Notice"
    identifier pp_product_bom_id FK "BOM &amp; Formula"
    text r_group_uu "R_Group_UU"
  }
  R_GROUPUPDATES {
    identifier ad_user_id PK, FK "User/Contact"
    identifier r_group_id PK, FK "Group"
    flag isselfservice "Self-Service"
    text r_groupupdates_uu "R_GroupUpdates_UU"
  }
  R_INTERESTAREA {
    identifier r_interestarea_id PK "Interest Area"
    flag isselfservice "Self-Service"
    text value "Search Key"
    text r_interestarea_uu "R_InterestArea_UU"
  }
  R_ISSUEKNOWN {
    identifier r_issueknown_id PK "Known Issue"
    text issuesummary "Issue Summary"
    text releaseno "Release No"
    text sourceclassname "Source Class"
    text sourcemethodname "Source Method"
    text loggername "Logger"
    number lineno "Line"
    text issuestatus "Issue Status"
    identifier r_issuestatus_id FK "Issue Status"
    identifier r_request_id FK "Request"
    flag processing "Process Now"
    identifier r_issuerecommendation_id FK "Issue Recommendation"
    text r_issueknown_uu "R_IssueKnown_UU"
  }
  R_ISSUEPROJECT {
    identifier r_issueproject_id PK "Issue Project"
    identifier a_asset_id FK "Asset"
    identifier c_project_id FK "Project"
    text statisticsinfo "Statistics"
    text profileinfo "Profile"
    code systemstatus "System Status"
    text r_issueproject_uu "R_IssueProject_UU"
  }
  R_ISSUERECOMMENDATION {
    text help "Comment/Help"
    identifier r_issuerecommendation_id PK "Issue Recommendation"
    text r_issuerecommendation_uu "R_IssueRecommendation_UU"
  }
  R_ISSUESOURCE {
    identifier r_issuesource_id PK
    identifier r_issuesystem_id FK
    identifier r_issueproject_id FK
    identifier r_issueuser_id FK
    text statisticsinfo
    text profileinfo
  }
  R_ISSUESTATUS {
    identifier r_issuestatus_id PK "Issue Status"
    text r_issuestatus_uu "R_IssueStatus_UU"
  }
  R_ISSUESYSTEM {
    identifier r_issuesystem_id PK "Issue System"
    text dbaddress "DB Address"
    text statisticsinfo "Statistics"
    text profileinfo "Profile"
    code systemstatus "System Status"
    identifier a_asset_id FK "Asset"
    text r_issuesystem_uu "R_IssueSystem_UU"
  }
  R_ISSUEUSER {
    identifier r_issueuser_id PK "Issue User"
    text username "User Name"
    identifier ad_user_id FK "User/Contact"
    text r_issueuser_uu "R_IssueUser_UU"
  }
  R_MAILTEXT {
    identifier r_mailtext_id PK "Mail Template"
    flag ishtml "HTML"
    text mailheader "Subject"
    text mailtext "Mail Text"
    text mailtext2 "Mail Text 2"
    text mailtext3 "Mail Text 3"
    text r_mailtext_uu "R_MailText_UU"
  }
  R_MAILTEXT_TRL {
    identifier r_mailtext_id PK, FK
    identifier ad_language PK, FK
    text istranslated
    text mailheader
    text mailtext
    text mailtext2
    text mailtext3
    text r_mailtext_trl_uu
  }
  R_REQUEST {
    identifier r_request_id PK "Request"
    text documentno "Document No"
    identifier r_requesttype_id FK "Request Type"
    identifier r_group_id FK "Group"
    identifier r_category_id FK "Category"
    identifier r_status_id FK "Status"
    identifier r_resolution_id FK "Resolution"
    identifier r_requestrelated_id FK "Related Request"
    code priority "Priority"
    code priorityuser "User Importance"
    code duetype "Due type"
    text summary "Summary"
    code confidentialtype "Confidentiality"
    flag isescalated "Escalated"
    flag isselfservice "Self-Service"
    identifier salesrep_id "Sales Representative"
    identifier ad_role_id FK "Role"
    timestamp datelastaction "Date Last Action"
    timestamp datelastalert "Last Alert"
    text lastresult "Last Result"
    flag processed "Processed"
    flag isinvoiced "Invoiced"
    identifier c_bpartner_id FK "Business Partner"
    identifier ad_user_id FK "User/Contact"
    identifier c_campaign_id FK "Campaign"
    identifier c_order_id FK "Order"
    identifier c_invoice_id "Invoice"
    identifier c_payment_id FK "Payment"
    identifier m_product_id FK "Product"
    identifier c_project_id FK "Project"
    identifier a_asset_id FK "Asset"
    identifier m_inout_id FK "Shipment/Receipt"
    identifier m_rma_id FK "RMA"
    identifier ad_table_id FK "Table"
    identifier record_id "Record ID"
    amount requestamt "Request Amount"
    identifier r_mailtext_id FK "Mail Template"
    text result "Result"
    code confidentialtypeentry "Entry Confidentiality"
    identifier r_standardresponse_id FK "Standard Response"
    code nextaction "Next action"
    timestamp datenextaction "Date Next Action"
    timestamp starttime "Start Time"
    timestamp endtime "End Time"
    quantity qtyspent "Quantity Used"
    quantity qtyinvoiced "Quantity Invoiced"
    identifier m_productspent_id "Product Used"
    identifier c_activity_id FK "Activity"
    timestamp startdate "Start Date"
    timestamp closedate "Close Date"
    identifier c_invoicerequest_id FK "Request Invoice"
    identifier m_changerequest_id FK "Change Request"
    code taskstatus "Task Status"
    quantity qtyplan "Quantity Plan"
    timestamp datecompleteplan "Complete Plan"
    timestamp datestartplan "Start Plan"
    identifier m_fixchangenotice_id FK "Fixed in"
    text r_request_uu "R_Request_UU"
    text record_uu "Record UUID"
  }
  R_REQUESTACTION {
    identifier r_requestaction_id PK "Request History"
    identifier r_request_id FK "Request"
    identifier r_group_id FK "Group"
    identifier r_category_id FK "Category"
    identifier r_status_id FK "Status"
    identifier r_resolution_id FK "Resolution"
    identifier salesrep_id "Sales Representative"
    identifier ad_role_id FK "Role"
    code isescalated "Escalated"
    flag isinvoiced "Invoiced"
    code confidentialtype "Confidentiality"
    code isselfservice "Self-Service"
    code priority "Priority"
    code priorityuser "User Importance"
    identifier c_bpartner_id FK "Business Partner"
    identifier ad_user_id FK "User/Contact"
    identifier c_order_id FK "Order"
    identifier c_invoice_id FK "Invoice"
    identifier c_payment_id FK "Payment"
    identifier m_product_id FK "Product"
    identifier c_project_id FK "Project"
    text summary "Summary"
    timestamp datenextaction "Date Next Action"
    identifier c_activity_id FK "Activity"
    identifier r_requesttype_id FK "Request Type"
    identifier a_asset_id FK "Asset"
    identifier m_inout_id FK "Shipment/Receipt"
    identifier m_rma_id FK "RMA"
    text nullcolumns "Null Columns"
    code taskstatus "Task Status"
    timestamp datecompleteplan "Complete Plan"
    quantity qtyplan "Quantity Plan"
    quantity qtyspent "Quantity Used"
    timestamp startdate "Start Date"
    timestamp enddate "End Date"
    timestamp datestartplan "Start Plan"
    quantity qtyinvoiced "Quantity Invoiced"
    identifier m_productspent_id "Product Used"
    text r_requestaction_uu "R_RequestAction_UU"
  }
  R_REQUESTPROCESSOR {
    identifier r_requestprocessor_id PK "Request Processor"
    number frequency
    text frequencytype
    timestamp datelastrun "Date Last Run"
    timestamp datenextrun "Date Next Run"
    flag processing "Process Now"
    number overduealertdays "Alert after Days Due"
    number overdueassigndays "Escalate after Days Due"
    identifier supervisor_id FK "Supervisor"
    number keeplogdays "Days to keep Log"
    number reminddays "Reminder Days"
    number inactivityalertdays "Inactivity Alert Days"
    identifier r_requesttype_id FK "Request Type"
    text r_requestprocessor_uu "R_RequestProcessor_UU"
    identifier ad_schedule_id FK "Schedule"
  }
  R_REQUESTPROCESSOR_ROUTE {
    identifier r_requestprocessor_route_id PK "Request Routing"
    identifier r_requestprocessor_id FK "Request Processor"
    number seqno "Sequence"
    text keyword "Keyword"
    identifier ad_user_id FK "User/Contact"
    identifier r_requesttype_id FK "Request Type"
    text r_requestprocessor_route_uu "R_RequestProcessor_Route_UU"
  }
  R_REQUESTTYPE {
    identifier r_requesttype_id PK "Request Type"
    flag isdefault "Default"
    flag isselfservice "Self-Service"
    number duedatetolerance "Due Date Tolerance"
    flag isemailwhenoverdue "EMail when Overdue"
    flag isemailwhendue "EMail when Due"
    flag isinvoiced "Invoiced"
    number autoduedatedays "Auto Due Date Days"
    code confidentialtype "Confidentiality"
    flag isautochangerequest "Create Change Request"
    flag isconfidentialinfo "Confidential Info"
    identifier r_statuscategory_id FK "Status Category"
    flag isindexed "Indexed"
    text r_requesttype_uu "R_RequestType_UU"
    text headercolor "Header Color"
    text contentcolor "Content Color"
  }
  R_REQUESTTYPEUPDATES {
    identifier ad_user_id PK, FK "User/Contact"
    identifier r_requesttype_id PK, FK "Request Type"
    flag isselfservice "Self-Service"
    text r_requesttypeupdates_uu "R_RequestTypeUpdates_UU"
  }
  R_REQUESTUPDATE {
    identifier r_requestupdate_id PK "Request Update"
    identifier r_request_id FK "Request"
    code confidentialtypeentry "Entry Confidentiality"
    timestamp starttime "Start Time"
    timestamp endtime "End Time"
    quantity qtyspent "Quantity Used"
    quantity qtyinvoiced "Quantity Invoiced"
    identifier m_productspent_id FK "Product Used"
    text result "Result"
    text r_requestupdate_uu "R_RequestUpdate_UU"
  }
  R_REQUESTUPDATES {
    identifier ad_user_id PK, FK "User/Contact"
    identifier r_request_id PK, FK "Request"
    flag isselfservice "Self-Service"
    text r_requestupdates_uu "R_RequestUpdates_UU"
  }
  R_RESOLUTION {
    identifier r_resolution_id PK "Resolution"
    text help "Comment/Help"
    text r_resolution_uu "R_Resolution_UU"
  }
  R_STANDARDRESPONSE {
    identifier r_standardresponse_id PK "Standard Response"
    text responsetext "Response Text"
    text r_standardresponse_uu "R_StandardResponse_UU"
  }
  R_STATUS {
    identifier r_status_id PK "Status"
    text help "Comment/Help"
    flag isdefault "Default"
    flag isopen "Open Status"
    flag isclosed "Closed Status"
    text value "Search Key"
    identifier next_status_id FK "Next Status"
    identifier update_status_id "Update Status"
    number timeoutdays "Timeout in Days"
    flag iswebcanupdate "Web Can Update"
    flag isfinalclose "Final Close"
    number seqno "Sequence"
    identifier r_statuscategory_id FK "Status Category"
    text r_status_uu "R_Status_UU"
  }
  R_STATUSCATEGORY {
    identifier r_statuscategory_id PK "Status Category"
    text help "Comment/Help"
    flag isdefault "Default"
    text r_statuscategory_uu "R_StatusCategory_UU"
  }
  R_CATEGORY ||--o{ R_CATEGORYUPDATES : "Category"
  R_INTERESTAREA ||--o{ R_CONTACTINTEREST : "Interest Area"
  R_GROUP ||--o{ R_GROUPUPDATES : "Group"
  R_ISSUERECOMMENDATION |o--o{ R_ISSUEKNOWN : "Issue Recommendation"
  R_ISSUESTATUS |o--o{ R_ISSUEKNOWN : "Issue Status"
  R_REQUEST |o--o{ R_ISSUEKNOWN : "Request"
  R_ISSUEPROJECT ||--o{ R_ISSUESOURCE : "R_ISSUEPROJECT_ID"
  R_ISSUESYSTEM ||--o{ R_ISSUESOURCE : "R_ISSUESYSTEM_ID"
  R_ISSUEUSER ||--o{ R_ISSUESOURCE : "R_ISSUEUSER_ID"
  R_MAILTEXT ||--o{ R_MAILTEXT_TRL : "R_MAILTEXT_ID"
  R_CATEGORY |o--o{ R_REQUEST : "Category"
  R_GROUP |o--o{ R_REQUEST : "Group"
  R_MAILTEXT |o--o{ R_REQUEST : "Mail Template"
  R_REQUEST |o--o{ R_REQUEST : "Related Request"
  R_REQUESTTYPE ||--o{ R_REQUEST : "Request Type"
  R_RESOLUTION |o--o{ R_REQUEST : "Resolution"
  R_STANDARDRESPONSE |o--o{ R_REQUEST : "Standard Response"
  R_STATUS |o--o{ R_REQUEST : "Status"
  R_CATEGORY |o--o{ R_REQUESTACTION : "Category"
  R_GROUP |o--o{ R_REQUESTACTION : "Group"
  R_REQUEST ||--o{ R_REQUESTACTION : "Request"
  R_REQUESTTYPE |o--o{ R_REQUESTACTION : "Request Type"
  R_RESOLUTION |o--o{ R_REQUESTACTION : "Resolution"
  R_STATUS |o--o{ R_REQUESTACTION : "Status"
  R_REQUESTTYPE |o--o{ R_REQUESTPROCESSOR : "Request Type"
  R_REQUESTPROCESSOR ||--o{ R_REQUESTPROCESSOR_ROUTE : "Request Processor"
  R_REQUESTTYPE |o--o{ R_REQUESTPROCESSOR_ROUTE : "Request Type"
  R_STATUSCATEGORY ||--o{ R_REQUESTTYPE : "Status Category"
  R_REQUESTTYPE ||--o{ R_REQUESTTYPEUPDATES : "Request Type"
  R_REQUEST ||--o{ R_REQUESTUPDATE : "Request"
  R_REQUEST ||--o{ R_REQUESTUPDATES : "Request"
  R_STATUS |o--o{ R_STATUS : "Next Status"
  R_STATUSCATEGORY ||--o{ R_STATUS : "Status Category"
```

**Coded columns** (their values and meanings are on the table page): [R_ISSUEPROJECT.systemstatus](../../source/data-model/r/r_issueproject.md#codes), [R_ISSUESYSTEM.systemstatus](../../source/data-model/r/r_issuesystem.md#codes), [R_REQUEST.priority](../../source/data-model/r/r_request.md#codes), [R_REQUEST.priorityuser](../../source/data-model/r/r_request.md#codes), [R_REQUEST.duetype](../../source/data-model/r/r_request.md#codes), [R_REQUEST.confidentialtype](../../source/data-model/r/r_request.md#codes), [R_REQUEST.confidentialtypeentry](../../source/data-model/r/r_request.md#codes), [R_REQUEST.nextaction](../../source/data-model/r/r_request.md#codes), [R_REQUEST.taskstatus](../../source/data-model/r/r_request.md#codes), [R_REQUESTACTION.isescalated](../../source/data-model/r/r_requestaction.md#codes), [R_REQUESTACTION.confidentialtype](../../source/data-model/r/r_requestaction.md#codes), [R_REQUESTACTION.isselfservice](../../source/data-model/r/r_requestaction.md#codes), [R_REQUESTACTION.priority](../../source/data-model/r/r_requestaction.md#codes), [R_REQUESTACTION.priorityuser](../../source/data-model/r/r_requestaction.md#codes), [R_REQUESTACTION.taskstatus](../../source/data-model/r/r_requestaction.md#codes), [R_REQUESTTYPE.confidentialtype](../../source/data-model/r/r_requesttype.md#codes), [R_REQUESTUPDATE.confidentialtypeentry](../../source/data-model/r/r_requestupdate.md#codes).
