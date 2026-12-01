# Vector Integration — Implementation Within Portal API Permission (Reinvestigation)

**Document type:** Investigation only (no AL implementation)  
**Date:** 2026-12-01  
**Workspace:** `c:\Users\Neera\Documents\AL\Polaris\Portal API permission`  
**Supersedes conclusions in:** `docs/Vector_Portal_API_Extension_Investigation.md` regarding “Portal cannot depend on Immediate Deployment” and “cannot host Vector APIs”  
**Decision constraint:** Primary Vector API objects and orchestration **must** live in Portal API Permission. Dependencies may be referenced/extended only via supported BC mechanisms; full relocation of the solution to another extension is out of scope.

---

## 1. Executive Summary

### What changed since the prior report

| Prior conclusion | Updated finding |
|------------------|-----------------|
| Portal does not depend on Immediate Deployment | **Obsolete.** `app.json` now includes Immediate Deployment `67c5ed64-…` v`1.0.0.37`. Symbol package present in `.alpackages`. |
| Portal cannot reference ImmDeploy MES/GRN APIs | **Obsolete.** Key ImmDeploy pages/tables/codeunits are **default Public** (no `Access = Internal`). |
| Vector APIs should live in Immediate Deployment | **Out of scope.** This reinvestigation plans Portal-hosted Vector APIs that **reuse** ImmDeploy/HOTFIX/RGP/QC where possible. |

### Revised verdict

**Feasible to host the Vector API surface and orchestration in Portal API Permission**, provided:

1. **`idRanges` are expanded** before development (current `90000–90010` has only **6 free IDs** — hard blocker).  
2. Portal creates **new** Vector API pages/codeunits (ImmDeploy API pages are `Extensible = false`, so fields like `vectorDocNo` cannot be PageExtended onto 85200/85205/85220).  
3. Portal **references** ImmDeploy for MES Task Process, posted receipt Qty. Invoiced (85220), Reservation/ILE/Lot APIs, and MES Idempotency **table** (write path must be completed in Portal — ImmDeploy never inserts).  
4. **One unavoidable dependency change:** RGP Module needs a **minimal silent-post API entry point** (existing `PostRGP` is GUI-bound; public lower procedures require uninitialized report state).  
5. Undo Posted RGP Receipt has **no existing design** — Portal can orchestrate a designed reversal, but inventory/tracking safety requires careful RGP Module cooperation or fully Portal-owned reverse journal logic with high risk.

### Classification legend (used throughout)

| Tag | Meaning |
|-----|---------|
| **Portal-only** | New objects/logic entirely in Portal |
| **Portal-ref-dependency** | Portal calls/reads existing Public dependency objects |
| **Portal-subscriber** | Event subscribers in Portal on standard or dependency publishers |
| **Requires-dependency-mod** | Dependency source must change (minimum change stated) |
| **Requires-standard-BC** | Uses standard BC tables/codeunits (Purch.-Post, Item Jnl.-Post Batch, undo CUs, etc.) |

---

## 2. Updated Extension Baseline

### 2.1 Portal `app.json` (verified)

| Property | Value |
|----------|-------|
| id | `a4eb96a8-3c6b-4f9c-9dbe-aaf1203c0188` |
| name | Portal API Permissions |
| publisher | DynoCore IT Services |
| version | `1.0.0.2` |
| application / runtime | `26.0.0.0` / `15.0` |
| idRanges | **`90000`–`90010`** |
| New dependency | **Immediate Deployment** `67c5ed64-c19b-4d0c-90bd-98cd47c35c77` v`1.0.0.37` |
| Other key deps | HOTFIX, RGP Module, Polaris, QualityControl, India Gate Entry, … |

### 2.2 Existing Portal objects (unchanged)

| ID | Type | Name |
|----|------|------|
| 90000 | API Page | API Purchase Order Header RO |
| 90001 | API Page | API Purchase Order Lines RO |
| 90003 | API Page | Sub Order Comp. Vend API RO |
| 90004 | API Page | Sub Order Comp. List API RO |
| 90005 | PermissionSet | Portal API Read |

**Free IDs today:** `90002`, `90006`–`90010` → **6**.

### 2.3 Immediate Deployment accessibility (verified)

| Object | Access | Extensible | Portal can |
|--------|--------|------------|------------|
| Pages 85200/85201/85205/85220 | Public | **false** | Reference in permissions; **cannot PageExtend**; can create **new** API pages on same SourceTable |
| Pages 85235/85236/85237 (ILE/Reserv/Lot) | Public | (default) | Reference / pattern reuse |
| Pages 85510/85511 MES Task APIs | Public | false | Reference; own Vector façade optional |
| CU 85532 `Process` | Public | — | Call `Process(TaskHeader)` |
| Table 85506 MES Idempotency | Public | — | R/W if permissions granted |
| Enum 85501 MES Task Type | Public | **true** | **EnumExtension** allowed |
| Install CUs 85025–85029 | Internal | — | **Cannot** call |

**MES Idempotency gap:** ImmDeploy validates processed Correlation IDs but **never Inserts** idempotency rows in source. Portal must implement the write side (or its own Vector idempotency table).

### 2.4 Circular dependency

```
Portal → Immediate Deployment → HOTFIX → (Polaris, RGP, QC, …)
Portal → HOTFIX / RGP / QC / Polaris
```

Immediate Deployment does **not** depend on Portal. **No circular dependency** if Portal remains a consumer only.

---

## 3. Object ID Planning (prerequisite)

### 3.1 Conflicts

| Conflict | Detail |
|----------|--------|
| ImmDeploy `85000–90000` vs Portal `90000–90010` | Overlap at **90000**. ImmDeploy has **no object 90000** today, but range claim remains. Recommend ImmDeploy shrink `to: 89999` **or** Portal vacate 90000 (hard with existing page 90000). |
| ReadOnly app `8a6104f2-…` | Same name “Portal API Permissions”, same `90000–90010`, overlapping objects. **Cannot coexist** with this Portal app in one tenant if object IDs collide across apps. Confirm which app is installed. |
| RGP Module range | Declares a very wide band (includes 90000s). Used objects are mainly 70000/501xx — compile already works with Portal; treat as soft risk when expanding. |
| HOTFIX | `95000–96000` — avoid for Portal expansion. |
| QC | `75000–76500` — avoid. |

### 3.2 Recommended Portal range expansion (proposal only — not applied)

Expand Portal `idRanges` to a dedicated block that ImmDeploy does not claim, e.g.:

| Proposed band | Use |
|---------------|-----|
| Keep `90000–90010` | Existing RO APIs + PermissionSet |
| Add `90100–90499` | All new Vector objects |

*(Exact band must be confirmed against company PTE ID allocation. Investigation does not invent reserved corporate ranges beyond this proposal.)*

### 3.3 Proposed object allocation (within `90100–90499`)

| Block | IDs | Objects |
|-------|-----|---------|
| Enums / EnumExt | 90100–90109 | Vector Stock Move Type; Vector Move Reason map; **EnumExt MES Task Type → Assign Sales** |
| Tables | 90110–90119 | Vector Idempotency (or staging); optional Vector API Request Log |
| TableExtensions | 90120–90149 | Purchase Header/Line; Purch. Rcpt. Header/Line; Sales Shipment Header/Line; Return Shipment Header/Line; Item Journal Line; RGP Header; Posted RGP Header/Line; optional Warehouse Receipt Header/Line |
| Codeunits | 90150–90169 | Vector DocNo Mgt; GRN Mgt; Stock Move Mgt; Tracking Mgt; Return Mgt; Reversal Guard (subscribers); RGP API Mgt; MES/GE Orchestration; Idempotency Mgt |
| API Pages | 90170–90199 | vectorDoc exposure APIs; vectorGrns; vectorStockMoves; vectorShortReceiptRequests; vectorReturnShipments; vectorRgp; vectorGateEntryAssignments; optional vectorMesTaskProcess action host |
| PermissionSets | 90200–90204 | Vector API Read; Vector API Write; Vector Posting |

**Estimated new objects:** ~45–60 — **impossible** in 6 free IDs without expansion.

---

## 4. Requirement Analysis (Portal-scoped)

---

### Requirement 1 — `vectorDocNo`

#### Target behavior
Unique, filterable Vector reference on applicable unposted/posted documents; duplicate protection; retry-safe creation; reuse ImmDeploy idempotency if possible.

#### Base tables needing fields (Portal TableExtensions)

| Table | Why | Classification |
|-------|-----|----------------|
| `Purchase Header` | Orders + Return Orders | **Portal-only** TableExt + **Requires-standard-BC** |
| `Purchase Line` | Optional line-level continuity | Portal-only TableExt |
| `Purch. Rcpt. Header` / `Purch. Rcpt. Line` | Posted GRN continuity | Portal-only TableExt |
| `Sales Shipment Header` / `Line` | Vector-owned outbound / undo block | Portal-only TableExt |
| `Return Shipment Header` / `Line` | Posted return continuity | Portal-only TableExt |
| `Item Journal Line` | Stock move batch identity | Portal-only TableExt |
| `RGP Header` / `Posted RGP Header` | RGP Vector ownership | Portal-only TableExt (RGP tables Public) |

**Do not reuse** HOTFIX Shipment Note `Vector Reference ID` or GE Assignment Gate Entry No. as `vectorDocNo` — different documents/contracts (**Assumption** pending Vector contract confirmation).

#### Uniqueness / retry

| Approach | Classification | Notes |
|----------|----------------|-------|
| Secondary key on `vectorDocNo` where non-blank | Portal-only | Per-table keys; empty allowed for non-Vector docs |
| Pre-insert lookup: if exists, return existing SystemId/No. | Portal-only codeunit | Retry-safe create |
| Table `MES Idempotency` (85506) | Portal-ref-dependency | **Portal must Insert/Update** rows — ImmDeploy only reads |
| Optional Portal `Vector Idempotency` table | Portal-only | Cleaner if MES Correlation GUID model does not fit Vector string keys |

#### Posting transfer

| Mechanism | Classification |
|-----------|----------------|
| Subscribe `Purch.-Post` OnBefore/OnAfter PurchRcptHeader/Line Insert — copy from Purchase Header/Line | **Portal-subscriber** + **Requires-standard-BC** |
| Subscribe Sales-Post for shipment headers/lines | Portal-subscriber |
| Subscribe Item Jnl.-Post Line OnAfterInitItemLedgEntry / document no. patterns for journal | Portal-subscriber |
| Warehouse path: HOTFIX already hooks `Whse.-Post Receipt` — Portal must **also** copy `vectorDocNo` on Whse receive → Purch. Rcpt. | Portal-subscriber (Whse.-Post Receipt / Purch.-Post after whse) |

#### API exposure

ImmDeploy pages **cannot** be extended (`Extensible = false`).

| API | Approach | Classification |
|-----|----------|----------------|
| New Portal Vector purchase / receipt API pages including `vectorDocNo` | Portal-only | Primary |
| Keep ImmDeploy 85200/85205 for non-Vector MES clients | Portal-ref-dependency | Do not break |
| Filter: OData `$filter=vectorDocNo eq '…'` | Requires field on API page | Portal-only pages |

---

### Requirement 2 — `vectorGrns`

#### Reuse ImmDeploy GRN path?

| Existing | Reuse? |
|----------|--------|
| 85200/85201 PO modify (Qty to Receive writeback) | **Partial** — pattern and permissions (`85004`) reusable as reference; Vector should call **Portal** orchestration API for create/post/undo with `vectorDocNo` + finance refs |
| 85205/85220 posted receipt read | **Yes for read** of standard fields; finance reference fields need Portal APIs once TableExt fields exist |
| Dedicated post/undo bound actions | **Missing** — Portal must add |

#### Recommended Portal design

1. **Create/Receive:** Portal codeunit sets Purchase Line qty-to-receive (and tracking) on existing PO — **Requires-standard-BC** + optional **Portal-ref-dependency** of ImmDeploy field patterns.  
2. **Post:** Call `Codeunit "Purch.-Post"` (or Purch.-Post Yes/No with HideDialog) — **Requires-standard-BC**. Prefer `SuppressCommit`/hide dialog patterns used elsewhere.  
3. **Undo:** Call `Codeunit "Undo Purchase Receipt Line"` after Portal validates Vector ownership — **Requires-standard-BC**; coexist with HOTFIX CU 95003 User Setup check.  
4. **Finance reference-only fields** on Purch. Rcpt. Header/Line (and staging on Purchase Line):

| Field | Location | Note |
|-------|----------|------|
| Vector Unit Cost | Line | Decimal — **not** written to `Direct Unit Cost` / `Unit Cost` used by valuation |
| Freight | Line | Decimal reference |
| GST % | Line | Decimal reference (not Tax Engine input) |
| GST Amount | Line | Decimal reference |
| Line Value | Line | Stored or flow from formula |
| GRN Value | Header | Sum/formula: `(Qty × PO Unit Cost) + Freight + GST` |

Classification: **Portal-only** TableExt fields + copy on Purch.-Post / Whse.-Post Receipt via **Portal-subscriber**.

**Must not** Validate into GST posting fields or Direct Unit Cost.

#### Warehouse Receipt impact

**Verified:** HOTFIX CU 95003 contains `Whse.-Post Receipt` and Warehouse Receipt Line logic copying Purchase Type/Benefit. If locations require receive, Vector GRN post may go **PO → Warehouse Receipt → Whse.-Post Receipt → Purch. Rcpt.**  

**Needs verification** per location setup whether Vector’s plants use Require Receive. Portal GRN Mgt must support both direct Purch.-Post Receive and Whse receive, copying Vector fields in both paths.

#### API shape (Portal)

- Entity set e.g. `vectorGrns` (header) + lines, **or** unbound codeunit API with actions `createAndPost`, `undo`.  
- Bound actions preferred for post/undo on a staging/document entity.  
Classification: **Portal-only** API + **Requires-standard-BC** posting.

---

### Requirement 3 — `vectorStockMoves`

#### Existing dependency APIs

| API | Use |
|-----|-----|
| 85236 Reservation Entry | Possible raw tracking write — **high risk** |
| 85237 Lot No. Information | Lot master |
| 85235 ILE | Read-back after post |
| Item Journal API page | **Missing** |

HOTFIX kitting/reclass shows safe pattern: build Item Journal Line → attach tracking → `Item Jnl.-Post Batch`.

#### Recommended approach

| Element | Classification |
|---------|----------------|
| Portal API page (journal buffer or direct IJL) | Portal-only |
| Portal codeunit Vector Stock Move Mgt. | Portal-only |
| Entry types: Reclass for location/IQC/Hold/NCR/reversal/inter-location; Negative Adj for IQC sample; Positive Adj for O&M | Requires-standard-BC |
| Reason Code mandatory validate | Portal-only + standard Reason Code table |
| Tracking: Portal Tracking Mgt wrapping reservation creation against IJL (not raw OData Reservation Entry from Vector) | Portal-only (+ study HOTFIX Component Dispatch tracking cleanup) |
| Post via `Item Jnl.-Post Batch` | Requires-standard-BC |
| No Transfer Order | Portal validation rejects TO document types |

**Safest lot/serial approach:** Never let Vector insert Reservation Entry rows directly. Accept tracking in API payload → Portal codeunit creates tracking specifications for the journal line using the same patterns as BC UI / HOTFIX dispatch.

**QC Hold/NCR/IQC:** Use locations/bins and Reason Codes agreed with QC; optionally validate against QualityControl tables (**Portal-ref-dependency**) without posting through QC documents unless required.

---

### Requirement 4 — `vectorShortReceiptRequests`

| Step | Classification |
|------|----------------|
| Create `Purchase Header` Document Type = Return Order (Open/Draft) | Portal-only API + Requires-standard-BC |
| Custom fields: Vector GRN No., Posted Purch. Receipt No./Line No., Short Qty | Portal-only TableExt on Purchase Header/Line |
| Link to posted receipt / item ledger (Appl.-to Item Entry where applicable) | Requires-standard-BC |
| Short lots/serials via Portal Tracking Mgt on return lines | Portal-only |
| Read API: Order No., Status (`Status` on Purchase Header), Vector GRN No. | Portal-only API page |
| Finance releases in BC UI/workflow | Out of Portal write path — Vector polls Status via read API |

No existing Purchase Return API in ImmDeploy — **must create in Portal** (not duplication).

---

### Requirement 5 — `vectorReturnShipments`

| Step | Classification |
|------|----------------|
| Find Return Order by No. / vectorDocNo; TestField Status = Released | Portal-only |
| Validate Vector ownership (`vectorDocNo` / Vector GRN No.) | Portal-only |
| Post Ship via `Purch.-Post` | Requires-standard-BC |
| Return `Last Return Shipment No.` / posted Return Shipment Header No. | Portal-only response |
| API action on Portal page/codeunit | Portal-only |

HOTFIX `Allow Purchase Return Shipment` is **not** code-enforced today — Portal should enforce Vector rules explicitly.

---

### Requirement 6 — Block BC-side reversals

#### Can Portal enforce without HOTFIX edits?

**Yes.** Multiple subscribers may attach to the same event.

| Reversal | Standard CU | Portal approach | Classification |
|----------|-------------|-----------------|-------------|
| Undo Purchase Receipt | `Undo Purchase Receipt Line` OnBeforeCode | Portal subscriber: if Purch. Rcpt. has `vectorDocNo` ≠ '' then Error | **Portal-subscriber** (coexists with HOTFIX 95003 User Setup check) |
| Undo Sales Shipment | `Undo Sales Shipment Line` (standard events) | Portal subscriber keyed on shipment `vectorDocNo` | **Portal-subscriber** + Requires-standard-BC |
| Correction posting / undo other docs | Case-by-case | Subscribe where events exist | Portal-subscriber |

**Ownership key:** presence of non-blank `vectorDocNo` (and optionally a Boolean `Vector Managed`).

**Do not** rely on PageExt action visibility (HOTFIX 95150 is insufficient alone).

**Ordering:** HOTFIX may Error first on missing Allow Undo; Portal adds Vector-owned block even when Allow Undo = true. Both Errors are acceptable.

**Vector-controlled undo:** Portal `vectorGrns` undo action sets a **single-instance codeunit / session flag** “VectorUndoAllowed” that Portal’s OnBeforeCode subscriber checks — so Vector API undo works while BC UI undo fails. Classification: **Portal-only** guard pattern.

---

### Requirement 7 — RGP

#### Calling existing Report 70000 from Portal

| Fact | Evidence |
|------|----------|
| `PostRGP` is **public** | Report-70000-RGPPost.al |
| Uses **StrMenu** / **Confirm** / **Message** | Lines 86–126 |
| `PostRGPOutShipment`, `PostRGPInReceipt`, etc. are **public** | Same report |
| Those procedures depend on report globals `RGPHeader`, `RGPLine`, `Ship`, `Receipt`, `InvSetup` set inside `PostRGP` | e.g. PostRGPOutShipment uses `RGPHeader` without re-loading from parameter |

**Conclusion:** Portal **cannot** safely call lower procedures without initialized report state. Calling `PostRGP` still hits GUI.

| Path | Classification |
|------|----------------|
| Minimum RGP change: add `PostRGPSilent(var RGPHead; PostShip: Boolean; PostReceipt: Boolean)` that sets globals and calls existing PostRGPOutbound/Inbound **without** StrMenu/Confirm/Message | **Requires-dependency-mod** (RGP Module) — **minimum necessary** |
| Portal API + codeunit calling `PostRGPSilent` after change | Portal-ref-dependency |
| Portal TableExt `vectorDocNo` on RGP Header / Posted RGP Header | Portal-only |

#### Undo Posted RGP Receipt

| Finding | Classification |
|---------|----------------|
| No Undo action/codeunit in RGP Module | Missing |
| Posting writes Posted RGP Header/Line and Item Journal (ILE) | Verified |
| Safe undo ≠ delete posted docs | Must reverse inventory via opposite journal / recreate open RGP quantities; handle tracking; avoid double-open qty |

**Minimum safe approach (investigation):**

1. Design **Requires-dependency-mod** in RGP: `UndoPostedRGPReceipt(PostedDocNo)` that validates not already undone, posts reversing Item Journal with tracking, updates Posted RGP + open RGP quantities.  
2. Portal exposes API action calling that procedure.

**Portal-only reverse journal without RGP updates** is technically possible but **unsafe** (orphaned Posted RGP vs inventory). **Not recommended.**

**Assumption:** Vector undo applies to Posted RGP **Receipt** posting type specifically — confirm with process owners.

---

### Requirement 8 — MES Task / Gate Entry / Assign Sales

| Capability | Existing | Portal approach | Classification |
|------------|----------|-----------------|-------------|
| MES Task APIs 85510/85511 | ImmDeploy | Vector may keep using them **or** Portal façade | Portal-ref-dependency |
| `MES Processing Mgt.Process` | Public | Call for SCM/PPC/etc. | Portal-ref-dependency |
| Assign Sales as MES Task Type | Missing in enum values | Portal **EnumExtension** on 85501 | Portal-only EnumExt |
| `DispatchByTaskType` handles Assign Sales | **No** — `local`; `else Error(Unsupported…)` | Portal **must not** send Assign Sales through 85532.Process until ImmDeploy updated | Portal-only orchestrator **or** Requires-dependency-mod |
| Recommended | Portal codeunit: if Task Type = Assign Sales → call GE Assignment Mgt / update assignment; else `85532.Process` | Portal-only + Portal-ref-dependency |
| GE Assign. Team Sales | Exists; enum `Extensible = false` | Cannot EnumExtend; **Sales already present** | Portal-ref-dependency |
| GE Assignment tables 95678+ | Public (default) | Portal API pages SourceTable = Gate Entry Assignment | Portal-only API + Portal-ref-dependency tables |
| GE Assignment Mgt public procs | ValidateAssignment, ReturnToStore, Synchronize, lookups… | Call from Portal API actions | Portal-ref-dependency |
| Gate Entry Header fields | RGP/HOTFIX TableExts | Expose via Portal GE/Purchase APIs as needed | Portal-ref-dependency |
| Synchronize to Vector HTTP | Still blocked in 95688 | Out of scope unless contract ready | Needs verification |

**Prefer:** Gate Entry Assignment API in Portal for Assign Sales **plus** optional MES Task EnumExt routed by Portal orchestrator — **avoid duplicating** ValidateAssignment logic.

---

### Requirement 9 — Qty. Invoiced

| Option | Classification | Recommendation |
|--------|----------------|----------------|
| Vector calls ImmDeploy `GET …/postedPurchaseReceiptLines` field `quantityInvoiced` | **Portal-ref-dependency** | **Preferred reuse** — field already on page 85220 |
| Portal PermissionSet grants `page "API Posted Purch Rcpt Lines" = X` + tabledata Purch. Rcpt. Line R | Portal-only permissions packaging | Aligns with “Portal owns Vector access” |
| New Portal RO API duplicating 85220 | Portal-only | Only if Vector URL must be under Portal publisher/group |

**No new field required** — standard `Quantity Invoiced` on `Purch. Rcpt. Line`.

---

## 5. Architectural Answers (checklist)

| # | Question | Answer |
|---|----------|--------|
| 1 | Reference ImmDeploy objects? | **Yes** (Public). Internal install CUs excluded. |
| 2 | Standard BC callable? | Purch.-Post, Undo Purch. Rcpt Line, Undo Sales Shipment Line, Item Jnl.-Post Batch, Release Purchase Document — **Yes**. |
| 3 | Reuse dependency objects? | MES Process, GE Assignment Mgt, 85220 Qty Invoiced, Reserv/Lot/ILE APIs, HOTFIX undo coexistence — **Yes**. |
| 4 | Create in Portal? | Vector API pages, TableExts for vectorDocNo/finance refs/short receipt fields, orchestration codeunits, EnumExt Assign Sales, PermissionSets, Idempotency writes. |
| 5 | Legal TableExtensions? | Standard tables: **Yes**. Dependency tables (RGP, GE Assignment): **Yes** if Public/not sealed. ImmDeploy API pages: PageExt **No** (`Extensible=false`). |
| 6 | Events from Portal? | **Yes** — undo, Purch.-Post, Whse.-Post Receipt, Item Jnl.-Post Line. |
| 7 | Dependency logic locked? | Cannot change ImmDeploy `DispatchByTaskType` locals; cannot silent-call RGP PostRGP without GUI; cannot PageExt ImmDeploy APIs. |
| 8 | Genuine dependency mods? | **RGP silent post (+ recommended RGP undo)**; optional ImmDeploy Process case for Assign Sales; optional ImmDeploy idempotency insert (Portal can own instead). |
| 9 | Circular deps? | Avoid Portal←ImmDeploy. Keep Portal as leaf consumer. |
| 10 | ID availability? | **Expand required.** Overlap at 90000 with ImmDeploy range; ReadOnly fork risk. |
| 11 | Permissions? | New Vector Write/Read sets; include tabledata for PH/PL/Rcpt/IJL/Reserv/RGP/GE Assignment; page X for Portal Vector APIs; optionally include ImmDeploy 85220 X. |
| 12–13 | API identity | Propose `APIPublisher = 'DynoCoreITServices'`, `APIGroup = 'vector'`, `APIVersion = 'v1.0'` — distinct from ImmDeploy `microsoft/mes` to avoid entity collisions. |
| 14 | Actions | Bound actions for Post/Undo on Vector entities; unbound codeunit API acceptable for multi-document batches. |
| 15 | Idempotency | Portal writes MES Idempotency **or** Portal Vector Idempotency keyed by `vectorDocNo` + operation. |
| 16 | Errors | Return clear BC Error text; use HTTP 400-style via API error; never partial post without transaction. |
| 17 | Tracking/posting risks | Whse vs direct receive; finance ref field leakage; Reservation Entry misuse; RGP undo inventory. |
| 18 | Deploy sequence | Expand IDs → publish Portal with TableExts → subscribers → APIs → permissions → (RGP silent post package) → enable Vector. |

---

## 6. Existing vs Missing (Portal implementation lens)

| Req | Reuse now | Build in Portal | Min dependency change |
|-----|-----------|-----------------|------------------------|
| 1 | Idempotency table; posting events | TableExts, DocNo Mgt, Vector APIs | None |
| 2 | Purch.-Post; 852xx patterns; HOTFIX whse hooks awareness | GRN API + finance TableExts + subscribers | None (unless whse-specific fields need HOTFIX coord) |
| 3 | Item Jnl.-Post Batch; 85236/37 patterns | Stock Move API + Tracking Mgt | None |
| 4 | Standard Return Order | Create/Read APIs + fields | None |
| 5 | Purch.-Post Ship | Post action + validations | None |
| 6 | HOTFIX OnBeforeCode coexistence | Portal Vector guard subscribers + API undo flag | None |
| 7 | Report 70000 internals after silent wrapper | RGP API pages/actions | **RGP silent post (+ undo)** |
| 8 | 85532.Process; GE Mgt; Sales team | GE Assignment API; EnumExt + orchestrator | Optional ImmDeploy Process case |
| 9 | **85220 quantityInvoiced** | Permission packaging | None |

---

## 7. Permission Investigation (Portal-owned sets)

Proposed Portal PermissionSets (IDs in expanded range):

**Vector API Read:**  
`Purch. Rcpt. Header/Line` R; Purchase Header/Line R; Return Shipment R; ILE R; MES Task R; Gate Entry Assignment R; page X on Portal read APIs; page X on ImmDeploy 85220 (optional).

**Vector API Write / Post:**  
Purchase Header/Line RIMD; Item Journal Line/Batch RIMD; Reservation Entry RIMD; RGP Header/Line RIMD; Posted RGP R; Gate Entry Assignment RIMD; codeunit X for Portal orchestration; execute rights for Purch.-Post / Item Jnl.-Post Batch / Undo CUs as required by BC.

Also assign ImmDeploy `85004` / HOTFIX `95527` only if Vector service account still uses ImmDeploy PO APIs during transition.

Existing Portal `90005` remains for legacy RO pages — extend or leave separate.

---

## 8. Risks and Constraints

| Risk | Severity | Mitigation |
|------|----------|------------|
| ID range too small | Critical | Expand `90100–90499` before coding |
| ImmDeploy Extensible=false | High | New Portal Vector APIs; don’t PageExt 852xx |
| MES Idempotency never written | High | Portal owns insert |
| Whse receive vs Purch.-Post | High | Dual-path field copy subscribers |
| Finance fields affecting GST/costing | High | Isolated Decimal fields; never Validate into cost/GST engines |
| Tracking via raw Reservation API | High | Portal Tracking Mgt only |
| RGP GUI / missing undo | High | Minimal RGP Module procedures |
| Assign Sales via 85532.Process | Medium | Portal orchestrator bypass |
| ReadOnly + Portal both installed | High | Confirm single installed app id |
| Dual undo subscribers | Low | Compatible Error semantics |
| Application version skew (HOTFIX app.json 24 vs Portal 26) | Medium | Environment verification |

---

## 9. Phased Implementation Roadmap (within Portal)

### Phase 0 — Packaging prerequisites
- **Objective:** Make Portal capable of hosting Vector objects.  
- **Objects:** `app.json` idRanges expansion only (no AL business logic).  
- **Deps:** Confirm ImmDeploy 1.0.0.37 symbols; resolve ReadOnly install conflict; request ImmDeploy `to: 89999` if possible.  
- **Validation:** Compile empty range; publish sandbox.  
- **Risk:** Corporate ID allocation.  
- **Prereq:** Stakeholder approval of ID band.

### Phase 1 — Vertical slice: `vectorDocNo` + undo guard + Qty Invoiced access
- **Objective:** End-to-end Vector ownership marker + block BC undo + read invoiced qty.  
- **Create:** TableExts PH/PurchRcpt(+Sales Shpt); CU DocNo Mgt; CU Reversal Guard; PermissionSets; optional thin APIs.  
- **Ref:** ImmDeploy 85220; standard undo CUs; Purch.-Post copy events.  
- **Scope:** Req 1 (core), Req 6 (purch+sales), Req 9 (reuse 85220).  
- **Test:** Duplicate vectorDocNo rejected; retry returns same doc; BC undo blocked; Vector flag allows API undo; filter API by vectorDocNo.  
- **Risk:** Whse path incomplete until Phase 2.  
- **Prereq:** Phase 0.

### Phase 2 — `vectorGrns`
- **Objective:** Create/post/undo receipt with finance reference fields.  
- **Create:** Finance TableExts; GRN Mgt CU; vectorGrns API + actions; Whse+Purch post subscribers.  
- **Ref:** Purch.-Post; Undo Purch. Rcpt Line; ImmDeploy PO patterns.  
- **Test:** GRN Value formula; costing/GST unchanged; undo only via Vector API.  
- **Prereq:** Phase 1.

### Phase 3 — `vectorStockMoves`
- **Objective:** Single API for reclass/adj with tracking + reason codes.  
- **Create:** Stock Move API; Stock Move Mgt; Tracking Mgt.  
- **Ref:** Item Jnl.-Post Batch; Lot/Reserv patterns; QC locations as config.  
- **Test:** Each move type; tracking; reject Transfer Order.  
- **Prereq:** Phase 1.

### Phase 4 — Short receipts + return shipments
- **Objective:** Req 4 + 5.  
- **Create:** Return Order APIs; Return Mgt; post Ship action.  
- **Ref:** Purch.-Post; Release Document.  
- **Test:** Draft→Finance release→Vector detects Released→post→shipment no returned.  
- **Prereq:** Phase 1–2 (GRN linkage).

### Phase 5 — MES / Gate Entry Assign Sales
- **Objective:** Req 8 without duplicating GE validation.  
- **Create:** GE Assignment API pages/actions; EnumExt Assign Sales; MES orchestrator CU.  
- **Ref:** CU 95687; CU 85532 for non-Sales types; MES Task tables.  
- **Test:** Assign Sales path; Process for SCM/PPC unchanged.  
- **Prereq:** Phase 0; GE Assignment data model understood by Vector.

### Phase 6 — RGP API
- **Objective:** Req 7.  
- **Dependency mod first:** RGP `PostRGPSilent` (+ ideally `UndoPostedRGPReceipt`).  
- **Portal:** RGP API pages/actions calling silent/undo procedures; vectorDocNo on RGP.  
- **Test:** No GUI; inventory matches; undo restores consistent state.  
- **Risk:** Highest — isolate release.  
- **Prereq:** RGP Module package published.

---

## 10. Exact Starting Point for Development

1. **Expand Portal `idRanges`** (Phase 0) — non-negotiable.  
2. Implement **Phase 1 vertical slice** in Portal:  
   - `tableextension` `vectorDocNo` on `Purchase Header` + `Purch. Rcpt. Header`  
   - `codeunit` uniqueness/idempotency  
   - `codeunit` subscribers on `Undo Purchase Receipt Line` / `Undo Sales Shipment Line`  
   - PermissionSet granting ImmDeploy page 85220 X for Qty. Invoiced  
3. Add first Portal Vector API page exposing `vectorDocNo` on purchase orders.  
4. Parallel track: raise **minimal RGP Module PR** for `PostRGPSilent` (do not block Phases 1–5).

**Do not** start by cloning all ImmDeploy MES APIs into Portal.  
**Do not** PageExtend ImmDeploy API pages (`Extensible = false`).  
**Do not** call `Report 70000.PostRGP` from API as-is.

---

## 11. Traceability to Prior Report

| Prior claim | Status |
|-------------|--------|
| No ImmDeploy dependency | **Corrected** — dependency added |
| Cannot implement in Portal | **Corrected** — can host APIs/orchestration with ID expansion |
| Prefer ImmDeploy as primary host | **Overridden by product decision** — Portal is primary host; ImmDeploy is reuse source |
| RGP needs Module changes | **Affirmed** |
| Qty Invoiced on 85220 | **Affirmed** — reuse via dependency |
| vectorDocNo missing | **Affirmed** — create via Portal TableExts |

---

*Investigation only. No AL objects created or modified. `app.json` idRanges not changed in this pass (recommended only).*
