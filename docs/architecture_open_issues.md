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

### 3.1 QC-64, § 9's Swift bullet and § 10's QC-64 row still say the format step is not yet in the script
- **Raised by:** PM — 2026-12-02
- **Which record:** NFDR § 8 QC-64 (its `verified by:` tail), § 9's Swift bullet (its `verified by:`
  tail) and § 10's QC-64 row (its gate column and its command column).
- **Tracked by:** `ka-reader · nemawashi · 2026-10-30_a-stranger-can-install-the-first-release`
- **What it blocks:** nothing runs wrong. Three sentences state an interim gate for a step that is
  now in the script, so a reader of the record is told `development-design` holds what a gate step
  holds, and the case that pins the step's place is named nowhere in the record.
- **Where it shows:** at `ka-reader@c76574b`, `checks/gate.sh:L112` is
  `run_step 'Swift format check' 'cd ka-reader-mac && test ! -e Packages && swift format lint --strict --parallel --recursive .'`
  (`grep -nF 'swift format lint --strict --parallel --recursive .' checks/gate.sh` prints that one
  line), at version 1.28.0 (`:L2`), with its eleven-line comment at `:L101-L111`, after *Planted
  secret suite* and directly before *Build KA-Reader.app*; `grep -c "^run_step '" checks/gate.sh`
  prints 65. `checks/tests/test_vm_refusal.sh` (1.5.0) holds
  `test_the_gate_runs_the_swift_format_check_as_a_fatal_step_before_the_app_build`, which fails when
  the step is removed, run `--in-place`, run from the product root, moved after *Build
  KA-Reader.app*, moved before *Toolchain*, or given `|| true`; `checks/tests/test_readme.sh`
  (1.2.8) pins the step's line in its gate list. `swift format lint --strict --parallel --recursive .`
  in `ka-reader-mac` exits 0 with no output on Apple Swift 6.4.2, and the whole gate passed on the
  toolchain of record in the macOS guest at `48ed683`, so no cross-compiler difference arose and
  § 9's *Toolchain* clause is owed nothing. The sentences that still read as before:
  `docs/nfdr.md:L2639-L2640` ("Until the step is in the script no command holds that sentence, and
  `development-design` reading this entry is its gate"); `:L3756-L3757` ("from the change that puts
  it in `checks/gate.sh`; `development-design` reading this bullet until then"); `:L3939`, the gate
  column's "the format step, until it is in the script", with the command column naming no suite case
  for the step.
- **If a document has to be written:** none — three sentences inside `nfdr.md`.
- **Answer:** Fold it: the three sentences are false from `ka-reader@c76574b`, where the step is `checks/gate.sh:L112` and `checks/tests/test_vm_refusal.sh`'s `test_the_gate_runs_the_swift_format_check_as_a_fatal_step_before_the_app_build` holds its exact command and its place between *Toolchain* and *Build KA-Reader.app* (`checks/` is unchanged from `c76574b` to `e3c7a39`). In QC-64's tail, drop "Until the step is in the script … is its gate" and name that case as what holds the step's command, working directory and place, beside the grep; in § 9's Swift bullet, replace "from the change that puts it in `checks/gate.sh`; `development-design` reading this bullet until then" with every change through `checks/gate.sh`, held by that case; in § 10's QC-64 row, add the case to the command column and cut "the format step, until it is in the script" from the gate column, leaving `development-design` on `ci.yml`'s *nothing else* half alone. Pin the new locators at `ka-reader@c76574b` and keep each replaced sentence as a dated reading (through v105, true until `ka-reader@c76574b`), as the record does elsewhere. No obligation changes, no ADR moves, and § 9's *Toolchain* clause is owed nothing. Reasoning: `docs/trail/architecture/self_answer-102.md` (stand-in answer, not the owner's)

**How it closes.** `product-architecture` folds it on its next run like any other item here.
