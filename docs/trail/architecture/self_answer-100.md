# Self-answer report — `adr/` and `nfdr.md`

## Header

- **Companion:** `docs/architecture_open_issues.md`
- **Document:** `docs/adr/` and `docs/nfdr.md`
- **Decided by:** `<CORE>/../skills/companion/.claude/skills/companion-self-answer/prompts/rich.md` v1.5.0
- **Date:** 2026-12-02
- **Sources re-read:** None outside this repository. The answer rests only on the product's own
  tree. I read `docs/nfdr.md` v103: its header, QC-70's *verified by* at `:L2936-L2942` and § 10's
  QC-70 row at `:L3906`. I did not read all 10,207 lines, because this item touches one entry. I
  read `checks/tests/test_read_only.sh`, `checks/tests/test_offline_page.sh` and
  `checks/tests/test_notices.sh` at `ka-reader@be1d368` (the NFDR v85 fold that wrote these
  locators), `8823057`, `06e4a34`, `543d97b`, `11eeec1` and `HEAD`.
  `git diff --stat 11eeec1 HEAD -- checks/` prints nothing, so a reading at `11eeec1` is also a
  reading at `main`.

## Items worked

### 3.1 — QC-70's *verified by* points at the wrong lines of `checks/tests/test_read_only.sh`

- **Bucket:** 3. Raised from downstream — an item from a seat that did not write these records
- **Verdict:** overridden
- **Why:** **The item is right that the two locators are wrong now. It is wrong about what they
  point at, and so its suggested numbers are the wrong ones.** I override its suggestion of
  `:L558` and `:L568`. The answer is `:L561` and `:L574` pinned at `ka-reader@11eeec1`, and the
  offline-page case's `:L327` and `:L332` pinned at the same commit.

  *Seat (check 1).* The edit lands in `nfdr.md` QC-70, this companion's own document. It is file
  housekeeping. It commits no person, no promise and no risk, so it is answered in the owner's seat.
  It is a correction and not a widening: a locator that no longer lands where it says is a false
  statement, and the item cites the measurement.

  *What I was handed (check 2).* The item offers two forms: names with locators pinned at
  `ka-reader@11eeec1` using the case-opening lines `:L558` and `:L568`, or names alone, as § 10's
  row does. Its supporting text says the locators "had already drifted before the suite's latest
  edit moved them again". **That is not so.** The NFDR's locators in this sentence mark each case's
  `expect_status 2` assertion, not its opening line:
  - At `ka-reader@be1d368`, the v85 fold that wrote QC-70, `test_read_only.sh:L546` and `:L559`
    are both `expect_status 2 || return 1`, inside the two cases that open at `:L543` and `:L553`.
    The locators were exact.
  - They stayed exact through `8823057`, `06e4a34` and `543d97b`. The suite did not change there.
  - The first and only drift is the signal-case merge `11eeec1`, which added 15 lines above both
    cases. There `expect_status 2` sits at `:L561` and `:L574`.
  - The same sentence's offline-page locators confirm the reading. `test_offline_page.sh:L327` and
    `:L332` are that case's two `expect_status 2` lines. The case opens at `:L325`, so these
    locators also mark assertions and not openings.

  So the item's case-opening numbers would silently change what the locators mean, and it would
  leave the entry with two meanings for one kind of locator. The item also says the sentence's
  "other locators are pinned to a named commit". Only the notices one is. The offline-page pair is
  unpinned too. It is still true at `11eeec1` only because that suite has not moved since
  `57a7dbc`. That pair carries the same risk this item exists to fix, and the fix is the same edit
  in the same sentence, so it is the same question and not a widening. I added it.

  Between pinning and names alone, I chose pinning. Each recent NFDR fold "re-pinned every
  locator", and the notices locator in this sentence already carries its commit. A pinned locator
  stays true after the suite moves, and the case name stays the search key. Names alone would also
  have been sound, and I came close to choosing it. What tipped me is that it drops the line that
  shows *where the 2 is asserted*, and that line is the evidence QC-70's *verified by* is offering.
  If the NFDR had no other pinned locators, I would have chosen names alone.

  *What else has to move (check 3).* § 10's QC-70 row already carries names alone and stays. The
  notices locator (`:L264` at `ka-reader@06e4a34`) is pinned and true at its pin, so it stays. No
  obligation, ADR or count changes. The settled SDD and SRS are not touched. The fold must not cite
  the nemawashi the item's *Tracked by* line names. The definition set never names the journey.

  *Failure paths (check 4).* **Stale** is the one that applies, and pinning is the answer to it. A
  later edit to either suite leaves the pinned locator true as a dated reading, and the name still
  finds the case. **Absent**: if a later change removes or renames a case, the pin still names a
  commit where it held. QC-70's *verified by* would then name a missing case, and that change's
  `development-design` pass reads this entry and owes the update. This answer does not cover that
  case. **Empty**, **concurrent** and **refused** add nothing, because a locator runs nothing.

  The item's supporting text, "already drifted before the suite's latest edit", is wrong as shown
  above. I report it here and leave the item's text as it stands.

## Left for the owner

None this run.

## Skipped

None this run.

## Companions opened

None this run.

## Launchers owed

- **docs/adr/ and docs/nfdr.md** — `<CORE>/launchers/skill/launcher.sh product-architecture ka-reader`
