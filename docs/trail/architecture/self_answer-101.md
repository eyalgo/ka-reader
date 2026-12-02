# Self-answer report — `adr/` and `nfdr.md`

## Header

- **Companion:** `docs/architecture_open_issues.md`
- **Document:** `docs/adr/` and `docs/nfdr.md`
- **Decided by:** `<CORE>/../skills/companion/.claude/skills/companion-self-answer/prompts/rich.md` v1.5.0
- **Date:** 2026-12-02
- **Sources re-read:** The Swift language guidance's `quality_gates.md` v1.1.0, § The gates and
  § Format and lint, read at the source. It lists *Format and lint* as a gate run on every change,
  with the command `test ! -e Packages && swift format lint --strict --parallel --recursive .`, run
  from the package root. It says the command is never run from a parent directory with a path
  argument, and that the format gate runs before the type gate. Nothing else outside this
  repository was relied on. Inside the repository I read `docs/nfdr.md` v104: its header, § 8's
  opening paragraphs (`:L2182-L2311`), QC-64 (`:L2541-L2599`), § 9's Swift bullet
  (`:L3533-L3684`), RN-7's packet paragraph (`:L4060-L4088`), RN-24's Swift-packet verdicts
  (`:L5070-L5176`) and § 10's QC-64 row (`:L3906`). I searched all 10,249 lines for format and
  lint and read every hit. I did not read the rest of the document line by line, because this
  item touches one entry and the sections that cite it.

## Items worked

### 3.1 — The gate runs no format or lint step for the Swift package, and the Swift format check fails on `main`

- **Bucket:** 3. Raised from downstream — an item from a seat that did not write these records
- **Verdict:** confirmed with addition
- **Why:** **The lean's first form is right, but not for the reason the item gives.** QC-64
  gains a Swift format step, and the 17 existing hits are fixed in the same change that adds it.
  The item doubts that the records require the check today. They do. What they lack is a run
  that checks it, and that is the real reason for the step.

  *Seat (check 1).* The edit lands in `nfdr.md`: QC-64, § 9's Swift bullet, § 10's QC-64 row and
  a dated note on RN-7. That is this companion's own document. The answer binds no person, no
  outside party, no money and no risk anyone carries. Its only cost is gate time, about 0.3 s
  wall-clock for 109 Swift files, measured below. It is a technical choice the constraint set
  owns. It is answered in the owner's seat, and it is not one of the owner's own calls. The
  *Tracked by* line names a journey seed. The fold must not cite it, because the definition set
  never names the journey.

  *What I was handed (check 2).* The item offers two forms. In the first, QC-64 gains the step
  and the hits are fixed in the same change. In the second, the NFDR says formatting is not a
  gate here. Its doubt reads: "nothing in these records requires the check today". **That doubt
  does not hold.** § 9's Swift bullet opens by saying that a rule of the Swift packet "not named
  here is followed as written" (`docs/nfdr.md:L3533-L3534`). RN-7 says the language guidance's
  every-change gates "bind … through the resolution chain and are not entries here … the packet
  is their owner" (`:L4075-L4079`). RN-7 says this of the Rust packet's `cargo fmt` and clippy,
  and the reasoning is the same for Swift. The guidance lists *Format and lint* as a gate on
  every change. So the rule already binds `ka-reader-mac`.

  What the records do not have is a run that checks the rule. § 8 says the pipeline runs one
  command for this product at a change, the card's, and that command is `checks/gate.sh`. It
  also says "a rule placed anywhere but the card's command is held by no run" (`:L2291-L2297`).
  RN-7 was written before that paragraph and never placed the guidance's gates in any run. The
  drift shows the cost. All four failing files last changed between 2026-11-14 and 2026-11-17
  (`GitRowList.swift` and `GitRowListTests.swift` at `2bc1999`, `GitViewMemoryBoundTests.swift`
  at `0db5489`, `RootItemsViewNamesTests.swift` at `c259a17`), and nothing caught them. So the
  enforcement surface the NFDR owes this rule is a gate step, which is the item's first form.

  The second form would be a departure from the guidance. The only ground for it is the drift,
  and drift is not a reason to drop a rule. It would also undo § 9's "followed as written" for
  this one rule. I ruled it out. I would have chosen it only if the owner had said formatting is
  a matter of taste they hold back from the gate. Nothing I read says so.

  *What the fold writes.* QC-64 names one new fatal step in `checks/gate.sh`:
  - It runs the guidance's command exactly as written, from inside `ka-reader-mac`:
    `test ! -e Packages && swift format lint --strict --parallel --recursive .`. The guidance
    measured that `swift-format` has no `--package-path` option, and that a missing path lints
    nothing and exits 0. So a step that passes the folder as an argument from the repository
    root would pass without checking anything.
  - It runs before the Swift build. The guidance runs the format gate before the type gate, and
    QC-64's own clause already applies: where a step must come before another, the comment above
    it says which and why. The secret-scan pair already sits ahead of the build, so this is a
    known placement.
  - It lints and never rewrites. The gate must not write into the tree it checks.
  - The obligation also says the step lands with the tree passing it. If the step landed alone,
    the gate would be red on every change.
  - § 10's QC-64 row and § 9's Swift bullet name the step. RN-7 gets a dated note: the rule is
    still the guidance's, and where it is checked is QC-64's, because § 8 leaves no other run.
  - No new `QC` is needed, and no ADR moves.
  - Until the step is in the script, the gate for this rule is `development-design` reading the
    entry. That follows the header's rule that each rule becomes executable when it is added to a
    command.

  *What has to stay true (check 3).*
  - **The workflows.** `ci.yml` keeps holding no rule of its own, because its job only runs
    `checks/gate.sh`. `release.yml`'s *Test gate* runs the same script, so the step runs at
    release too, and the *Release workflow shape* check does not change.
  - **The VM refusal suite.** The step is a command and not a suite, so the suite's check that
    every suite is a whole gate step does not apply to it.
  - **Line references.** Adding a step moves the line numbers of later steps. The fold
    re-measures them as it already does for every gate change.
  - **Rust.** The same gap applies to the Rust guidance's every-change gates (`cargo fmt`,
    `cargo clippy`, `cargo check`), and `checks/gate.sh` runs none of them. I did not widen the
    answer to cover them. This item is raised from downstream, and adding Rust gates would widen
    the document with no failure to show for them. `cargo fmt --all --check` exits 0 on a fresh
    clone at `ka-reader@84b6439`. I did not measure clippy, because it needs a full build. That is
    the gap this answer leaves: if a Rust format or lint failure is found on `main`, the same
    reasoning applies to it, and it gets its own item then.

  *The measurement, re-read (check 3 on what the answer rests on).* The item's count holds. On a
  fresh clone at `ka-reader@84b6439`, which matches `1ebbb0b` outside `docs/`, the command exits
  1 with exactly the 17 findings in the four files the item names. All are `LineLength`,
  `Indentation` or `OrderedImports`. I ran it with swift-format 6.4.4 from Apple Swift 6.4.2. That
  is not the toolchain the records count as official: § 9 records the guest's Swift 6.3.2. So the
  count is mine, and the step's own verdict comes from the gate run that prints its toolchain. In
  the main checkout, with `.build/` present, the count is also 17, so build output does not reach
  the lint.

  *Failure paths (check 4).*
  - **Empty:** with no Swift files, the lint exits 0. That is correct.
  - **Absent:** if `swift format` is missing from the toolchain, the step fails, so the gate stays
    red rather than passing. If a `Packages/` folder exists, the guidance's `test ! -e Packages`
    fails the step on purpose, so code someone else wrote is never linted as this product's.
  - **Stale:** the swift-format bundled with the toolchain can change its output between
    versions, and the product supports both Swift 6.3 and 6.4. A finding that one toolchain
    reports and the other does not is read off the gate run's printed toolchain, by § 9's
    *Toolchain* rule. The fix is the same as for the `#if compiler` pair: the code is changed to
    pass under both versions, or the difference is measured and recorded there.
  - **Concurrent:** the step only reads, so two gate runs cannot conflict through it.
  - **Refused:** if a change cannot meet a rule (a long string literal, for example), it uses
    swift-format's own per-line ignore comment, so the exception is visible in the source. A
    change to the whole rule set goes into `ka-reader-mac/.swift-format` as a diff, as the
    guidance requires. The guidance's custom indentation of 4 spaces already lives in that file.

## Left for the owner

None this run.

## Skipped

None this run.

## Companions opened

None this run.

## Launchers owed

- **docs/adr/ and docs/nfdr.md** — `<CORE>/launchers/skill/launcher.sh product-architecture ka-reader`
