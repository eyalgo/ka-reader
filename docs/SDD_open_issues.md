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
- **Answer:** Confirmed with addition. The item's reading is taken: the row is re-measured from its own pin, `35d5e02`, over `git diff --name-status 35d5e02 c76574b -- checks .github` — eight changed, nothing added or removed, nothing under `.github/` — and re-pinned at `c76574b`, the merge that put *Swift format check* in the gate; the `35d5e02` reading is kept as a dated note, § 4 C-I3's gate locators (`:L57-L69`, `:L102`) and § 6 S-7's (`:L91`) move with it, the header moves, and no document is written. Every figure the item gives holds at `dce4fb4`, whose tree outside `docs/` is `c76574b`'s (`git diff --stat c76574b dce4fb4 -- . ':!docs'` prints nothing). What the fold carries beyond the item: **(a)** the shift is two bands — every `gate.sh` locator from old `:L2` to old `:L99` reads one higher and every one at or below old `:L100` thirteen higher: the version lines `:L2` to `:L30-L31` read `:L3` to `:L31-L32` behind the 1.28.0 line at `:L2`; the dispatcher `:L57-L69` reads `:L58-L70`; the list `:L80-L237` reads `:L81-L250`; *Toolchain* `:L80` reads `:L81`; *Secret scan suite* `:L81` reads `:L82`, *Secret scan* `:L91` reads `:L92`; *Build the workspace* `:L92` reads `:L93`; *Planted secret suite* `:L99` reads `:L100`; *Build KA-Reader.app* `:L102` reads `:L115`; *Test gate* `:L103` reads `:L116`; the Git view memory steps `:L109-L110` read `:L122-L123`; the sanitizer step `:L117` reads `:L130`; *Read-only suite* `:L159` reads `:L172`; *README check suite* `:L182` reads `:L195`; *README picture check* `:L202` and its suite `:L203` read `:L215-L216`; the badge steps `:L209-L210` read `:L222-L223`; *VM refusal suite* `:L219` reads `:L232`; *README picture capture suite* `:L225` reads `:L238`; *Launch the built bundle* `:L234` reads `:L247`; *Own state* `:L237` reads `:L250`; `grep -c '^run_step'` prints 66, the 65 calls and the definition. **(b)** The step is a kind of thing the gate did not hold, and the row describes it as it describes every other step: *Swift format check*, the whole command `cd ka-reader-mac && test ! -e Packages && swift format lint --strict --parallel --recursive .` at `:L112` under an eleven-line comment (`:L101-L111`) — a lint over the Swift source, the first step whose working directory is `ka-reader-mac`, the first that reads `ka-reader-mac/.swift-format` (in the tree since 2026-09-23, four-space indentation, read by no gate step until this merge), the first guarded by a precondition (`test ! -e Packages`: red with no finding printed while `swift package edit` has left a dependency's code there, which `.` would lint), running the toolchain's own `swift-format` (`xcrun --find swift-format` resolves inside Xcode's toolchain; 6.4.4 beside Apple Swift 6.4.2 here; nothing fetched), lint only — no `--in-place`, so the gate writes nothing into the tree it checks — and placed after *Toolchain*, which prints the Swift whose formatter it runs, and before *Build KA-Reader.app*, the first step that compiles Swift, for the comment's reason (`docs/nfdr.md` QC-64: a reformatting diff mixed into a type fix hides the fix); it lints `.` from inside the package and never a path given from the product root, because `swift-format` has no `--package-path` and a path it cannot find lints nothing and exits 0. Two suites hold it: `test_vm_refusal.sh` 1.4.0 → 1.5.0, 358 → 380 lines, thirteen → fourteen cases, the new one `test_the_gate_runs_the_swift_format_check_as_a_fatal_step_before_the_app_build` (`:L62` in the list; `:L323-L342`) asserting the exact command, *Toolchain* first, and the step after *Toolchain* and before *Build KA-Reader.app* — so its locators read one higher from old `:L2`, two higher from old `:L61` and twenty-two higher from old `:L321`; and `test_readme.sh` 1.2.7 → 1.2.8, 865 → 867 lines, thirty-nine cases, its pinned gate list holding the step's line at `:L520` directly after *Planted secret suite* (`:L519`) — so its locators read one higher from old `:L2` and two higher from old `:L519`. **(c)** The six other files, each found again by its content: `readme-capture.sh` 1.0.0 → 1.0.1, 491 → 493 lines (`eb4cc21`, merged `b3281d3`): the closing line names the picture's place in the opening as it now runs — after the row of links, before the `### Install` heading — and every locator from old `:L2` reads two higher (`:L69-L71` reads `:L71-L73`, `:L135` reads `:L137`); `readme-picture.sh` 1.1.0 → 1.1.1, 378 → 380 lines (same merge): condition (a)'s finding names the same place, the seven conditions stand, and every locator from old `:L2` reads two higher; `test_readme_capture.sh` 1.0.0, 1107 → 1108 lines, seventeen cases, one `expect_stderr_names` line after old `:L723`, so locators from old `:L724` read one higher; `test_readme_picture.sh` 1.2.0, 759 → 760 lines, twenty-one cases, one `expect_line_names` line after old `:L264`, so locators from old `:L265` read one higher (both `c1e5bce`); `test_read_only.sh` 1.3.0 → 1.4.0, 1149 → 1164 lines, forty-five cases unchanged in number (`f8ebbce`, `3dfcb8e`, `7f2c232`, merged `11eeec1`): the signal case starts the script through the host's `zsh -f -c` with every signal it will send reset to its default action, whatever the suite's parent left ignored (`:L253-L262`), `zsh` joins the prerequisites the suite fails without (`:L29-L30`, `:L1137`), and the walk's hold ends on the test's own marker so no elapsed time decides its verdict (`:L327-L328`, `:L363-L369`) — eight hunks, +25/−10; this row pins no live line in it and keeps saying so, and C-I3's `test_read_only.sh:L935` is pinned at `2d7c4f9` and stands as dated. **(d)** The counts that do not move: thirty-one scripts, thirty-three suites, seventeen fixture folders, five folders under `checks/`, nineteen suites reading the selector, eight sourcing the refusal helper; `ci.yml` 41 lines, `release.yml` 93, `fixtures/.gitignore` six, so every `.github` locator stands. Outside `checks/` the same range changes `CHANGELOG.md` (six lines) and five Swift files — `ka-reader-mac/Tests/ShellTests/LaunchFlowTests.swift` by the expansion-test unit (`141aef2`, `f5e1bcc`, merged `1ebbb0b`: ten lines added and one removed at old `:L279` and `:L285`, the test waiting for the open-time Git read before arming an expectation) and four reformatted by the format unit with no other change (`eb2a1fc`; 31 insertions, 19 deletions), the step landing with the tree passing it — fourteen files in all. **(e)** The platform, re-read at the source on 2026-12-02 and re-stated dated: Actions stays disabled on `<owner>/<repository>-dev` and enabled on `<owner>/<repository>`, `ci.yml` ran eleven times on `-dev`, the tag `v0.1.0` stays at `d816b9d` and no Release exists; but the public repository is now **public** (`gh api repos/<owner>/<repository> --jq .visibility` prints `public`; `-dev` prints `private`), `main` there is `543d97b` and no longer the tag's commit (`git ls-remote --heads public`), its protection refuses force pushes and deletion with admins included, and a third public run exists — `CI` 45590870316 on `543d97b`, a push on 2026-11-25 — which ended at *Read-only suite*, not *Test gate* (`--log-failed` carries `44 of 45 passed` and `gate.sh: step failed: Read-only suite`; `test_signal_during_restore_walk_and_teardown_cleans_up` failing on PIPE at `restore`, `teardown` and `scratch`, the defect `test_read_only.sh` 1.4.0 fixes); so the row's "each ending at *Test gate*" and "no step after it has run on a hosted runner" are false on a current read: the hosted gate ran green through *Test gate* and every step between it and *Read-only suite*, and `543d97b`'s tree outside `docs/` differs from `35d5e02`'s only by `CHANGELOG.md` and the four picture files in (c), `gate.sh` identical, so a hosted run has read the gate this row enumerated at `35d5e02`. `35d5e02` is now on `origin/main` and `public/main` (`git branch -r --contains`); `c76574b` and `dce4fb4` are on no remote branch, so no hosted run has read the format step, and whether the macos-26 image's `swift format` agrees with 6.4.4 is the next public run's to say. **(f)** The `35d5e02` note's pointer at `docs/architecture_open_issues.md` § 3.1 for § 9's suites bullet names an item that folded the same day as NFDR v103 (`docs/trail/architecture/cycle-94.md` § 3.1; `docs/nfdr.md` RN-113); the live § 3.1 there is the PM's of 2026-12-02 on QC-64's three interim-gate sentences, the Principal Architect's and not pre-empted here — the note stays as history and the new reading says where that item went. This is an inventory measurement, not a gate result. Reasoning in `docs/trail/sdd/self_answer-102.md` (stand-in answer, not the owner's)

**How it closes.** `product-sdd` folds it on its next run like every other item in this file, and
the trail copy and the delete-when-empty behaviour are unchanged.
