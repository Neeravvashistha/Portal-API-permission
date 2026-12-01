# Vector Integration — Portal API Permission Extension Investigation

**Document type:** Investigation only (no implementation)  
**Workspace:** `c:\Users\Neera\Documents\AL\Polaris\Portal API permission`  
**Investigation date:** 2026-12-01  
**Scope:** Portal API Permission extension + relevant sibling/dependency source under `c:\Users\Neera\Documents\AL\Polaris\`

> **Update (2026-12-01):** Immediate Deployment is now a Portal dependency, and Vector APIs must be hosted in Portal.  
> Reinvestigation (Portal-scoped plan): [`Vector_Portal_API_Implementation_Within_Portal_Investigation.md`](./Vector_Portal_API_Implementation_Within_Portal_Investigation.md)  
> Conclusions below about “no ImmDeploy dependency” / “cannot host in Portal” / `90000–90010` range are superseded.  
> **Phase 0 packaging validation:** see [Appendix C — Phase 0 Validation](#appendix-c--phase-0-validation) at the end of this document.

---

## 1. Executive Summary

The **Portal API Permission** extension is a thin **read-oriented API + permission** package. It currently contains **4 API pages** and **1 PermissionSet**. It has **no codeunits, tables, tableextensions, pageextensions, posting logic, or Vector-named fields**.

**Verdict (hosting decision superseded — see reinvestigation):** With the *original* dependency/ID constraints, Vector could not be hosted in Portal alone. Related capability already lives primarily in:

| Extension | App ID | Role for Vector |
|-----------|--------|-----------------|
| **HOTFIX** (`PolarisInternal`) | `02be2d15-60fb-48a3-843c-a995f75bbf35` | Vector fields/scaffolding, undo purchase receipt blocking, Gate Entry Assignment / Assign Sales, posted receipt custom fields |
| **Immediate Deployment** (`API Developments`) | `67c5ed64-c19b-4d0c-90bd-98cd47c35c77` | MES API surface (PO write, posted receipts, MES tasks, ILE, reservation/lot), GRN writeback permissions, idempotency |
| **RGP Module** | `6bff1d57-e5b8-4e6e-acf0-e505f98f8caf` | RGP documents + UI posting (GUI-bound); no RGP API / no Posted RGP undo |
| **QualityControl** | `e474755a-f31b-4e05-956f-6a532805560f` | IQC / Hold / NCR domain (not Vector-named) |
| **Portal API Permission** (this repo) | `a4eb96a8-3c6b-4f9c-9dbe-aaf1203c0188` | RO PO + subcontract APIs; depends on HOTFIX; **does not** depend on Immediate Deployment |

**Critical constraints verified:**

1. **Object ID range is only `90000–90010`** (11 IDs). **5 used**, **6 free** — insufficient for Requirements 1–9.
2. **`vectorDocNo` does not exist** anywhere in searched source. Closest: HOTFIX `Vector Reference ID` (Shipment Note) and Gate Entry Assignment `Gate Entry No.` (Vector GE #).
3. **Posted Purchase Receipt APIs already expose `Quantity Invoiced`** in Immediate Deployment (Req 9 largely met there, not in Portal).
4. **No Item Journal / Purchase Return / Return Shipment / RGP API pages** exist for Vector write operations.
5. **ID overlap risk:** Immediate Deployment `idRanges` end at `90000`; Portal starts at `90000`.

---

## 2. Existing Extension Architecture

### 2.1 Portal API Permission — `app.json`

| Property | Verified value |
|----------|----------------|
| **id** | `a4eb96a8-3c6b-4f9c-9dbe-aaf1203c0188` |
| **name** | Portal API Permissions |
| **publisher** | DynoCore IT Services |
| **version** | `1.0.0.2` |
| **application** | `26.0.0.0` |
| **platform** | `1.0.0.0` |
| **runtime** | `15.0` |
| **idRanges** | `90000`–`90010` |
| **features** | `NoImplicitWith` |

**Dependencies (declared):** India TDS/TCS/GST, Tax Engine, India Tax Base, India Gate Entry, India Voucher Interface, India Reports, Requisition (Vatsin), **RGP Module** (Vatsin), **Polaris** (Vatsin), **HOTFIX** (PolarisInternal), QualityControl (Vatsin), PolarisMart (Vastin), Polaris Report (Vatsin).

**Not a dependency:** Immediate Deployment (`67c5ed64-…`) — therefore Portal **cannot reference** Immediate Deployment objects (MES Task tables, posted receipt API pages 85205/85220, etc.) without adding that dependency.

### 2.2 Folder structure (source)

```
Portal API permission\
├── app.json
├── PermissionSet-90005-PortalAPIRead.al
├── docs\                                          (investigation output)
└── .vscode\Src\Readonly\
    ├── Page-90000-PurchaseOrderAPIRO.al
    ├── Page-90001-PurchaseLineAPIRO.al
    ├── Page-90003-SubOrderCompVendAPIRO.al
    └── Page-90004-SubOrderComponentListAPIRO.al
```

Also present: `.alpackages\` (symbols including HOTFIX, Polaris, RGP, India apps), built `.app` artifacts, `.vscode\.alcache\`.

### 2.3 API naming conventions (verified)

| Aspect | Pattern | Notes |
|--------|---------|-------|
| File | `Page-{ID}-{Name}APIRO.al` | `RO` = read-oriented |
| EntityName | camelCase + `RO` | e.g. `purchaseOrderHeaderRO` |
| APIPublisher | **Inconsistent** | PO pages: `microsoft`; Sub Order: `publisherName` (placeholder) |
| APIGroup | **Inconsistent** | PO: `mes`; Sub Order: `groupName` (placeholder) |
| APIVersion | **Inconsistent** | PO: `v1.0`; Sub Order: commented out |
| ODataKeyFields | `SystemId` on 90000/90001 only | Missing on 90003/90004 |

Implied OData (PO pages): `/api/microsoft/mes/v1.0/purchaseOrderHeadersRO`

### 2.4 Object inventory in this extension

| ID | Type | Name | Path | Purpose |
|----|------|------|------|---------|
| 90000 | API Page | API Purchase Order Header RO | `.vscode\Src\Readonly\Page-90000-PurchaseOrderAPIRO.al` | Purchase Header (Order) field exposure |
| 90001 | API Page | API Purchase Order Lines RO | `.vscode\Src\Readonly\Page-90001-PurchaseLineAPIRO.al` | Purchase Line (Order) field exposure |
| 90003 | API Page | Sub Order Comp. Vend API RO | `.vscode\Src\Readonly\Page-90003-SubOrderCompVendAPIRO.al` | Sub Order Comp. List Vend |
| 90004 | API Page | Sub Order Comp. List API RO | `.vscode\Src\Readonly\Page-90004-SubOrderComponentListAPIRO.al` | Sub Order Component List |
| 90005 | PermissionSet | Portal API Read | `PermissionSet-90005-PortalAPIRead.al` | Execute on the 4 pages |

**Unused IDs in range:** `90002`, `90006`, `90007`, `90008`, `90009`, `90010` (**6 remaining**).

**Absent object types in this extension:** Codeunit, Table, TableExtension, PageExtension, Enum, Report, Query.

### 2.5 Related sibling: ReadOnly folder

`c:\Users\Neera\Documents\AL\Polaris\ReadOnly\` is a **different app id** (`8a6104f2-1157-43eb-8dbc-8f1d10501d4f`) with the **same name** “Portal API Permissions” (version `1.0.0.40`), same ID band `90000–90010`, largely duplicate RO pages, and dependency on **Immediate Deployment** (not HOTFIX). Treat as a parallel/forked packaging of the same API idea — **architecture concern** for which package is production-canonical.

### 2.6 Existing integration architecture (cross-extension)

```
Vector (external)
   │
   ├─(planned)─► Immediate Deployment MES APIs (PO write, receipts read, tasks, ILE…)
   ├─(scaffolded)► HOTFIX Gate Entry Assignment / Shipment Note Vector outbound (HTTP blocked)
   └─(not present)► Portal API Permission (RO PO + subcontract only)

Posting / domain:
   Purch.-Post / Undo Purchase Receipt Line  ← HOTFIX subscribers (CU 95003)
   Item Jnl.-Post Line/Batch                   ← RGP Report 70000, HOTFIX kitting/reclass
   MES Processing Mgt. (CU 85532)              ← Immediate Deployment
   RGP Post (Report 70000)                     ← RGP Module (StrMenu/Confirm)
```

---

## 3. Existing API Inventory

### 3.1 Portal API Permission (this repo)

| Object | Publisher/Group/Version | EntitySet | Source | Write/Post? |
|--------|-------------------------|-----------|--------|-------------|
| 90000 | microsoft / mes / v1.0 | purchaseOrderHeadersRO | Purchase Header (Order) | No posting procedures |
| 90001 | microsoft / mes / v1.0 | purchaseOrderLinesRO | Purchase Line (Order) | No posting procedures |
| 90003 | publisherName / groupName / *(missing)* | subOrderCompVendsRO | Sub Order Comp. List Vend | Incomplete API metadata |
| 90004 | publisherName / groupName / *(missing)* | subOrderCompListsRO | Sub Order Component List | Incomplete API metadata |

Relevant exposed fields (not Vector-specific): Gate Entry No., receipt/return shipment number fields, GST/subcontract/quality-related custom fields from dependencies.

### 3.2 Immediate Deployment — high-value MES APIs (not in Portal)

Verified under `API Developments\src\MES-API\` and `src\Task\` (publisher mostly `microsoft` / group `mes` / `v1.0`):

| ID | Name | Entity | Relevance |
|----|------|--------|-----------|
| 85200 | API Purchase Order Header | purchaseOrderHeader | GRN writeback path (modify PO) |
| 85201 | API Purchase Order Lines | purchaseOrderLine | Qty to receive / GRN writeback |
| 85205 | API Posted Purch Receipt | postedPurchaseReceipt | Posted GRN header read |
| 85220 | API Posted Purch Rcpt Lines | postedPurchaseReceiptLine | Includes **quantityInvoiced** |
| 85235 | Item Ledger Entry API | itemLedgerEntry | Stock movement evidence |
| 85236 | Reservation Entry API | reservationEntry | Lot/Serial tracking exposure |
| 85237 | Lot No. Information API | lotNoInformation | Lot master |
| 85510 | MES Task Header API | mesTaskHeader | MES Task |
| 85511 | MES Task Line API | mesTaskLine | MES Task lines |

Also present: sales order, posted sales shipment, transfer order/request, warehouse shipment lines, etc.

**Not found in Immediate Deployment MES-API entity list:**

- Item Journal / Item Reclass API
- Purchase Return Order API
- Return Shipment (posted or unposted) write/post API
- RGP Header/Line/Posted API
- Gate Entry Assignment API
- Any entity named `vector*` / `vectorDocNo` / `vectorGrns` / `vectorStockMoves`

---

## 4. Existing Relevant Objects (cross-extension)

### 4.1 Vector-named / Vector-adjacent (HOTFIX)

| ID | Type | Name | Path | Purpose | Req |
|----|------|------|------|---------|-----|
| 95724 | Table | SN Vector Setup | `HOTIX\src\table\Table-95724-SNVectorSetup.al` | Outbound HTTP setup; contract not defined | 1 (pattern) |
| 95720 | Table | Shipment Note Header | `HOTIX\src\table\Table-95720-ShipmentNoteHeader.al` | **Vector Reference ID**, sync status, sync version / idempotency draft | 1 |
| 95725 | Table | SN Integration Log | `HOTIX\src\table\Table-95725-SNIntegrationLog.al` | Outbound attempt log | 1 |
| 95736 | Codeunit | SN Vector Outbound | `HOTIX\src\codeunit\Codeunit-95736-SNVectorOutbound.al` | Send/retry; blocks HTTP until contract | 1 |
| 95689 | Table | Vector Assignment Setup | `HOTIX\src\table\Table-95689-VectorAssignmentSetup.al` | GE assignment sync config | 8 |
| 95678 | Table | Gate Entry Assignment | `HOTIX\src\table\Table-95678-GateEntryAssignment.al` | Vector inward GE assignment | 8 |
| 95679 | Table | Gate Entry Assignment Line | HOTIX | Lines | 8 |
| 95681 | Table | Gate Entry Assignment Link | HOTIX | Links to PO / Sales Return | 8 |
| 95676 | Enum | GE Assign. Team | HOTIX | SCM / PPC / **Sales** | 8 |
| 95687 | Codeunit | GE Assignment Mgt. | HOTIX | Validate / Return to Store / Synchronize orchestration | 8 |
| 95688 | Codeunit | GE Assignment Integration | HOTIX | Sync stub — logs NotSent | 8 |
| 95006* | Field | Vector ILE No. | `TableExt-95024-ItemLedgerEntry.al` | Custom ILE field | 3 |

\*Field number as reported by exploration of ILE tableextension; confirm field ID in file before implementation.

### 4.2 Undo / posted receipt (HOTFIX)

| ID | Type | Name | Path | Purpose | Req |
|----|------|------|------|---------|-----|
| 95003 | Codeunit | EventSubscriber | `HOTIX\src\codeunit\Codeunit-95003-EventSubscriber.al` | `Undo Purchase Receipt Line` OnBeforeCode permission check; Is Undo flags | 6 |
| 95025 | TableExt | Post Purch Rcpt Lines TableExt | `HOTIX\src\TableExt\TableExt-95025-PostedPurchReceiptline.al` | **Is Undo**, gate links, invoice draft fields | 2,6,9 |
| 95007 | TableExt | User Setup | `HOTIX\src\TableExt\TableExt-95007-UserSetup.al` | Allow Undo Purchase Receipt; Allow Sales Shipment (UI field) | 6 |
| 95150 | PageExt | Posted Purch Rcpt Subform Ext | HOTIX | Blocks Undo action via User Setup | 6 |
| 95527 | PermissionSet | MES GRN Writeback | HOTIX | PO Header/Line RM + Activity tables | 2 |
| 95168 | Codeunit | UpdateILEQtyFromPurchRcpt | HOTIX | Sync Qty. Invoiced between receipt line and ILE | 9 |

### 4.3 MES Task / GRN APIs (Immediate Deployment)

| ID | Type | Name | Path | Req |
|----|------|------|------|-----|
| 85501–85506 | Tables | MES Task / Setup / Log / Idempotency | `API Developments\src\Task\table\` | 1 (idempotency pattern), 8 |
| 85532 | Codeunit | MES Processing Mgt. | Process + DispatchByTaskType | 8 |
| 85533 | Codeunit | MES Event Subscribers | Completes tasks after Item Jnl / Purch.-Post / Sales-Post | 3,5,8 |
| 85004 | PermissionSet | ImmDeploy MES GRN | PO API X + tabledata RM | 2 |
| 85205 / 85220 | API Pages | Posted Purch Receipt(s/Lines) | Qty Invoiced, Unit Cost, GST fields | 2,9 |
| 85501 | Enum | MES Task Type | Assign SCM/PPC only — **no Assign Sales** | 8 |
| 85505 | Enum | MES Notification Type | Includes Short Receipt, GRN Created, IQC Reject | 4 (notification only) |

### 4.4 RGP Module

| ID | Type | Name | Path | Req |
|----|------|------|------|-----|
| 70000–70003 | Tables | RGP Header/Line, Posted RGP Header/Line | `RGP Moudule\SRC\table\` | 7 |
| 70000 | Report | RGP Post | `Report-70000-RGPPost.al` — `PostRGP` uses **StrMenu/Confirm** | 7 |
| 50102 / 50104 | Codeunits | New Gate Entry Post / GateEntryPostYesNo | Gate Entry posting | 8 |
| — | — | Undo Posted RGP Receipt | **Not found** | 7 |
| — | — | RGP API pages | **Not found** | 7 |

### 4.5 QualityControl (IQC / Hold / NCR)

| Area | Evidence | Req |
|------|----------|-----|
| Hold | Quality Header Hold boolean (QC module) | 3 |
| NCR | NCR Header/Line/Posted tables (~75066+) | 3 |
| IQC | HOTFIX Purchase Line IQC Order No.; QC quality orders | 3 |

These support **domain** for stock-move reasons; they are **not** Vector stock-move APIs.

---

## 5. Analysis of All 9 Requirements

Legend for each requirement:

- **Verified existing** — found in source with object evidence  
- **Missing** — searched, not found  
- **Proposed** — investigation recommendation only (not implemented)  
- **Assumption / Needs verification** — cannot be proven from repo alone  

---

### Requirement 1 — `vectorDocNo`

**Intent:** Unique, filterable Vector reference on applicable write APIs; unposted + posted continuity; duplicate prevention; retry safety.

| Status | Finding |
|--------|---------|
| **Missing** | No field named `vectorDocNo` / `Vector Doc No` / `VectorDocNo` in Portal, HOTFIX, Immediate Deployment, Polaris, RGP, QC (searched). |
| **Verified existing (adjacent)** | HOTFIX Shipment Note Header `Vector Reference ID` (Text[100]) + sync status + sync version used as draft idempotency key; CU 95736 blocks duplicate send when already Sent. |
| **Verified existing (adjacent)** | Immediate Deployment `table 85506 "MES Idempotency"` (Correlation ID / Request Hash / Processed). |
| **Missing on purchase documents** | No Vector reference field on Purchase Header/Line or Purch. Rcpt. Header/Line. |
| **Portal** | No storage, no uniqueness index, no posting transfer. |

**Where it should live (proposed):**

1. **HOTFIX tableextensions** add `vectorDocNo` (or reuse naming consistent with Vector contract) on:
   - `Purchase Header` / `Purchase Line` (and Return Order document types as applicable)
   - `Purch. Rcpt. Header` / `Purch. Rcpt. Line`
   - Sales shipment documents if Vector writes those
   - Possibly Item Journal Line / posted ILE for stock moves
2. **Transfer on posting:** subscribe to standard `Purch.-Post` events (HOTFIX already has Purch.-Post subscribers in CU 95003 / activity CUs) to copy unposted → posted.
3. **Duplicate prevention:** unique key / secondary key on `vectorDocNo` where non-blank; reject insert/modify when duplicate exists (including posted).
4. **Retry safety:** follow MES Idempotency / SN Sync Version patterns — return existing document when same `vectorDocNo` retries.
5. **API exposure:** Immediate Deployment write APIs (or expanded Portal after ID range expansion) — **not** feasible in Portal’s 6 free IDs alone.

**Assumption:** Vector’s `vectorDocNo` is distinct from Shipment Note `Vector Reference ID` and Gate Entry Assignment’s Vector GE number. **Needs verification** with Vector contract owners.

---

### Requirement 2 — `vectorGrns` (Create / Post / Undo Purchase Receipt + finance reference fields)

| Status | Finding |
|--------|---------|
| **Verified existing** | MES GRN writeback today = modify Purchase Order via Immediate Deployment pages **85200/85201** + permission sets **85004** / HOTFIX **95527**. Comments state this is GRN write-back via PO APIs. |
| **Verified existing** | Posted receipt read APIs **85205/85220** with `unitCost`, `directUnitCost`, GST group/jurisdiction/assessable fields, gate/quality fields, short qty fields. |
| **Verified existing** | HOTFIX undo receipt permission gate (User Setup + CU 95003 OnBeforeCode). |
| **Missing** | Dedicated create-receipt / post-receipt / undo-receipt **bound actions** or Vector-named API entity `vectorGrns`. |
| **Missing** | Finance reference fields: **GRN Value** (header), line **Freight**, **GST %**, **GST Amount**, **Line Value** as Vector reference-only fields on Posted Purchase Receipt. |
| **Verified partial** | Standard `Unit Cost` / GST India fields exist on posted lines and are API-exposed — **but** these are standard/accounting-related fields, not confirmed as “reference-only” Vector finance fields. |
| **Portal** | No posted receipt API; only unposted PO RO fields. |

**Posting architecture note (verified pattern):** BC creates purchase receipts by setting quantities on Purchase Order lines and running **`Purch.-Post`** (Receive). No custom “create Purch. Rcpt. Header directly” API was found. Undo uses **`Undo Purchase Receipt Line`**.

**Proposed:**

- Keep using standard `Purch.-Post` / `Undo Purchase Receipt Line`.
- Add Vector finance reference fields via HOTFIX tableextensions on `Purch. Rcpt. Header/Line` (and optionally staging on Purchase Line before post).
- Ensure fields are **not** used in G/L or inventory valuation (no validation into Direct Unit Cost / Amount); store as custom Decimal fields.
- Expose create/post/undo through Immediate Deployment API pages + codeunit bound actions / unbound API codeunit — not Portal alone.
- Copy finance reference fields during Purch.-Post insert of receipt lines (event subscribers).

**Needs verification:** Exact Vector create payload (PO-based receive vs warehouse receipt). Warehouse receipt posting subscribers exist in HOTFIX/Immediate Deployment; impact on Vector flow not fully mapped in this investigation.

---

### Requirement 3 — `vectorStockMoves` (Item Journal reclass / adjustments)

| Status | Finding |
|--------|---------|
| **Missing** | No Item Journal API page in Portal or Immediate Deployment. |
| **Verified existing** | Reservation Entry API (85236), Lot No. Information (85237), ILE API (85235). |
| **Verified existing** | HOTFIX / kitting post Item Journal via `Item Jnl.-Post Batch` / `Item Jnl.-Post Line` with tracking cleanup patterns. |
| **Verified existing** | QC Hold / NCR / IQC domain objects exist (not Vector stock-move API). |
| **Verified existing** | MES CU 85533 completes tasks after Item Jnl.-Post Line. |
| **Missing** | Single API covering IQC/Hold/NCR/Reversal/Location reclass + Neg/Pos adjustments with reason codes. |

**Proposed:**

- One API page (or unbound codeunit API) over Item Journal Line with Entry Type / New Location / Reason Code / tracking.
- Post via standard `Item Jnl.-Post Batch` (or Post Line).
- Prefer Reclass journal template for location/bin moves; Item journal for adj.
- Do **not** create Transfer Orders (aligns with requirement).
- Lot/Serial: insert Reservation Entry (API 85236 already exists for read/write exposure — validate insert permissions and Source ID linkage carefully).

**Risk:** Item tracking via raw Reservation Entry API is error-prone; may need a dedicated codeunit that wraps `Create Reserv. Entry` patterns. **Needs verification** against BC tracking APIs used elsewhere in HOTFIX kitting.

---

### Requirement 4 — `vectorShortReceiptRequests` (Draft Purchase Return Orders)

| Status | Finding |
|--------|---------|
| **Missing** | Purchase Return Order API (create/read) in Portal and Immediate Deployment. |
| **Verified adjacent** | MES Notification Type includes **Short Receipt**; posted receipt lines expose short qty fields (`shortQty`, `postedShortQty`, etc. on 85220). |
| **Verified adjacent** | Gate Entry Assignment supports **SalesReturnOrder** source type — not Purchase Return. |
| **Missing** | Fields: Vector GRN No., Posted Purch. Receipt No./Line No., Short Quantity, Short Lots/Serials on Purchase Return Order. |

**Proposed:**

- Create Purchase Header `Document Type = Return Order` via API or codeunit.
- Link lines to posted receipt (standard Appl.-to Item Entry / Return Shipment workflow as applicable).
- Store Vector GRN No. as custom field (or map to `vectorDocNo`).
- Item tracking for short lots/serials via Reservation Entry on return lines.
- Read API exposing Order No., Status, Vector GRN No.

**Needs verification:** Whether short receipt should create **Purchase Return Order** vs credit memo vs inventory adjustment only — requirement states Draft Purchase Return Orders.

---

### Requirement 5 — `vectorReturnShipments` (Post Return Shipments)

| Status | Finding |
|--------|---------|
| **Missing** | Return Shipment post API / bound action. |
| **Verified adjacent** | Purchase Order RO/API expose `returnShipmentNo` series fields (numbering only). |
| **Verified adjacent** | User Setup `Allow Purchase Return Shipment` field exists in HOTFIX — **no subscriber enforcement found**. |
| **Standard BC** | Return shipment posting is via `Purch.-Post` with Ship on Purchase Return Order (standard). |

**Proposed:**

- Validate Released status before post.
- Call standard `Purch.-Post` (Ship) for Return Order.
- Return posted Return Shipment No. to Vector.
- Enforce release + Vector ownership checks in codeunit called from API (not page-only).

---

### Requirement 6 — Block Reversals in BC for documents with `vectorDocNo`

| Status | Finding |
|--------|---------|
| **Verified existing** | Undo Purchase Receipt blocked by User Setup flag in CU **95003** `OnBeforeCode` + PageExt **95150** (not VectorDocNo-based). |
| **Missing** | Any block keyed on Vector document reference. |
| **Missing** | Undo Sales Shipment event subscriber enforcement (`Allow Sales Shipment` is UI-only). |
| **Verified** | `Is Undo` flag set on Purch. Rcpt. Line during undo (HOTFIX). |

**Safest enforcement points (proposed — prefer events over page visibility):**

| Reversal | Standard object | Recommended subscriber |
|----------|-----------------|------------------------|
| Undo Purchase Receipt | Codeunit `Undo Purchase Receipt Line` | Existing `OnBeforeCode` in CU 95003 — extend to also Error if receipt has `vectorDocNo` |
| Undo Sales Shipment | Codeunit `Undo Sales Shipment Line` (standard) | New `OnBeforeCode`-equivalent subscriber in HOTFIX |
| Purchase Return / other | `Purch.-Post` correction / undo paths | Needs verification per document type |

**Do not rely only on** hiding page actions (PageExt 95150 is insufficient alone).

---

### Requirement 7 — RGP (API post without request page; Undo Posted RGP Receipt)

| Status | Finding |
|--------|---------|
| **Verified existing** | Full RGP document model Tables 70000–70003; Report 70000 `PostRGP`. |
| **Verified existing** | Empty request page, but `PostRGP` uses **StrMenu** (`&Ship` / `&Receive`) and **Confirm** for NRGP — **GUI-bound**. |
| **Missing** | Silent/API posting entry point. |
| **Missing** | Undo for Posted RGP Receipt. |
| **Missing** | RGP API pages. |
| **Portal** | Depends on RGP Module but exposes no RGP objects. |

**Proposed:**

- Add non-GUI procedure in RGP Module (e.g. `PostRGPSilent(Direction)`) that sets Ship/Receive flags without StrMenu.
- API wrapper in Immediate Deployment or Portal (after dependency + ID range decisions) calling that procedure.
- Implement Undo Posted RGP Receipt carefully (likely reverse Item Journal / recreate open RGP) — **high risk**; no existing pattern found.

**Dependency concern:** Silent post + undo almost certainly require **RGP Module source changes**, not Portal alone.

---

### Requirement 8 — MES Task (Assign Sales, Gate Entry Header fields, Process)

| Status | Finding |
|--------|---------|
| **Verified existing** | MES Task Header/Line + API 85510/85511; CU 85532 `Process` with DispatchByTaskType. |
| **Verified existing** | Task types: Assign SCM, Assign PPC, Kitting, Shipment, Job Work, Item Request, Notification, Future. |
| **Missing** | MES Task Type **Assign Sales**. |
| **Verified existing** | HOTFIX Gate Entry Assignment team enum includes **Sales**; permission set GE Assignment Sales (95693). |
| **Verified existing** | Gate Entry Header extended (RGP + HOTFIX Document No. auto-populate). |
| **Verified existing** | Purchase APIs expose Gate Entry fields. |
| **Missing** | Gate Entry Assignment inbound API from Vector; live Vector HTTP sync (95688 blocked). |

**Gap summary:** “Assign Sales” exists as **Gate Entry Assignment team**, not as **MES Task Type**. “Process” exists for MES Tasks; GE Assignment uses Validate / Synchronize / Return to Store.

**Needs verification:** Which UI/API Vector considers “Process” for Req 8.

---

### Requirement 9 — Read Access: Qty. Invoiced on Posted Purchase Receipt Lines

| Status | Finding |
|--------|---------|
| **Verified existing** | Immediate Deployment page **85220** exposes `quantityInvoiced` → `Rec."Quantity Invoiced"` and `qtyInvoicedBase`. |
| **Missing in Portal** | No Posted Purchase Receipt Lines API in Portal API Permission. |
| **Verified adjacent** | HOTFIX CU 95168 maintains invoiced qty consistency with ILE. |

**Proposed for Portal (if Vector must call this extension specifically):** add RO API page for Purch. Rcpt. Line including Qty. Invoiced — consumes 1 of 6 free IDs — **or** point Vector at existing `postedPurchaseReceiptLines` in Immediate Deployment (preferred reuse).

---

## 6. Existing vs Missing Functionality

| Req | Existing (reuse) | Missing (to develop) |
|-----|------------------|----------------------|
| 1 vectorDocNo | SN Vector Reference ID pattern; MES Idempotency | Field on purch/sales/journal docs; unique index; posting copy; API expose |
| 2 vectorGrns | PO MES APIs; Posted Receipt APIs; Purch.-Post; Undo CU + User Setup | Vector GRN API ops; finance reference-only fields; Vector-aware undo |
| 3 vectorStockMoves | ILE/Reservation/Lot APIs; Item Jnl post patterns in HOTFIX/RGP | Unified Item Journal Vector API + validation matrix |
| 4 Short Receipt Returns | Short qty fields; Short Receipt notification enum | PRO create API; link fields; tracking; read API |
| 5 Return Shipments | Standard Purch.-Post Ship on return order | API post orchestration; release checks; response refs |
| 6 Block reversals | Undo Purch. Rcpt User Setup enforcement | vectorDocNo-based blocks; Undo Sales Shipment enforcement |
| 7 RGP | Tables + Report PostRGP | Silent post; Undo Posted RGP; RGP APIs |
| 8 MES Task | Process engine; GE Assign Sales team; GE header fields | Assign Sales task type and/or GE Assignment API; Vector sync |
| 9 Qty Invoiced | **Already on API 85220** | Portal exposure only if required; permissions for Vector identity |

---

## 7. Dependency Analysis

### 7.1 What lives where

| Capability | Portal API Permission | HOTFIX | Immediate Deployment | RGP | Polaris core | QC |
|------------|----------------------|--------|----------------------|-----|--------------|-----|
| RO PO APIs | Yes | — | Write PO APIs | — | — | — |
| Posted Receipt APIs | No | Custom fields | Yes | — | — | — |
| Vector scaffolding | No | Yes | Idempotency for MES | — | No | — |
| Undo Purch. Rcpt gate | No | Yes | — | EventHandler for GE attachments | — | — |
| MES Task Process | No | — | Yes | — | — | — |
| GE Assign Sales | No | Yes | — | GE posting | — | — |
| RGP post/undo | Dep only | — | — | Post yes / Undo no | — | — |
| IQC/NCR/Hold | Fields on PO RO | IQC fields | — | — | — | Yes |

### 7.2 Can Portal implement Vector requirements directly?

**No — not as the sole implementation home.**

Reasons (verified):

1. Only **6 free object IDs**.
2. No posting codeunits / tableextensions today.
3. Does **not** depend on Immediate Deployment (cannot reuse 852xx/855xx objects).
4. Does depend on HOTFIX (can extend HOTFIX fields in APIs **if** those fields exist — but field creation still belongs in HOTFIX ID range 95000–96000).
5. RGP silent post/undo requires RGP Module changes.

### 7.3 Circular / packaging concerns

- **Immediate Deployment → depends on HOTFIX.**  
- **Portal → depends on HOTFIX**, not on Immediate Deployment.  
- **ReadOnly fork → depends on Immediate Deployment**, not HOTFIX; **same name**, different app id, same ID band.  
- **ID collision:** Immediate Deployment `85000–90000` vs Portal/ReadOnly `90000–90010`.  
- If Portal later depends on Immediate Deployment while both claim 90000, publish conflicts are likely.

**Assumption:** Production may already use one of Portal vs ReadOnly; **needs verification** which app id is installed in target environments.

---

## 8. Posting Architecture

| Requirement | Standard BC routine | Existing custom | Recommended extension point |
|-------------|---------------------|-----------------|-----------------------------|
| Create/Post GRN | `Purch.-Post` (Receive) after Qty to Receive | HOTFIX Purch.-Post subscribers; ImmDeploy PO APIs | Keep Purch.-Post; add field copy subscribers; optional API codeunit wrapper |
| Undo GRN | `Undo Purchase Receipt Line` | CU 95003 OnBeforeCode + Is Undo | Extend OnBeforeCode for vectorDocNo |
| Stock moves | `Item Jnl.-Post Line` / `Item Jnl.-Post Batch` | HOTFIX kitting/reclass; RGP InsertJnlLine | New API → standard journal post |
| Return shipment | `Purch.-Post` (Ship) on Return Order | User Setup flag unused in code | API codeunit + release test + Purch.-Post |
| RGP | Report 70000 PostRGP → Item Journal | StrMenu/Confirm | New silent procedure in RGP Module |
| Block sales undo | `Undo Sales Shipment Line` | **None found** | New HOTFIX subscriber |
| MES Process | CU 85532 | Exists | Extend enum + dispatch for Assign Sales if required |

**Principle:** Prefer standard posting + event subscribers. No evidence that replacing `Purch.-Post` or `Item Jnl.-Post Batch` is necessary.

**Potential conflicts:**

- HOTFIX Activity / MES subscribers fire on Purchase Header/Line modify — GRN writeback already needs Activity permissions (documented in PermissionSet 85004).
- Multiple undo subscribers (HOTFIX 95003 + RGP EventHandler 50103) — Vector block must coexist.
- GuiAllowed dialogs in RGP/Gate Entry posting break API callers.

---

## 9. Permission Analysis

### 9.1 Portal PermissionSet 90005 (current)

```
page "API Purchase Order Header RO" = X
page "API Purchase Order Lines RO" = X
page "Sub Order Comp. Vend API RO" = X
page "Sub Order Comp. List API RO" = X
```

**Insufficient** for Vector write/post. No tabledata RIMD, no posting codeunits, no receipt/journal/return/RGP permissions.

### 9.2 Existing related sets (reuse candidates)

| Set | App | Covers |
|-----|-----|--------|
| 85004 ImmDeploy MES GRN | Immediate Deployment | Purchase Header/Line RM + Activity + PO API pages |
| 95527 MES GRN Writeback | HOTFIX | Same tabledata without ImmDeploy API pages |
| 95693 GE Assignment Sales | HOTFIX | Assign Sales team |
| 50001 RGP Read | RGP | RGP read |

### 9.3 Likely new permission needs (investigation only)

| Area | Likely tabledata / execute |
|------|----------------------------|
| Purchase Header/Line | RIMD + post codeunit X |
| Purch. Rcpt. Header/Line | R (read) / limited M for reference fields if updated post-posting |
| Purchase Return Order | RIMD |
| Return Shipment Header/Line | R |
| Item Journal Line/Template/Batch | RIMD / R |
| Reservation Entry / Tracking | RIMD |
| RGP Header/Line/Posted | RIMD + Report/Codeunit X |
| Gate Entry Assignment | RIMD |
| MES Task | already in ImmDeploy patterns |
| Undo codeunits | indirect via posting permissions + User Setup |

**Do not assume** page X alone grants tabledata rights for API inserts in all BC versions — service account needs explicit tabledata.

---

## 10. Risks and Technical Constraints

| Risk | Severity | Notes |
|------|----------|-------|
| Duplicate Vector documents on API retry | High | Need unique `vectorDocNo` + idempotent return of existing doc |
| Portal ID range exhaustion | High | Only 6 free IDs; cannot host full Vector surface |
| Extension packaging fork (Portal vs ReadOnly) | High | Same name, different deps/app ids |
| ID overlap ImmDeploy ↔ Portal at 90000 | High | Fix ranges before adding objects |
| Finance reference fields accidentally driving costing | High | Must isolate from Direct Unit Cost / GST posting engines |
| Item tracking via API | High | Easy to create orphan Reservation Entries |
| RGP GUI dialogs | High | StrMenu/Confirm will fail or hang automation |
| Undo Posted RGP (new) | High | No existing design; inventory/G/L consistency risk |
| Reversal block incomplete | High | Sales shipment undo not enforced today |
| Concurrent post + undo | Medium | Use standard BC locking; document Vector retry rules |
| Dependency version skew | Medium | Portal pins older dependency versions vs local HOTFIX 1.0.0.337 |
| Runtime/application mix | Medium | HOTFIX `application` 24.x vs Portal/ImmDeploy 26.x in app.json — **needs environment verification** |
| Circular dependency if Portal ↔ ImmDeploy both need each other | Medium | Prefer single API host (ImmDeploy) + HOTFIX domain |

---

## 11. Recommended Architecture for Implementation

### 11.1 Layering

| Layer | Extension | Responsibility |
|-------|-----------|----------------|
| Domain fields + posting guards | **HOTFIX** | `vectorDocNo`, GRN finance reference fields, undo blockers, posting field transfer |
| External API / orchestration | **Immediate Deployment** | `vectorGrns`, `vectorStockMoves`, returns, RGP API wrappers, permissions, idempotency |
| RGP engine changes | **RGP Module** | Silent post + Posted RGP undo |
| MES Task type extension | **Immediate Deployment** | Assign Sales task type if required |
| GE Assignment API | **HOTFIX or ImmDeploy** | Inbound Vector GE assignment (tables already in HOTFIX) |
| Portal API Permission | **Optional thin façade** | RO mirrors / permission packaging only — **expand idRanges first** if kept |

### 11.2 Why not Portal-only

Portal is permission/RO oriented, ID-starved, and lacks the MES write API stack already built in Immediate Deployment. Implementing Vector solely here would duplicate 852xx/855xx work and fight packaging forks.

### 11.3 API style guidance

- Follow Immediate Deployment conventions: `APIPublisher = microsoft`, `APIGroup = mes`, `APIVersion = v1.0`, `ODataKeyFields = SystemId`.
- Prefer bound/unbound codeunit actions for **Post** / **Undo** rather than expecting OData to call UI reports.
- Reuse `MES Idempotency` patterns for write retries.

---

## 12. Suggested Phased Implementation Order

1. **Packaging decision** — Canonical API host (Immediate Deployment vs expand Portal); resolve ReadOnly fork; fix ID range overlap; confirm installed app ids.  
2. **Req 1 `vectorDocNo`** — HOTFIX fields + keys + Purch.-Post copy + uniqueness/idempotency.  
3. **Req 6 reversal blocks** — Extend undo subscribers to key off `vectorDocNo` (purchase + sales).  
4. **Req 9** — Confirm Vector uses existing 85220; only add Portal RO if contract requires this app.  
5. **Req 2 vectorGrns** — Finance reference fields + post/undo API orchestration on top of Purch.-Post.  
6. **Req 3 vectorStockMoves** — Journal API + tracking wrapper + reason codes.  
7. **Req 4 / 5** — Purchase Return draft API + Return Shipment post API.  
8. **Req 8** — Align Assign Sales (task type vs GE Assignment API) + Process contract.  
9. **Req 7 RGP** — Silent post in RGP Module, then API; design undo last (highest risk).

---

## 13. Exact Starting Point for Development

**Do not start by adding objects to Portal API Permission under `90000–90010`.**

**Recommended first development increment:**

1. **Confirm packaging** with stakeholders: install matrix for `a4eb96a8-…` (Portal) vs `8a6104f2-…` (ReadOnly) vs `67c5ed64-…` (Immediate Deployment).  
2. In **HOTFIX**, design `vectorDocNo` tableextensions for `Purchase Header` and `Purch. Rcpt. Header` (minimal vertical slice) + unique key when non-blank.  
3. In **HOTFIX** CU 95003, extend `UndoPurchaseReceiptLine_OnBeforeCode` to block undo when posted receipt carries `vectorDocNo` (even if User Setup allows).  
4. In **Immediate Deployment**, expose `vectorDocNo` on existing PO / Posted Receipt APIs (85200/85205) before building new Vector entity sets.  
5. Add automated API retry test plan using MES Idempotency / unique `vectorDocNo`.

Only after the above should new entity sets (`vectorGrns`, etc.) be created — preferably in Immediate Deployment ID space (`85000–89999`), **not** Portal’s 6 remaining IDs.

---

## Appendix A — Portal source object checklist

| Verified | Item |
|----------|------|
| Yes | 4 API pages + 1 PermissionSet only |
| Yes | Depends on HOTFIX |
| Yes | Does not depend on Immediate Deployment |
| Yes | No Vector/GRN/stock/RGP API logic in `.al` source |
| Yes | `APIGroup = mes` on PO RO pages |
| Yes | Gate Entry fields exposed on PO RO pages |

## Appendix B — Evidence confidence

| Claim | Confidence |
|-------|------------|
| Portal object inventory | High (all `.al` files read) |
| No `vectorDocNo` in searched trees | High (grep across Polaris folder sources) |
| Qty. Invoiced on 85220 | High (file read) |
| RGP StrMenu/Confirm | High (report read via investigation) |
| Undo Sales Shipment not enforced | High (no subscribers found) |
| Which app is production-installed | **Needs verification** |
| Vector HTTP contract field names | **Needs verification** |
| Warehouse receipt vs Purch.-Post for Vector GRN | **Needs verification** |

---

## Appendix C — Phase 0 Validation

**Validation date:** 2026-12-01  
**Scope:** Packaging prerequisites only. No Vector AL objects created. No publish/deploy/commit.

### C.1 Current `app.json` (verified)

| Property | Verified value | Status |
|----------|----------------|--------|
| App ID | `a4eb96a8-3c6b-4f9c-9dbe-aaf1203c0188` | OK |
| Name | Portal API Permissions | OK |
| Publisher | DynoCore IT Services | OK |
| Version | `1.0.0.2` | OK |
| Application | `26.0.0.0` | OK |
| Platform | `1.0.0.0` | OK |
| Runtime | `15.0` | OK |
| **idRanges** | **`90000`–`90499`** | **Expanded as planned** |
| Immediate Deployment dependency | `67c5ed64-c19b-4d0c-90bd-98cd47c35c77` v**`1.0.0.37`** | **Present** |
| Other deps | India TDS/TCS/GST, Tax Engine, Tax Base, Gate Entry, Voucher Interface, Reports, Requisition, RGP, Polaris, HOTFIX, QualityControl, PolarisMart, Polaris Report | Unchanged set + ImmDeploy |
| Unintended changes | None observed beyond documented Phase 0 packaging (range + ImmDeploy dependency) | OK |

**Package cache note:** `.alpackages` contains Immediate Deployment `1.0.0.37` and HOTFIX `1.0.0.337` (app.json pins HOTFIX `1.0.0.335` — higher package satisfies minimum version).

**`app.json` was not modified during this validation.**

### C.2 Object allocation / conflict investigation

#### Portal allocated objects (actual)

| ID | Type | Name |
|----|------|------|
| 90000 | Page | API Purchase Order Header RO |
| 90001 | Page | API Purchase Order Lines RO |
| 90003 | Page | Sub Order Comp. Vend API RO |
| 90004 | Page | Sub Order Comp. List API RO |
| 90005 | PermissionSet | Portal API Read |

**Free within `90000–90499`:** 90002, 90006–90499 → **493 free IDs** (sufficient for proposed Vector allocation in `90100–90499`).

#### Immediate Deployment

| Aspect | Finding |
|--------|---------|
| Declared range | `85000`–`90000` |
| Highest allocated object in ImmDeploy source | **85533** (`MES Event Subscribers`) |
| Objects allocated in `90000–90499` | **None** |
| Object at ID `90000` | **None** |

**Declared-range overlap:** ImmDeploy `to: 90000` overlaps Portal `from: 90000` at a single ID.  
**Actual object collision:** **None today.** Soft future risk if ImmDeploy later allocates 90000; recommend ImmDeploy shrink `to: 89999` when convenient (not a Phase 0 blocker).

#### HOTFIX

| Aspect | Finding |
|--------|---------|
| Declared range | `95000`–`96000` |
| Objects in `90000–90499` | **None** |

Proposed Portal Vector band `90100–90499` does not collide with HOTFIX allocated objects.

#### ReadOnly sibling extension (tenant risk — not compile-time)

| Aspect | Finding |
|--------|---------|
| Path | `c:\Users\Neera\Documents\AL\Polaris\ReadOnly\` |
| App ID | `8a6104f2-1157-43eb-8dbc-8f1d10501d4f` (**different** from Portal) |
| Name | Also “Portal API Permissions” |
| Range | `90000`–`90010` |
| Allocated | Pages 90000/90001/90003/90004; PermissionSets **90000** and 90005 |

**Risk type:** Tenant **installation** conflict if both apps are installed (duplicate object IDs / same logical pages).  
**Not** a compile-time failure for this workspace.  
**Remaining blocker for ops:** Confirm only one of Portal (`a4eb96a8-…`) vs ReadOnly (`8a6104f2-…`) is installed in target environments before publishing Vector objects.

#### Proposed Vector allocation safety (`90100–90499`)

| Check | Result |
|-------|--------|
| Within Portal expanded range | Yes |
| Collides with current Portal objects | No |
| Collides with ImmDeploy allocated objects | No |
| Collides with HOTFIX allocated objects | No |
| Safe to use for Phase 1+ | **Yes**, subject to ReadOnly install policy |

### C.3 Dependency symbol verification

| Planned reuse object | Source evidence | Package present | Referenceability |
|----------------------|-----------------|-----------------|------------------|
| Page 85220 `API Posted Purch Rcpt Lines` | ImmDeploy `Page-85220-…` | ImmDeploy `1.0.0.37.app` in `.alpackages` | **Usable** (Public; project resolves ImmDeploy) |
| Page 85510 `API MES Task Header` | ImmDeploy source | Same | **Usable** |
| Page 85511 `API MES Task Line` | ImmDeploy source | Same | **Usable** |
| Codeunit 85532 `MES Processing Mgt.` | ImmDeploy source; public `Process` | Same | **Usable** |
| Table 85506 `MES Idempotency` | ImmDeploy source | Same | **Usable** (write path still unimplemented in ImmDeploy — Phase 1 concern, not Phase 0) |
| Page 85235/85236/85237 ILE / Reservation / Lot APIs | ImmDeploy source | Same | **Usable** |
| Table 95678 `Gate Entry Assignment` | HOTFIX source | HOTFIX `.app` in `.alpackages` | **Usable** via HOTFIX dependency |
| Codeunit 95687 / 95688 GE Assignment | HOTFIX source | Same | **Usable** |

**Note:** Binary `.app` files could not be opened as standard ZIP for SymbolReference.json extraction (invalid EOCD). Accessibility is confirmed via (1) matching dependency declaration, (2) package file present at required version, (3) ImmDeploy/HOTFIX source object definitions, (4) successful Portal compile against `.alpackages`.

No AL reference stubs were added (out of Phase 0 scope).

### C.4 Compilation result

| Item | Result |
|------|--------|
| Compiler | `alc.exe` 18.1.43 (Cursor AL extension) |
| Project files compiled | **5** (existing Portal AL only) |
| Exit code | **0** |
| Issues | **None** (`issues: []`) |
| Output | `.app` produced successfully (~32,905 bytes), then removed (validation artifact only) |
| Vector objects | None (correct for Phase 0) |

### C.5 Remaining blockers (non-fatal for Phase 0)

| Item | Severity | Notes |
|------|----------|-------|
| ReadOnly vs Portal dual install | Ops / Medium | Different app IDs, overlapping object IDs 90000–90005 |
| ImmDeploy declared range includes 90000 | Soft / Low | No allocated object; optional ImmDeploy `to: 89999` |
| RGP silent post still missing | Phase 6 | Not required to start Phase 1 |
| MES Idempotency insert missing in ImmDeploy | Phase 1 design | Portal must write idempotency rows or own table |

### C.6 Phase 0 readiness verdict

**PHASE 0 VALIDATED — READY TO BEGIN PHASE 1.**

Packaging prerequisites are satisfied:

- ID range expanded to `90000–90499`
- Immediate Deployment `1.0.0.37` dependency present and resolvable
- No actual object collisions in `90100–90499` with ImmDeploy/HOTFIX
- Current Portal extension compiles cleanly against dependency symbols

Phase 1 was **not** started.

---

*End of investigation report. Phase 0 validation appended 2026-12-01. No Vector AL objects were created, published, or deployed.*
