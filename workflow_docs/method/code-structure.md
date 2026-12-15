# Code structure

Part of [the method](../method.md). Snapshot of the "Code structure" tab of the Claude Doc ["Building apps with Claude: the method"](https://claude.ai/artifact/CNNN4eUxaLSfQh2ohtNAP4), revision 44, taken on 2026-12-15.

How the code is laid out (set up in step 9, the walking skeleton, on the stack decided in step 8) and the rules every agent follows when it writes code. Read this part before touching code.

## Folders

The folder layout is itself context: where a file sits and what it is called tell Claude its rules before it reads a line. The code splits into three sides that never import each other. The UI is the same code on every platform the app targets: web, desktop, iOS, Android. The platform side does what each platform does differently: the browser on the web, the operating system elsewhere. The server holds the data and the logic users share. Only types and the schemas of the API contracts cross, through `shared/`.

```mermaid
flowchart TB
  subgraph UI["ui/ (same code on every platform)"]
    FEAT["features/F-NNN-name/"] --> CLIENT["client/"]
    FEAT --> PRIM["primitives/"]
  end
  CLIENT -->|browser APIs, IPC, native bridge| PLAT["platform/ (per-OS code)"]
  CLIENT -->|network calls only, checked against shared/| SRV["server/ (features/, entities/, core/, jobs/)"]
  UI -. types and schemas .-> SHARED["shared/ (types, API contract schemas)"]
  PLAT -. types and schemas .-> SHARED
  SRV -. types and schemas .-> SHARED
```

| Folder | What it holds | May import |
| --- | --- | --- |
| `ui/features/` | One folder per registry feature, e.g. `F-012-apply-coupon/`: its screens, logic and tests, variants included | `ui/client/`, `ui/primitives/`, `shared/`. Never another feature; never `platform/` or `server/`, not even their types |
| `ui/client/` | The only code that talks to the platform side (browser APIs on the web, IPC on desktop, the native bridge on mobile) and to the server (network calls) | `shared/` |
| `ui/primitives/` | UI building blocks and the navigation shell, used by every feature: one folder per primitive of the design system, named after it (UI-03-button/), and the tokens in one file generated from docs/design-system.yaml | `shared/` |
| `platform/` | Per-platform code, one folder per capability: `startup/`, `notifications/`, `update/`. On-device background jobs found in step 5 live here too. On the web, this side is what the browser offers: service worker, web push, local storage | `shared/`. Never `ui/` or `server/` |
| `server/features/` | One folder per registry feature that needs the server, named like its UI folder (`F-012-apply-coupon/`): its API handlers, the logic of its own use case and its tests; it reads and writes data only through the entities | `server/core/`, `server/entities/`, `shared/`. Never another feature; never `ui/` or `platform/` |
| `server/entities/` | One folder per registry entity that the server stores, e.g. `E-03-cart/`: access to its tables, its states (`SM-E-03`), the rules that hold whichever feature changes it, and their tests | `server/core/`, `shared/`. Never a feature or another entity; never `ui/` or `platform/` |
| `server/core/` | The server framework: HTTP, auth, database access, logging, feature flags | `shared/` |
| `server/jobs/` | Server background jobs found in step 5: expiry, cleanup, scheduled sends | `server/core/`, `server/entities/`, `shared/` |
| `shared/` | Types that cross a boundary, including the API contracts between client and server, each written as a schema that its type is derived from and that the server checks every request against, and nothing else | Nothing |
| `tools/app/` | The app command that drives the real app for runtime verification. Never shipped | `shared/`. Nothing in `src/` imports it |
| `verify/lean/` | Lean reference versions and their proofs, only where a decision asks for one. Never shipped | Nothing. Nothing in `src/` imports it |
| `.claude/skills/tool-id-database/` | The shared skill that builds the registry database from the docs and runs its checks, copied into every app with the method and never edited there. Never shipped | Nothing. Nothing in src/ imports it |
| `infra/` | The infrastructure as code, at the repo's root: one file or folder per resource, named after it (`IR-02-jobs-queue.tf`), and the size of the server and of each store, read from `docs/system-design/infrastructure.yaml`, never typed. Never shipped with the app | Nothing. Nothing in `src/` imports it |

A feature's spec lives in `docs/features/F-012-apply-coupon.md`, where both its UI folder and its server folder can point to it.

A feature's visible tests sit in its folders; its hidden tests (see [Verification](verification.md#tests-claude-cannot-game)) sit outside this repo, in a private repo the builder cannot read, which CI checks out.

`ui/client/` and `ui/primitives/` are the app framework: written once, with navigation, rendering and IPC, and every feature plugs into them. A change to them is its own task and pull request.

When two features must talk, they go through the framework: a route or a message, never a direct import. When the UI needs the operating system or the server, it calls `ui/client/`, and a feature never checks which platform it runs on. The server never assumes the latest app: installed apps keep old versions for months, and an open web page runs its old code until it reloads, so an API change keeps them working until the oldest supported version drops. The stack itself is a step 8 decision (`D`); this layout holds whichever one is chosen.

## Rules

| Rule | Why it helps Claude | How it holds |
| --- | --- | --- |
| One folder per feature | One folder holds the whole context, and parallel sessions do not collide | A task changes one feature's folders (its UI side, its server side, or both); needing another feature's folder means splitting the task. It may also change the entities its feature's spec lists, and then runs the tests of every feature that uses them |
| One folder per entity | Logic that several features share is written once, and an entity's rule changes in one place | Features and jobs reach the data only through the entities; lint fails the build when an entity imports a feature or another entity |
| Import bans (the folder table) | No hidden coupling: a change cannot break code it does not touch, on any platform | Lint rules run in CI; a banned import fails the build |
| No comments in code | Comments go stale, and Claude trusts what it reads | A lint rule or the review rejects any comment |
| Names carry rules | Claude knows a file's constraints from its name, before opening it | The markers below, listed in `CLAUDE.md`; lint checks what it can |
| The look comes from the design system | A feature cannot drift from the design, and a new colour is one change in one place | The token lint fails the build on a raw colour, font or size in `ui/features/`: features use the primitives and their tokens |
| The sizes come from the infrastructure file | The infrastructure cannot drift from its plan, and a size changes in one place, checked against the NFRs | The infra lint fails the build on a number typed in a sized field of `infra/` (instances, replicas, zones, retries, backup interval): it reads `docs/system-design/infrastructure.yaml`. A drift check fails it when the real infrastructure no longer matches `infra/` |

## File-name markers

TypeScript shown; the same idea works in any language.

| Marker | What it tells Claude | Example |
| --- | --- | --- |
| `.web.ts`, `.ios.ts`, `.android.ts`, `.desktop.ts` | Built only for that platform; the build picks the right file | `platform/notifications/push.ios.ts` |
| `.hot.ts` | Runs on every frame or tick: no allocations | `ui/features/F-030-map/pan.hot.ts` |
| `.test.ts` | Written by the test writer, never by the builder; a code commit that changes it fails CI | `ui/features/F-012-apply-coupon/coupon.test.ts` |
| `.fixture.ts` | Test data, locked like the tests; its values never appear in feature code unless the spec names them | `server/features/F-012-apply-coupon/coupons.fixture.ts` |

## Pitfalls

| Pitfall | Why it hurts | Instead |
| --- | --- | --- |
| Features importing each other | A change in one feature breaks another, and Claude must read the whole app | Talk through the framework; import bans fail the build |
| The same entity rule written in two features | The copies drift: one feature lets through what the other refuses | The rule lives in the entity's folder, and both features call it |
| Importing a type from the other side | The UI starts to depend on platform code, and one side's change breaks the other's build | Types that cross live in `shared/`, and only there |
| Platform checks inside a feature ("if iOS…") | Every feature fills up with branches for every platform | Per-platform code in `platform/`, picked by file suffix; the feature calls `ui/client/` |
| Comments as documentation | They drift from the code, and Claude believes them | Clear names, types and tests; the why in the registry's decisions |
| Sharing logic between app and server by import | A server change silently changes the app, or the reverse, and old app versions break | Only types and API contracts in shared/; behavior lives on one side |
