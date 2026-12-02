#!/usr/bin/env bash
# Version: 1.28.0 — "Swift format check" joins the list, directly before "Build KA-Reader.app"
# Version: 1.27.0 — "README badge check" joins the list, directly before "README badge check suite"
# Version: 1.26.0 — "README badge check suite" joins the list, directly after "README picture check suite"
# Version: 1.25.0 — "README picture check" joins the list, directly before "README picture check suite"
# Version: 1.24.0 — "README picture capture suite" joins the list, after "Git beta walk suite"
# Version: 1.23.0 — "README picture check suite" joins the list, after "Release absent suite"
# Version: 1.22.0 — "Git view memory bound" and its suite join the list, directly after "Test gate"
# Version: 1.21.0 — "Test gate" skips the Git view memory suite, which runs one case at a time in a process of its own
# Version: 1.20.0 — the application icon check joins the list, on the bundle "Build KA-Reader.app" wrote, before its suite
# Version: 1.19.0 — the suite of the application icon check joins the list, after the entry-points suite
# Version: 1.18.0 — the suite of the app's build script joins the list, after the entry-points suite
# Version: 1.17.0 — the suite of the Git beta host walk joins the list, after the scene helper's
# Version: 1.16.0 — the suite of the Git beta scene helper joins the list, after the tree-scene helper's
# Version: 1.15.0 — wording suites ignore inherited case selection
# Version: 1.14.0 — the beta catalogue command and its entire suite join the document checks
# Version: 1.13.0 — the README wording/image check and its entire suite join the document checks
# Version: 1.12.0 — the check that the notices file names every dependency, and its suite, join the
#   list, after the no-network suite
# Version: 1.11.0 — the release workflow's shape check and the four release scripts' suites join the
#   list, after the strings suites
# Version: 1.10.0 — the check that a page reads the same with the network denied, and its suite, join
#   the list, after the no-network suite
# Version: 1.9.0 — the displayed-file scene, and the read-only walk of the folder it ends in, join the list
# Version: 1.8.0 — the read-only walk of the tree scene, whole and killed, joins the list
# Version: 1.7.0 — the suite of the tree-scene helper joins the list, before the real launch
# Version: 1.6.0 — the suite that holds the "Strings check" step joins the list, after its suite
# Version: 1.5.0 — the message catalogue lint itself (NFDR QC-53) joins the list, before its suite
# Version: 1.4.0 — the suite of the message catalogue lint (NFDR QC-53) joins the list
# Version: 1.3.0 — the planted-secret suite, the scan's negative control, joins the list
# Version: 1.2.0 — the scan of the whole history for a secret, and its suite, join the list
#   (NFDR QC-28)
# Version: 1.1.0 — the bridge's tests run under the address sanitizer, on a dated nightly
# Version: 1.0.0 — first version: the one ordered list of the gate's steps, each fatal (NFDR QC-64)
#
# checks/gate.sh — runs every step of the gate, in order. The first step that exits non-zero ends
# the run.
#
# WHY THIS EXISTS
#   The workflow ran each of these steps on its own. This script holds them in one place, so the
#   workflow holds no rule of its own (docs/nfdr.md QC-64).
#
# USAGE
#   checks/gate.sh
#   Run from the product root. It reads no argument and no variable of its own.
#
# WHY NO RETRY, CAPTURE OR FILTER
#   A step's own output is what says why it stopped, so it stays attached to this script's stdout
#   and stderr as the step wrote it.

set -euo pipefail

# --- the one dispatcher ---

# Runs one step's command in a child bash, so a command made of two parts stays one named step.
# The status is checked here and not left to `set -e`: `set -e` would end the run without the line
# that names the step.
run_step() {
  local name="$1"
  local command="$2"
  if ! (
    case "$name" in
      'README check suite'|'Git beta catalogue check suite') unset KA_READER_TEST_ONLY;;
    esac
    bash -c "$command"
  ); then
    echo "gate.sh: step failed: $name" >&2
    exit 1
  fi
}

# --- the steps ---

# The steps, in the order they run. The first step that exits non-zero ends the run, and no step
# after it runs. Where a step has to come before or after another, the comment above it says which
# and why: read it before you move the step.

# "Toolchain" comes first, before any build. No Swift version is pinned in this tree, so these two
# lines are the record of which Swift and which SDK the run built with
# (docs/nfdr.md § 9, Toolchain).
run_step 'Toolchain' 'swift --version && xcrun --show-sdk-version'
run_step 'Secret scan suite' 'checks/tests/test_secret_scan.sh'
# "Secret scan" runs gitleaks 8.30.1 over every commit reachable from HEAD. On every run the step
# fetches gitleaks's own release archive for this machine's architecture, checks it against the
# SHA-256 pinned in checks/secret-scan.sh and the version the executable reports, and installs
# nothing. In the macOS guest, a run on 2026-10-23 found no gitleaks on PATH as the guest started,
# so there the step's own fetch is what provides it. On the macos-26 hosted runner, whether gitleaks
# is present is not measured by a run. The runner image's software list
# (github.com/actions/runner-images, images/macos/macos-26-Readme.md), read on 2026-10-23, names no
# gitleaks; a tool missing from that list may still be on the runner, and the step fetches its own
# either way.
run_step 'Secret scan' 'checks/secret-scan.sh gitleaks git'
run_step 'Build the workspace' 'cargo build --workspace --locked'
# "Planted secret suite" comes after "Build the workspace" and never before it. The "Secret scan
# suite" runs this list in a fixture that holds no copy of this suite and makes "Build the workspace"
# exit non-zero, and it expects that step to be the one that stops the run after a clean scan; placed
# earlier, this step would stop it there instead. The suite runs the real gitleaks twice, fetched and
# checked as "Secret scan" fetches it: once over a disposable repository with a clean commit, which
# must pass, and once after a commit that adds a secret-shaped string, which must turn the scan red.
run_step 'Planted secret suite' 'checks/tests/test_secret_scan_planted.sh'
# "Swift format check" comes after "Toolchain", which prints the Swift whose swift-format it runs,
# and before "Build KA-Reader.app", the first step that compiles Swift: formatting is checked before
# the compiler runs, because a reformatting diff mixed into a type fix hides the fix
# (docs/nfdr.md QC-64). The step lints and never rewrites, so it carries no --in-place: the gate
# does not write into the tree it checks. It runs inside ka-reader-mac and lints ".", never a path
# given from the product root: swift-format has no --package-path, and a path it cannot find lints
# nothing and exits 0. While ka-reader-mac/Packages exists, the step fails with no finding printed,
# because that is where `swift package edit` puts a dependency's code, which "." would lint.
# `swift format --in-place --parallel --recursive .`, run in ka-reader-mac, fixes the findings that
# are formatting. A finding it leaves is fixed by hand, or the rule is changed in
# ka-reader-mac/.swift-format, where the change shows (docs/nfdr.md § 9).
run_step 'Swift format check' 'cd ka-reader-mac && test ! -e Packages && swift format lint --strict --parallel --recursive .'
# The app build comes before "Test gate": it writes the bridge artifact the Swift package links,
# which a fresh checkout does not have, so "Test gate" cannot run before it.
run_step 'Build KA-Reader.app' 'ka-reader-mac/assemble.sh'
run_step 'Test gate' 'cargo test --workspace --locked && swift test --package-path ka-reader-mac --skip "^ShellTests\.GitViewMemoryBoundTests/"'
# "Git view memory bound" comes after "Build KA-Reader.app" and never before it: the package links the
# bridge artifact that step writes. "Test gate" skips the suite this step runs, because a case reads
# the whole process's maximum resident size, and a case read in a shared, parallel process would
# measure the other tests' memory. This step runs each of the suite's two cases alone, in a
# `swift test` process of its own, and checks first that both are in the test list.
run_step 'Git view memory bound' 'checks/git-view-memory.sh'
run_step 'Git view memory bound suite' 'checks/tests/test_git_view_memory.sh'
# "Bridge tests under the address sanitizer" comes after "Test gate", so the ordinary build and
# tests have passed first, and ahead of "Own state", which stays last. It names its nightly inside
# its own command and nowhere else: the pin in rust-toolchain.toml stays "stable" for every other
# step. The sanitizer flags are scoped to the target, so build scripts and procedural macros build
# without them. "-asan-globals=0" keeps the sanitizer off the bridge's load-time initializer, which
# the linker refuses once it is instrumented.
run_step 'Bridge tests under the address sanitizer' 'set -o pipefail && export RUSTUP_AUTO_INSTALL=1 RUSTUP_TOOLCHAIN=nightly-2026-10-21 && rustc -V && T=$(rustc -vV | sed -n "s/^host: //p") && F="\"-Zsanitizer=address\",\"-Cllvm-args=-asan-globals=0\"" && cargo test --locked -p ka-reader-bridge --config "build.target=\"$T\"" --config "target.$T.rustflags=[$F]" --config "build.rustdocflags=[$F]"'
run_step 'Structure check' 'checks/structure.sh'
run_step 'Structure check suite' 'checks/tests/test_structure.sh'
run_step 'Entry-points check' 'checks/entry-points.sh'
run_step 'Entry-points check suite' 'checks/tests/test_entry_points.sh'
# "Application icon check" reads the bundle "Build KA-Reader.app" wrote, so it comes after that
# step. It holds that bundle's icon to the rules of docs/design/app_icon.svg (one icon file, the
# seven sizes, no second appearance, the drawing's colours) and runs its own control on
# checks/fixtures/stand-in-icon.icns: a run without the control has not run the check. It and
# "Application icon check suite" launch nothing, and their place before "Bundle probe" is a
# grouping preference.
run_step 'Application icon check' 'checks/app-icon.sh target/release/bundle/macos/KA-Reader.app'
run_step 'Application icon check suite' 'checks/tests/test_app_icon.sh'
# "Build KA-Reader.app suite" runs a byte copy of ka-reader-mac/assemble.sh in a tree of its own,
# with every program the script runs stood in, so it builds nothing, launches nothing and needs no
# step above it. Its place after the application icon steps is a preference.
run_step 'Build KA-Reader.app suite' 'checks/tests/test_assemble.sh'
run_step 'Bundle probe' 'checks/bundle.sh target/release/bundle/macos/KA-Reader.app'
# The probe's negative control runs here: without it the probe has not run.
run_step 'Bundle probe suite' 'checks/tests/test_bundle.sh'
run_step 'View check' 'checks/view.sh'
run_step 'View check suite' 'checks/tests/test_view.sh'
# "Renderer gate" comes after "Bundle probe" and never instead of it, as ADR-0012 decides:
# docs/adr/0012-renderer-run-proved-on-the-shipped-bundle-beside-the-wall.md.
# checks/renderer.sh runs its own idle-shell control: a run without the control has not run the
# renderer gate. Its launch of the product may leave the app's log behind before "Launch the built
# bundle" runs.
run_step 'Renderer gate' 'checks/renderer.sh target/release/bundle/macos/KA-Reader.app'
# The suite's real-bundle cases run checks/renderer.sh on the real bundle, and checks/renderer.sh
# refuses to launch while an instance is running. "Launch the built bundle" leaves the app running,
# so this step comes before it.
run_step 'Renderer gate suite' 'checks/tests/test_renderer.sh'
run_step 'Read-only, plain folder' 'checks/read-only.sh checks/fixtures/plain'
run_step 'Read-only, repository' 'checks/read-only.sh checks/fixtures/repo'
run_step 'Read-only, submodule' 'checks/read-only.sh checks/fixtures/submodule'
run_step 'Read-only, tree scene' 'checks/read-only.sh checks/fixtures/tree-scene'
run_step 'Read-only, tree scene, killed' 'checks/read-only.sh --kill checks/fixtures/tree-scene'
# The scene comes before its read-only walk: the walk's fixture is the scene's final state, which the
# scene asserts, so a scene that fails names the defect before a walk reports a fixture it never
# produced.
run_step 'Displayed-file scene' 'cargo test --locked -p ka-reader-bridge --test open_file_scene'
run_step 'Read-only, displayed-file scene' 'checks/read-only.sh checks/fixtures/open-file-scene'
run_step 'Read-only suite' 'checks/tests/test_read_only.sh'
run_step 'No-network dependency list' 'checks/no-network.sh'
run_step 'No-network suite' 'checks/tests/test_no_network.sh'
# The notices block comes after "Build the workspace": checks/notices.sh runs `cargo tree` offline,
# which reads the crate sources that step's build fetched, and a fresh checkout does not have them
# before it. "Notices check" runs the check itself, and it comes before "Notices check suite", so a
# miss on the tree is named by the check's own step, as with "Strings check". Both come before
# "Launch the built bundle", with "Own state" staying last. Their place after "No-network suite" is a
# preference: a new dependency is named by the allowlist step before its notice is asked for.
run_step 'Notices check' 'checks/notices.sh'
run_step 'Notices check suite' 'checks/tests/test_notices.sh'
run_step 'Offline page, repository' 'checks/offline-page.sh checks/fixtures/repo'
run_step 'Offline page suite' 'checks/tests/test_offline_page.sh'
# "Strings check" runs the lint itself, and it comes before "Strings check suite". The suite's
# cases run the real lint over a copy of this tree's own catalogue, so a banned word in a string
# literal turns the suite red too. Placed after the suite, this step would never be the one that
# names the hit.
run_step 'Strings check' 'checks/strings.sh'
run_step 'Strings check suite' 'checks/tests/test_strings.sh'
run_step 'Strings check step suite' 'checks/tests/test_strings_step.sh'
# The direct README check names a document finding before its suite. Keeping the document checks
# together is a grouping preference; neither step supplies a build dependency for the release block.
run_step 'README check' 'checks/readme.sh'
run_step 'README check suite' 'checks/tests/test_readme.sh'
run_step 'Git beta catalogue check' 'checks/git-beta.sh'
run_step 'Git beta catalogue check suite' 'checks/tests/test_git_beta.sh'
# The release block: the shape check of .github/workflows/release.yml and the suites of the four
# release scripts it names. The block reads the bundle "Build KA-Reader.app" wrote, so it comes
# after that step. It launches nothing and leaves the bundle as it is, so it comes before "Launch
# the built bundle". The shape check comes before its suite, so a break in the tree's workflow is
# named by the check's own step, as with "Strings check".
run_step 'Release workflow shape' 'checks/release-shape.sh .github/workflows/release.yml'
run_step 'Release workflow shape suite' 'checks/tests/test_release_shape.sh'
run_step 'Release version suite' 'checks/tests/test_release_version.sh'
run_step 'Release image suite' 'checks/tests/test_release_pack.sh'
run_step 'Release checksum suite' 'checks/tests/test_release_sums.sh'
run_step 'Release absent suite' 'checks/tests/test_release_absent.sh'
# "README picture check suite" reads no bundle and launches nothing, so it comes before "Launch the
# built bundle". Its place after "Release absent suite" is a preference. It cannot join the document
# checks above: checks/tests/test_readme.sh and checks/tests/test_git_beta.sh hold "Strings check
# step suite", the two README steps, the two Git beta steps and "Release workflow shape" as one run
# with no step between them. The check runs first, so a stale or missing picture is named by its own
# step, as with "Strings check".
run_step 'README picture check' 'checks/readme-picture.sh'
run_step 'README picture check suite' 'checks/tests/test_readme_picture.sh'
# "README badge check" and "README badge check suite" read no bundle and launch nothing, so they
# come before "Launch the built bundle". Their place beside the README picture steps is a
# preference. They cannot join the document checks above, for the reason the comment above
# "README picture check" gives. The check runs first, so a release badge left at an old version is
# named by its own step, as with "Strings check".
run_step 'README badge check' 'checks/readme-badge.sh'
run_step 'README badge check suite' 'checks/tests/test_readme_badge.sh'
run_step 'Own state suite' 'checks/tests/test_own_state.sh'
# "VM refusal suite", "Launch step suite", "Own state step suite", "Tree scene helper suite",
# "Git beta scene helper suite", "Git beta walk suite" and "README picture capture suite" launch
# nothing, so they run before the real launch below. Each helper's suite holds a script that
# launches the bundle and so refuses off a macOS VM (checks/tree-scene.sh, checks/git-beta-scene.sh,
# and checks/readme-capture.sh, a person's tool that no step runs), on stand-ins for `open`, `ps` and
# `kill`; the walk's suite holds the host script that starts the guest (checks/git-beta-walk.sh), on
# stand-ins for `tart`. They come after the other launch-step suites and never after the real launch.
run_step 'VM refusal suite' 'checks/tests/test_vm_refusal.sh'
run_step 'Launch step suite' 'checks/tests/test_launch.sh'
run_step 'Own state step suite' 'checks/tests/test_own_state_step.sh'
run_step 'Tree scene helper suite' 'checks/tests/test_tree_scene.sh'
run_step 'Git beta scene helper suite' 'checks/tests/test_git_beta_scene.sh'
run_step 'Git beta walk suite' 'checks/tests/test_git_beta_walk.sh'
run_step 'README picture capture suite' 'checks/tests/test_readme_capture.sh'
# The app's own log is written by a launch. Steps above this one launch the product, and each may
# already have left the log behind: "Bundle probe", "Bundle probe suite", "Renderer gate" and
# "Renderer gate suite". "Own state", the step that runs checks/own-state.sh against this machine's
# own home and the app's real log, comes after this step and never before it.
# Reading the app's container can wait on an operating-system consent prompt, so checks/launch.sh
# holds the watchdog: it looks for the log in a child and counts a fixed number of ticks, and names
# what it was reading when they run out. No timer is set on this step here: a timer around it would
# stop the step without saying what it was reading.
run_step 'Launch the built bundle' 'checks/launch.sh'
# Last: it reads what "Launch the built bundle" left behind. checks/own-state-step.sh runs
# checks/own-state.sh with the same bounded wait.
run_step 'Own state' 'checks/own-state-step.sh'
