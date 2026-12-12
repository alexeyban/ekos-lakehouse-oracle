---
title: "Data dictionary — S"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.66cbe0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — S

Every column of area **S**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `s_expensetype_id` | numeric(10,0) | no | identifier | Expense Type | Expense report type |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `isinvoiced` | character(1) | no | flag | Invoiced | Is this invoiced? | `Y`, `N`<br>check `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `c_uom_id` | numeric(10,0) | no | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `m_product_category_id` | numeric(10,0) | no | identifier | Product Category | Category of a Product | → [M_PRODUCT_CATEGORY](../../source/data-model/m/m_product_category.md) |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `c_taxcategory_id` | numeric(10,0) | no | identifier | Tax Category | Tax Category | → [C_TAXCATEGORY](../../source/data-model/c/c_taxcategory.md) |
| [S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md) | `s_expensetype_uu` | character varying(36) | yes | text | S_ExpenseType_UU | S_ExpenseType_UU |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `s_resource_id` | numeric(10,0) | no | identifier | Resource | Resource |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `s_resourcetype_id` | numeric(10,0) | no | identifier | Resource Type | Resource Type | → [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `isavailable` | character(1) | no | flag | Available | Resource is available | `Y`, `N`<br>check `isavailable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `chargeableqty` | numeric | yes | quantity | Chargeable Quantity | Chargeable Quantity |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `percentutilization` | numeric | no | number | % Utilization | % Utilization | check `percentutilization >= 0::numeric` |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `dailycapacity` | numeric | yes | number | Daily Capacity | Daily Capacity |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `ismanufacturingresource` | character(1) | yes | flag | Manufacturing Resource | Manufacturing Resource | `Y`, `N`<br>check `ismanufacturingresource = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `waitingtime` | numeric | yes | number | Waiting Time | Workflow Simulation Waiting time |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `manufacturingresourcetype` | character(2) | yes | code | Manufacturing Resource Type | Manufacturing Resource Type | `PL` = Production Line; `PT` = Plant; `WC` = Work Center; `WS` = Work Station |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `queuingtime` | numeric | yes | number | Queuing Time | Queue time is the time a job waits at a work center before begin handled. |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `planninghorizon` | numeric(10,0) | yes | number | Planning Horizon | The planning horizon is the amount of time (Days) an organisation will look into the future when preparing a strategic plan. |  |
| [S_RESOURCE](../../source/data-model/s/s_resource.md) | `s_resource_uu` | character varying(36) | yes | text | S_Resource_UU | S_Resource_UU |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `s_resourceassignment_id` | numeric(10,0) | no | identifier | Resource Assignment | Resource Assignment |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `s_resource_id` | numeric(10,0) | no | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `assigndatefrom` | timestamp without time zone | no | timestamp | Assign From | Assign resource from |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `assigndateto` | timestamp without time zone | yes | timestamp | Assign To | Assign resource until |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `isconfirmed` | character(1) | no | flag | Confirmed | Assignment is confirmed | `Y`, `N`<br>check `isconfirmed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) | `s_resourceassignment_uu` | character varying(36) | yes | text | S_ResourceAssignment_UU | S_ResourceAssignment_UU |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `s_resourcetype_id` | numeric(10,0) | no | identifier | Resource Type | Resource Type |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `issingleassignment` | character(1) | no | flag | Single Assignment only | Only one assignment at a time (no double-booking or overlapping) | `Y`, `N`<br>check `issingleassignment = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `c_uom_id` | numeric(10,0) | no | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `allowuomfractions` | character(1) | no | flag | Allow UoM Fractions | Allow Unit of Measure Fractions | `Y`, `N`<br>check `allowuomfractions = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `timeslotstart` | timestamp without time zone | yes | timestamp | Slot Start | Time when timeslot starts |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `timeslotend` | timestamp without time zone | yes | timestamp | Slot End | Time when timeslot ends |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `istimeslot` | character(1) | no | flag | Time Slot | Resource has time slot availability | `Y`, `N`<br>check `istimeslot = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `isdateslot` | character(1) | no | flag | Day Slot | Resource has day slot availability | `Y`, `N`<br>check `isdateslot = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `onsunday` | character(1) | no | flag | Sunday | Available on Sundays | `Y`, `N`<br>check `onsunday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `onmonday` | character(1) | no | flag | Monday | Available on Mondays | `Y`, `N`<br>check `onmonday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `ontuesday` | character(1) | no | flag | Tuesday | Available on Tuesdays | `Y`, `N`<br>check `ontuesday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `onwednesday` | character(1) | no | flag | Wednesday | Available on Wednesdays | `Y`, `N`<br>check `onwednesday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `onthursday` | character(1) | no | flag | Thursday | Available on Thursdays | `Y`, `N`<br>check `onthursday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `onfriday` | character(1) | no | flag | Friday | Available on Fridays | `Y`, `N`<br>check `onfriday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `onsaturday` | character(1) | no | flag | Saturday | Available on Saturday | `Y`, `N`<br>check `onsaturday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `m_product_category_id` | numeric(10,0) | no | identifier | Product Category | Category of a Product | → [M_PRODUCT_CATEGORY](../../source/data-model/m/m_product_category.md) |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `c_taxcategory_id` | numeric(10,0) | no | identifier | Tax Category | Tax Category | → [C_TAXCATEGORY](../../source/data-model/c/c_taxcategory.md) |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `chargeableqty` | numeric | yes | quantity | Chargeable Quantity | Chargeable Quantity |  |
| [S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md) | `s_resourcetype_uu` | character varying(36) | yes | text | S_ResourceType_UU | S_ResourceType_UU |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `s_resourceunavailable_id` | numeric(10,0) | no | identifier | Resource Unavailability | Resource Unavailability |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `s_resource_id` | numeric(10,0) | no | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `datefrom` | timestamp without time zone | no | timestamp | Date From | Starting date for a range |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `dateto` | timestamp without time zone | yes | timestamp | Date To | End date of a date range |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_RESOURCEUNAVAILABLE](../../source/data-model/s/s_resourceunavailable.md) | `s_resourceunavailable_uu` | character varying(36) | yes | text | S_ResourceUnAvailable_UU | S_ResourceUnAvailable_UU |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `s_timeexpense_id` | numeric(10,0) | no | identifier | Expense Report | Time and Expense Report |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `documentno` | character varying(30) | no | text | Document No | Document sequence number of the document |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `c_bpartner_id` | numeric(10,0) | no | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `datereport` | timestamp without time zone | no | timestamp | Report Date | Expense/Time Report Date |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `m_pricelist_id` | numeric(10,0) | no | identifier | Price List | Unique identifier of a Price List | → [M_PRICELIST](../../source/data-model/m/m_pricelist.md) |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `isapproved` | character(1) | no | flag | Approved | Indicates if this document requires approval | `Y`, `N` |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `docstatus` | character(2) | no | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/s/s_timeexpense.md#codes) |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `docaction` | character(2) | no | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/s/s_timeexpense.md#codes) |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `approvalamt` | numeric | yes | amount | Approval Amount | Document Approval Amount |  |
| [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) | `s_timeexpense_uu` | character varying(36) | yes | text | S_TimeExpense_UU | S_TimeExpense_UU |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `s_timeexpenseline_id` | numeric(10,0) | no | identifier | Expense Line | Time and Expense Report Line |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `s_timeexpense_id` | numeric(10,0) | no | identifier | Expense Report | Time and Expense Report | → [S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `istimereport` | character(1) | no | flag | Time Report | Line is a time report only (no expense) | `Y`, `N`<br>check `istimereport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `dateexpense` | timestamp without time zone | yes | timestamp | Expense Date | Date of expense |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `expenseamt` | numeric | yes | amount | Expense Amount | Amount for this expense |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_currency_id` | numeric(10,0) | yes | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `convertedamt` | numeric | yes | amount | Converted Amount | Converted Amount |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `s_resourceassignment_id` | numeric(10,0) | yes | identifier | Resource Assignment | Resource Assignment | → [S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `note` | character varying(255) | yes | text | Note | Optional additional user defined information |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `isinvoiced` | character(1) | no | flag | Invoiced | Is this invoiced? | `Y`, `N`<br>check `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_invoiceline_id` | numeric(10,0) | yes | identifier | Invoice Line | Invoice Detail Line | → [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `invoiceprice` | numeric | yes | amount | Invoice Price | Unit price to be invoiced or 0 for default price |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_uom_id` | numeric(10,0) | yes | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_orderline_id` | numeric(10,0) | yes | identifier | Sales Order Line | Sales Order Line | → [C_ORDERLINE](../../source/data-model/c/c_orderline.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_projectphase_id` | numeric(10,0) | yes | identifier | Project Phase | Phase of a Project | → [C_PROJECTPHASE](../../source/data-model/c/c_projectphase.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `c_projecttask_id` | numeric(10,0) | yes | identifier | Project Task | Actual Project Task in a Phase | → [C_PROJECTTASK](../../source/data-model/c/c_projecttask.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `s_timetype_id` | numeric(10,0) | yes | identifier | Time Type | Type of time recorded | → [S_TIMETYPE](../../source/data-model/s/s_timetype.md) |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N` |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `qtyinvoiced` | numeric | yes | quantity | Quantity Invoiced | Invoiced Quantity |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `qtyreimbursed` | numeric | yes | quantity | Quantity Reimbursed | The reimbursed quantity |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `priceinvoiced` | numeric | yes | amount | Price Invoiced | The priced invoiced to the customer (in the currency of the customer&#039;s AR price list) - 0 for default price |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `pricereimbursed` | numeric | yes | amount | Price Reimbursed | The reimbursed price (in currency of the employee&#039;s AP price list) |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `s_timeexpenseline_uu` | character varying(36) | yes | text | S_TimeExpenseLine_UU | S_TimeExpenseLine_UU |  |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `linenetamt` | numeric | yes | amount | Line Amount | Line Extended Amount (Quantity * Actual Price) without Freight and Charges |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `s_timetype_id` | numeric(10,0) | no | identifier | Time Type | Type of time recorded |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [S_TIMETYPE](../../source/data-model/s/s_timetype.md) | `s_timetype_uu` | character varying(36) | yes | text | S_TimeType_UU | S_TimeType_UU |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `s_training_id` | numeric(10,0) | no | identifier | Training | Repeated Training |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `documentnote` | character varying(2000) | yes | text | Document Note | Additional information for a Document |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `descriptionurl` | character varying(120) | yes | text | Description URL | URL for the description |  |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `m_product_category_id` | numeric(10,0) | no | identifier | Product Category | Category of a Product | → [M_PRODUCT_CATEGORY](../../source/data-model/m/m_product_category.md) |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `c_taxcategory_id` | numeric(10,0) | no | identifier | Tax Category | Tax Category | → [C_TAXCATEGORY](../../source/data-model/c/c_taxcategory.md) |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `c_uom_id` | numeric(10,0) | no | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [S_TRAINING](../../source/data-model/s/s_training.md) | `s_training_uu` | character varying(36) | yes | text | S_Training_UU | S_Training_UU |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `s_training_class_id` | numeric(10,0) | no | identifier | Training Class | The actual training class instance |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `s_training_id` | numeric(10,0) | no | identifier | Training | Repeated Training | → [S_TRAINING](../../source/data-model/s/s_training.md) |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `startdate` | timestamp without time zone | no | timestamp | Start Date | First effective day (inclusive) |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `enddate` | timestamp without time zone | no | timestamp | End Date | Last effective date (inclusive) |  |
| [S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md) | `s_training_class_uu` | character varying(36) | yes | text | S_Training_Class_UU | S_Training_Class_UU |  |
