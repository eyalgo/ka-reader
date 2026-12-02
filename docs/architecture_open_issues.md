# Architecture open issues — KA-Reader

> Companion to `adr/` and `nfdr.md`. The Principal Architect authored both records
> non-interactively; this file holds what the run could not settle from its inputs — the FDR, the
> PRD, the project's finish line and the documents the project card's `Source material:` line names,
> and the SRS and the SDD where the product has them. A decision none of those inputs states is a
> choice to confirm here, since the product has an SDD.
> **Answer inline** — fill each **Answer** / **Confirm-or-override** slot — **commit this file**, then
> re-run `product-architecture`. It folds your answers into the records and drops the resolved items.
> When nothing is left open, `product-architecture` **deletes this file**: no file = the records are
> done.
>
> Your answers are never thrown away. Each time the Principal Architect folds them in, it first copies
> this file whole to `docs/trail/architecture/` — so what you decided, and why, stays readable and
> citable for good.
>
> **§ 3 is raised, not asked.** These records bind every later change, so the seats that live under
> them find gaps the authoring run could not. § 3 is where such a seat says so, against both records
> — an ADR's binding and an NFDR obligation reach the same file.

---

## 1. Open issues — questions with no answer yet

None.

## 2. Choices to confirm — the Principal Architect drafted a best-effort answer; confirm or override

None.

## 3. Raised from downstream — an item from a seat that did not write these records

### 3.1 The gate runs no format or lint step for the Swift package, and the Swift format check fails on `main`
- **Raised by:** PM — 2026-12-02
- **Which record:** NFDR § 8, QC-64 (the steps `checks/gate.sh` runs), with § 9 and § 10 where a
  new step would be named and verified.
- **Tracked by:** `ka-reader · nemawashi · 2026-10-30_a-stranger-can-install-the-first-release`
- **What it blocks:** nothing runs on it, which is the finding. The Swift language guidance every
  change is built under runs `test ! -e Packages && swift format lint --strict --parallel --recursive .`
  from `ka-reader-mac` as its format gate, and the package commits a `.swift-format` for it
  (`ka-reader-mac/.swift-format`). At `ka-reader@1ebbb0b` that command fails with 17 errors in four
  files — `Sources/Surfaces/GitRowList.swift` (2), `Tests/ShellTests/GitViewMemoryBoundTests.swift`
  (6), `Tests/SurfacesTests/GitRowListTests.swift` (7), `Tests/SurfacesTests/RootItemsViewNamesTests.swift`
  (2), all `LineLength`, `Indentation` or `OrderedImports` — measured on a fresh clone at that
  commit. No step of `checks/gate.sh` runs it, `.github/workflows/` never names it, and nothing in
  `docs/nfdr.md` states whether the gate holds formatting (`grep -n "swift format"` over all three →
  nothing). So a change that is built to the language guidance cannot pass its own format check
  without editing files outside its scope, and the gate never reports the drift.
- **Where it shows:** QC-64's step list (`docs/nfdr.md:L2541-L2546`) and § 10's map hold no format
  or lint row for either toolchain. A lean, for the record to confirm or override: QC-64 gains a
  Swift format step over `ka-reader-mac`, with the 17 existing hits fixed in the same change that
  adds it; or the NFDR states that formatting is not a gate here, so the language guidance's check
  is a departure the records name. Doubt, stated: nothing in these records requires the check today,
  so this may read as a convention the product never adopted; it is raised because every Swift change
  now records the same failing check as a divergence.
- **If a document has to be written:** none — an obligation inside `nfdr.md`.
- **Answer:** Confirmed with addition: the lean's first form, with a different reason. The Swift guidance's format gate already binds `ka-reader-mac`. § 9 follows every Swift-packet rule it does not name "as written", and RN-7 leaves the language guidance's every-change gates to the guidance itself. What is missing is the run that checks it. § 8 shows the card's command, `checks/gate.sh`, is the only command the pipeline runs at a change, so a rule outside it is checked by nothing. The drift arrived that way: all four failing files last changed 2026-11-14..17. So QC-64 names one new fatal step that runs `test ! -e Packages && swift format lint --strict --parallel --recursive .` with `ka-reader-mac` as its working directory. It runs before the Swift build, with a comment above it saying why, and it lints only, never `--in-place`. § 9's Swift bullet and § 10's QC-64 row name the step, and RN-7 gets a dated note saying where the rule is now checked. The rule stays the guidance's. The step lands with the tree passing it, so the 17 hits are fixed in the same change. The second form is ruled out: it would be a departure from the guidance with no ground but the drift. Rust takes nothing this round: `cargo fmt --all --check` passes on the same commit, and clippy was not measured. Its reasoning is in `docs/trail/architecture/self_answer-101.md` (stand-in answer, not the owner's)

**How it closes.** `product-architecture` folds it on its next run like any other item here.
