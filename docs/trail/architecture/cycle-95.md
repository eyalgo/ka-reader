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

### 3.1 QC-70's *verified by* points at the wrong lines of `checks/tests/test_read_only.sh`
- **Raised by:** PM — 2026-12-02
- **Which record:** NFDR § 8, QC-70, its *verified by* (`docs/nfdr.md:L2936-L2942`)
- **Tracked by:** `ka-reader · nemawashi · 2026-10-30_a-stranger-can-install-the-first-release`
- **What it blocks:** nothing runs on it; a reader following QC-70's evidence lands on the wrong
  lines. The entry cites `test_no_argument_is_a_usage_error` at `:L546` and
  `test_extra_argument_is_a_usage_error` at `:L559`, with no commit. At `ka-reader@11eeec1` the two
  cases open at `checks/tests/test_read_only.sh:L558` and `:L568` (`grep -n` on both names); they
  opened at `:L543` and `:L553` at `ka-reader@543d97b`, so the locators had already drifted before
  the suite's latest edit moved them again.
- **Where it shows:** QC-70's *verified by*. Its other locators are pinned to a named commit
  (`test_notices.sh` at `ka-reader@06e4a34`); these two are not. Suggested form: name both cases
  by name, with their locators pinned at `ka-reader@11eeec1`, or carry the names alone as § 10's
  map row for QC-70 already does (`docs/nfdr.md:L3906`).
- **If a document has to be written:** none — a correction inside `nfdr.md`.
- **Answer:** Correct both locators, and point them at the same lines they always meant. The two locators never marked where the cases open. They marked each case's `expect_status 2` assertion, and at the commit QC-70 was written, `:L546` and `:L559` were exactly right. They drifted once, in the suite's latest edit, which moved everything 15 lines down. So write `test_no_argument_is_a_usage_error` (`:L561`) and `test_extra_argument_is_a_usage_error` (`:L574`) at `ka-reader@11eeec1`, not the case-opening lines `:L558` and `:L568` this item suggests. Pin the offline-page case's `:L327` and `:L332` at the same commit too. They are its two `expect_status 2` lines, still true there, and just as unpinned. Then no locator in QC-70's *verified by* can drift silently again. Keep every case name. § 10's QC-70 row stays as it is, and no obligation changes. The reasoning is in `docs/trail/architecture/self_answer-100.md` (stand-in answer, not the owner's)

**How it closes.** `product-architecture` folds it on its next run like any other item here.
