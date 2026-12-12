---
title: "Technical debt register"
order: 0
ekos_generated: true
doc_id: DEBT
purpose: "Broken references, dead code, cycles and quality metrics below their target."
owner: "Solution Architect"
status: generated
version: 2.595458
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Technical debt register

## Data product

> **No run evidence collected yet.** Run `python -m lakehouse_docs collect` (see the docs tool README) and regenerate: this page then shows the latest reconciliation, test, quality and health results.

Quality metrics of the generated project below their target, and transformation specifications whose logic could only partly be described. Each is work owed, not a defect in the data.

_None in the collected evidence._

## Source application

Work the source application's code owes, from the RFC 0233 reference integrity check: references that resolve to nothing or to several objects, and dependency cycles.

Module cycles: **22**. Unused tables and views: **39 Table**. Details: [Findings](../../source/findings/index.md).

| kind | reference | where | why |
|---|---|---|---|
| `ReferenceCycle` | `ChartBuilder → MChart` | org.adempiere.base/src/org/adempiere/apps/graph/ChartBuilder.java:69 | 2 JavaTypes depend on each other in a cycle: ChartBuilder → MChart |
| `ReferenceCycle` | `AnnotationBasedEventManager → SimpleEventHandler` | org.adempiere.base/src/org/adempiere/base/AnnotationBasedEventManager.java:73 | 2 JavaTypes depend on each other in a cycle: AnnotationBasedEventManager → SimpleEventHandler |
| `ReferenceCycle` | `AbstractExcelExporter → AbstractXLSXExporter → Adempiere → AdempiereDatabase → AdempiereException → AfterLoginEventDelegate → ArchiveEngine → AutoCommitConnectionBroker and 280 more` | org.adempiere.base/src/org/adempiere/impexp/AbstractExcelExporter.java:53 | 288 JavaTypes depend on each other in a cycle: AbstractExcelExporter → AbstractXLSXExporter → Adempiere → AdempiereDatabase → AdempiereException → AfterLoginEventDelegate → ArchiveEngine → AutoCommitConnectionBroker and 280 more |
| `ReferenceCycle` | `DocActionDelegate → MProjectIssue` | org.adempiere.base/src/org/adempiere/model/DocActionDelegate.java:59 | 2 JavaTypes depend on each other in a cycle: DocActionDelegate → MProjectIssue |
| `ReferenceCycle` | `IInfoColumn → MInfoColumn` | org.adempiere.base/src/org/adempiere/model/IInfoColumn.java:25 | 2 JavaTypes depend on each other in a cycle: IInfoColumn → MInfoColumn |
| `ReferenceCycle` | `MRelationType → PORelationException` | org.adempiere.base/src/org/adempiere/model/MRelationType.java:55 | 2 JavaTypes depend on each other in a cycle: MRelationType → PORelationException |
| `ReferenceCycle` | `MSLACriteria → SLACriteria` | org.adempiere.base/src/org/compiere/model/MSLACriteria.java:40 | 2 JavaTypes depend on each other in a cycle: MSLACriteria → SLACriteria |
| `ReferenceCycle` | `ConfigurationData → IDatabaseConfig` | org.adempiere.install/src/org/compiere/install/ConfigurationData.java:72 | 2 JavaTypes depend on each other in a cycle: ConfigurationData → IDatabaseConfig |
| `ReferenceCycle` | `IImportProcessor → ReplicationProcessor` | org.adempiere.replication.server/src/org/adempiere/server/rpl/IImportProcessor.java:40 | 2 JavaTypes depend on each other in a cycle: IImportProcessor → ReplicationProcessor |
| `ReferenceCycle` | `AddSchedulerCallable → AdempiereServerMgr → ClusterServerMgr → GetAllCallable → GetServerCallable → GetServerCountCallable → GetStartTimeCallable → ReloadCallable and 6 more` | org.adempiere.server/src/main/server/org/idempiere/server/cluster/callable/AddSchedulerCallable.java:39 | 14 JavaTypes depend on each other in a cycle: AddSchedulerCallable → AdempiereServerMgr → ClusterServerMgr → GetAllCallable → GetServerCallable → GetServerCountCallable → GetStartTimeCallable → ReloadCallable and 6 more |
| `ReferenceCycle` | `GetSystemInfoCallable → SystemInfo` | org.adempiere.server/src/main/server/org/idempiere/server/cluster/callable/GetSystemInfoCallable.java:37 | 2 JavaTypes depend on each other in a cycle: GetSystemInfoCallable → SystemInfo |
| `ReferenceCycle` | `WProcessParameter → WProcessParameterForm` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/apps/form/WProcessParameter.java:38 | 2 JavaTypes depend on each other in a cycle: WProcessParameter → WProcessParameterForm |
| `ReferenceCycle` | `WTabEditor → WTabEditorForm` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/apps/form/WTabEditor.java:94 | 2 JavaTypes depend on each other in a cycle: WTabEditor → WTabEditorForm |
| `ReferenceCycle` | `ListModelTable → WTableModelEvent` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/component/ListModelTable.java:43 | 2 JavaTypes depend on each other in a cycle: ListModelTable → WTableModelEvent |
| `ReferenceCycle` | `WBinaryEditor → WMediaDialog` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WBinaryEditor.java:39 | 2 JavaTypes depend on each other in a cycle: WBinaryEditor → WMediaDialog |
| `ReferenceCycle` | `WRecordEditor → WRecordIDDialog` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WRecordEditor.java:63 | 2 JavaTypes depend on each other in a cycle: WRecordEditor → WRecordIDDialog |
| `ReferenceCycle` | `InfoProductWindow → InvoiceHistory` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/info/InfoProductWindow.java:79 | 2 JavaTypes depend on each other in a cycle: InfoProductWindow → InvoiceHistory |
| `ReferenceCycle` | `ADForm → ADTabpanel → ADTreePanel → ADWindow → ADWindowContent → ADWindowToolbar → AEnv → AboutWindow and 172 more` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/panel/ADForm.java:49 | 180 JavaTypes depend on each other in a cycle: ADForm → ADTabpanel → ADTreePanel → ADWindow → ADWindowContent → ADWindowToolbar → AEnv → AboutWindow and 172 more |
| `ReferenceCycle` | `ChangePasswordPanel → LoginPanel → LoginWindow → PasswordResetPanel → ResetPasswordPanel → RolePanel → ValidateMFAPanel` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/panel/ChangePasswordPanel.java:61 | 7 JavaTypes depend on each other in a cycle: ChangePasswordPanel → LoginPanel → LoginWindow → PasswordResetPanel → ResetPasswordPanel → RolePanel → ValidateMFAPanel |
| `ReferenceCycle` | `InfoSchedule → WSchedule` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/window/InfoSchedule.java:76 | 2 JavaTypes depend on each other in a cycle: InfoSchedule → WSchedule |
| `ReferenceCycle` | `Convert_PostgreSQL → DB_PostgreSQL → TablePartitionService` | org.compiere.db.postgresql.provider/src/org/compiere/dbPort/Convert_PostgreSQL.java:39 | 3 JavaTypes depend on each other in a cycle: Convert_PostgreSQL → DB_PostgreSQL → TablePartitionService |
| `ReferenceCycle` | `EditorAction → WPrintFormatEditor` | org.idempiere.printformat.editor/src/org/idempiere/printformat/editor/action/EditorAction.java:38 | 2 JavaTypes depend on each other in a cycle: EditorAction → WPrintFormatEditor |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="debt-plan" -->
<!-- Which debt is paid down when, and by whom. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="source-debt-plan" -->
<!-- Which debt is paid down when, and by whom. -->
<!-- /ekos:manual -->
