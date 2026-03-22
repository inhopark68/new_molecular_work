# Lab Workflow Refactor Package

This package contains the proposed refactor skeleton discussed in chat.

Included:
- Entity DAOs: `PlasmidsDao`, `SamplesDao`, `ExperimentsDao`
- Query DAOs: `DashboardQueryDao`, `PlasmidDetailQueryDao`, `LineageQueryDao`
- Constants: experiment/sample types and statuses
- Service: `QuickActionService` with validation + transaction boundaries

Notes:
- `WorkflowDao` is intentionally omitted.
- Query DAOs use `rxdart` (`Rx.combineLatest3`) instead of polling loops.
- `part '*.g.dart'` files are not included; generate them in your project with `build_runner`.
- Imports assume placement under your existing `lib/` tree and may need slight path adjustments.
