# Self-answer report — `adr/` and `nfdr.md`

## Header

- **Companion:** `docs/architecture_open_issues.md`
- **Document:** `docs/adr/` and `docs/nfdr.md`
- **Decided by:** `<CORE>/../skills/companion/.claude/skills/companion-self-answer/prompts/rich.md` v1.5.0
- **Date:** 2026-12-02
- **Sources re-read:** None. The one answer rests only on this repository: `checks/gate.sh` at
  `ka-reader@c76574b` and at `e3c7a39`, `checks/tests/test_vm_refusal.sh` and
  `checks/tests/test_readme.sh`, and `docs/nfdr.md` v105 (its header, QC-64's tail at
  `:L2620-L2650`, § 9's Swift bullet at `:L3740-L3765`, § 10's QC-64 row at `:L3939`). The SDD's
  `read-only-harness` row (`docs/SDD.md:L551`) was read for agreement. No source outside the
  repository was relied on.

## Items worked

### 3.1 — QC-64, § 9's Swift bullet and § 10's QC-64 row still say the format step is not yet in the script

- **Bucket:** 3. Raised from downstream — an item from a seat that did not write these records
- **Verdict:** answered
- **Why:** **Fold it.** The three sentences describe a temporary gate for a step that is now in the
  script, so they are false. The fold removes them and names the test that now holds the step.

  *Seat (check 1).* The edit lands in `nfdr.md`, which is this companion's own document. It binds
  no person, money or risk. It is file housekeeping on the constraint set: correcting a statement
  that went false when a change landed. So it is answered here, not left for the owner. The
  *Tracked by* line names a journey seed. The fold must not cite it, because the definition set
  never names the journey.

  *The item (check 2).* The item has no draft. It names the defect and says no other document
  is owed anything, so I answered from scratch. I checked each claim at its source:
  - `checks/gate.sh` at `c76574b` is version 1.28.0, holds 65 `run_step` lines, and carries
    *Swift format check* at `:L112`. That step sits after *Planted secret suite* and directly
    before *Build KA-Reader.app*.
  - `checks/tests/test_vm_refusal.sh:L326` is
    `test_the_gate_runs_the_swift_format_check_as_a_fatal_step_before_the_app_build`. It checks
    the step's exact command through `assert_gate_step_runs_exactly`, so it goes red if the step
    is removed, gains `--in-place` or `|| true`, or runs from the product root. It also checks
    the step comes after *Toolchain* and before *Build KA-Reader.app*.
  - `checks/tests/test_readme.sh` (1.2.8) pins the step in the README's gate list (`:L520`).
  - The three sentences are where the item says: `docs/nfdr.md:L2639-L2640`, `:L3756-L3757` and
    `:L3939`.
  - `git diff --stat c76574b e3c7a39 -- checks .github` is empty, so nothing moved between the
    merge and today's `main`.

  This is a correction, not a widening. The record already promises the step. The fold replaces a
  sentence that became false with the check that now makes it true.

  *Agreement (check 3).* The NFDR's own v105 entry says the temporary gate lasts "until the step
  is in the script", and the step now is. The SDD's `read-only-harness` row is already re-pinned at
  `c76574b` and names the step as a fatal gate step, so folding this item brings the NFDR into line
  with the SDD rather than away from it. The format rule itself is still the Swift guidance's, as
  RN-7's v105 note says. Only where the rule is checked changes in the record.

  *Failure paths (check 4).*
  - **Stale:** line numbers in `gate.sh` move whenever a step is added, so the fold pins the new
    locators at `ka-reader@c76574b`. Each replaced sentence stays as a dated reading ("through
    v105 …, true until `ka-reader@c76574b`"), which is how the record already handles its other
    expired interim gates.
  - **Absent:** while `ka-reader-mac/Packages` exists, the step fails with no finding printed.
    QC-64 already names `test ! -e Packages`, so nothing is owed here.
  - **Refused:** removing or weakening the step turns the test case red. That is why the case,
    and not the grep alone, is the enforcement surface the fold should name.
  - **Compiler difference:** the item reports no difference between the two supported compilers,
    and the whole gate passed in the macOS guest at `48ed683`. So § 9's *Toolchain* clause is owed
    nothing. I did not rerun `swift format lint` myself. The answer does not depend on it, because
    the gate step is what enforces a clean tree from now on.

  *What the fold writes.*
  - **QC-64's tail:** drop "Until the step is in the script no command holds that sentence, and
    `development-design` reading this entry is its gate". Name the test case as what holds the
    step's command, working directory and place, beside the existing grep.
  - **§ 9's Swift bullet:** the format step's `verified by` changes from "every change, from the
    change that puts it in `checks/gate.sh`; `development-design` reading this bullet until then"
    to every change through `checks/gate.sh`, held by that test case.
  - **§ 10's QC-64 row:** the command column gains the test case. The gate column loses "the format
    step, until it is in the script" and keeps `development-design` only for `ci.yml`'s *nothing
    else* half.
  - **What does not change:** no obligation, no ADR, and no QC number.

  The other verdict I came close to was **confirmed with addition**. I did not choose it, because
  the item offers no draft to confirm. Naming the test case, adding the dated readings and pinning
  the locators are what my answer adds.

## Left for the owner

None this run.

## Skipped

None this run.

## Companions opened

None this run.

## Launchers owed

- **docs/adr/ and docs/nfdr.md** — `<CORE>/launchers/skill/launcher.sh product-architecture ka-reader`
