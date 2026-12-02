# SDD open issues — KA-Reader

> Companion to `SDD.md`. The CTO wrote the SDD; this file holds what that run could not settle from
> its inputs (the PRD, the SRS, the UXD, and any context or constraints), and the calls that are the
> CPO's or the CDO's to make. An item whose call is the CPO's or the CDO's carries that seat's
> `Seat:`; an item whose call is the CTO's carries `cto` or no `Seat:` field.
>
> **Answer inline** — fill each **Answer** / **Confirm or override** / **Keep or re-cut** /
> **Your call** slot — **commit this file**, then re-run `product-sdd`. It folds your answers into
> the SDD and drops the resolved items. When nothing is left open, `product-sdd` **deletes this
> file**: no file = the SDD is done.
>
> Your answers are never thrown away. Each time `product-sdd` folds them in, it first copies this
> file whole to `docs/trail/sdd/` — so what you decided, and why, stays readable and citable for good.
>
> **An item may name the seat that answers it.** Any item in any section carries an optional
> `- **Seat:** <seat>` field beside its other fields. Its value is the name of the agent whose posture
> answers the item — `cto`, `cpo` or `cdo`. An item with no usable value, whether the field is absent,
> empty or still the `<seat>` placeholder, is answered in the seat of the skill that produced this file.
> The field names the *answering* seat. It is not the seat that raised the item (`Raised by:` /
> `Held by:`), and it is not the document an answer belongs to.
>
> **An item in §§ 1–3 names the seat that raised it.** An item the CPO raised is a product call and
> an item the CTO raised is a technical one, and the answer that settles one does not settle the
> other. **§ 4 names two seats and no raiser** — a
> disagreement is not something one seat asked, it is two positions held by different seats, and the
> answer that settles it picks between them.
>
> **§ 5 names a raiser from outside the SDD's lanes entirely.** §§ 1–4 are all the SDD's own three
> lane seats; § 5 is a seat that never held a lane in it, reading it long after it settled and
> finding something only the SDD can fix. Its `Raised by:` therefore takes a wider set than §§ 1–3's,
> which stay fixed to the three lane seats on purpose.

---

## 1. Open issues — questions with no answer yet

None.

## 2. Choices to confirm — a best-effort answer was drafted; confirm or override

None.

## 3. Cut calls to confirm — where the slicing could reasonably have gone another way

None.

---

## 4. Disagreements — two seats hold different positions and neither yields

None.

## 5. Raised from downstream — an item from a seat that did not write the SDD

### 5.1 § 3's `read-only-harness` row, pinned at `35d5e02`, no longer enumerates the tree
- **Raised by:** PM — 2026-12-02
- **Seat:** cto
- **Tracked by:** `ka-reader · nemawashi · 2026-10-30_a-stranger-can-install-the-first-release`
- **What it blocks:** nothing runs wrong; the row is pinned to `ka-reader@35d5e02`
  (`docs/SDD.md:L550`), and the gate has gained a step and eight files under `checks/` have changed
  since.
- **Where it shows:** `git diff --name-status 35d5e02 c76574b -- checks .github` → `M` for
  `checks/gate.sh`, `checks/readme-capture.sh`, `checks/readme-picture.sh`,
  `checks/tests/test_read_only.sh`, `checks/tests/test_readme.sh`,
  `checks/tests/test_readme_capture.sh`, `checks/tests/test_readme_picture.sh` and
  `checks/tests/test_vm_refusal.sh`; nothing added or removed, nothing under `.github/`. At
  `ka-reader@c76574b`: `checks/gate.sh` is 1.28.0, 250 lines (237 at the pin), with 65
  `grep -c "^run_step '"` lines; `git diff -U0 35d5e02 c76574b -- checks/gate.sh` → two hunks, one
  line added after old `:L1` (the 1.28.0 line at `:L2`) and twelve after old `:L99` (an eleven-line
  comment at `:L101-L111` and the new fatal step *Swift format check* at `:L112`, which runs
  `cd ka-reader-mac && test ! -e Packages && swift format lint --strict --parallel --recursive .`,
  directly after *Planted secret suite* and before *Build KA-Reader.app*), so every `gate.sh`
  locator the row, § 4 C-I3 and § 6 S-7 read at the pin moves by one from old `:L2` and by thirteen
  from old `:L100`. `checks/tests/test_vm_refusal.sh` is 1.5.0, 358 → 380 lines, with one new case,
  `test_the_gate_runs_the_swift_format_check_as_a_fatal_step_before_the_app_build`;
  `checks/tests/test_readme.sh` is 1.2.8, 865 → 867 lines, its pinned gate list holding the new
  step's line. The other five files changed in commits on `main` since the pin: `eb4cc21`
  (`readme-capture.sh`, `readme-picture.sh`), `c1e5bce` (`test_readme_capture.sh`,
  `test_readme_picture.sh`) and `f8ebbce`, `3dfcb8e`, `7f2c232` (`test_read_only.sh`). Outside
  `checks/`, four Swift files under `ka-reader-mac` were reformatted with no other change
  (`git diff --stat 1ebbb0b c76574b -- ka-reader-mac` → 4 files, 31 insertions, 19 deletions).
- **If a document has to be written:** none; the row is re-measured from its own pin and re-pinned,
  as at its last fold.
- **Answer:**

**How it closes.** `product-sdd` folds it on its next run like every other item in this file, and
the trail copy and the delete-when-empty behaviour are unchanged.
