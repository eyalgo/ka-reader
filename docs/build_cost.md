# What building ka-reader cost

ka-reader was built by KensaiApp's roles, each step a Claude Code run. From 2026-10-08 to 2026-12-02 that took **1,143 runs**, **28,622 model requests** and **$2,400.68** of Claude usage. One change, every walk it took counted, typically cost **$23.41**.

Every figure below is what Claude Code reported for each request, never a price worked out from tokens. Runs on Codex, and interactive sessions, are not counted. How each figure is measured is at the end. A step is one of KensaiApp's skills; its [glossary](https://github.com/eyalgo/kensaiapp/blob/main/about/glossary.md) says what each one does. The figures start when telemetry was first received for this project; work done before 2026-10-08 is not in them.

## Cost by model and effort

| model · effort | runs | entry | peak, median | peak, max | requests/run | minutes/run | $/run | $ total | cache hit |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| claude-opus-5-5 · high | 317 | 24,507 | 155,374 | 412,632 | 35 | 6.1 | $2.91 | $923.73 | 96.6% |
| claude-fable-5-1 · high | 85 | 27,127 | 202,262 | 497,602 | 16 | 9.7 | $7.92 | $672.95 | 90.7% |
| claude-sonnet-5-5 · medium | 552 | 24,716 | 80,812 | 458,543 | 12 | 1.3 | $0.81 | $447.93 | 95.2% |
| claude-opus-5-5 · medium | 108 | 26,600 | 124,570 | 215,747 | 26 | 2.8 | $1.85 | $200.32 | 96.0% |
| claude-fable-5-1 · medium | 38 | 25,064 | 123,474 | 215,738 | 14 | 4.5 | $3.58 | $136.00 | 89.1% |
| claude-sonnet-5-5 · low | 27 | 23,815 | 52,432 | 60,867 | 9 | 0.7 | $0.27 | $7.23 | 89.2% |
| claude-sonnet-5-5 · high | 5 | 24,773 | 171,146 | 200,253 | 25 | 5.3 | $1.29 | $6.46 | 94.7% |
| claude-opus-5-5 · default | 4 | 24,530 | 98,991 | 105,172 | 14 | 1.5 | $1.10 | $4.41 | 90.4% |
| qwen3-coder:30b · default | 2 | 6,180 | 34,854 | 41,847 | 40 | 3.3 | $0.77 | $1.54 | 96.9% |
| claude-haiku-5-5 · low | 3 | 24,820 | 48,492 | 77,829 | 12 | 0.7 | $0.02 | $0.06 | 89.6% |
| claude-haiku-5-5 · medium | 2 | 25,821 | 66,704 | 69,138 | 16 | 1.1 | $0.02 | $0.05 | 91.8% |

## Context: where each run starts and how large it grows

A run starts with its instructions and the files it is handed (*entry*). Each request then carries the whole conversation so far, so the context grows until the run ends (*peak*). The line is the 250,000-token cap the change chain sets on a developer run; it takes effect only once the task in progress finishes, so a run can pass it.

```mermaid
xychart-beta
    title "Peak context per run, median, by step"
    x-axis ["product-sdd", "companion-self-answer (SDD)", "implementation", "code-integrity", "specs", "security", "shukuba-refine", "design", "product-architecture", "companion-self-answer (architecture)", "audit", "content"]
    y-axis "tokens" 0 --> 275000
    bar [229162, 186298, 249254, 203996, 175372, 123474, 152107, 239119, 136047, 127842, 66040, 165514]
    line [250000, 250000, 250000, 250000, 250000, 250000, 250000, 250000, 250000, 250000, 250000, 250000]
```

| step | runs | entry | peak, median | peak, max | over the cap | requests/run | minutes/run | $/run | $ total | cache hit |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| product-sdd | 43 | 27,403 | 229,162 | 497,602 | 18 | 17 | 11.1 | $9.08 | $390.43 | 90.8% |
| companion-self-answer (SDD) | 42 | 27,126 | 186,298 | 342,688 | 8 | 16 | 8.5 | $6.73 | $282.53 | 90.6% |
| development-implementation | 123 | 25,061 | 249,254 | 458,543 | 61 | 41 | 32.6 | $2.03 | $249.30 | 97.0% |
| development-code-integrity | 56 | 25,078 | 203,996 | 367,577 | 17 | 47 | 52.1 | $4.12 | $230.93 | 97.1% |
| development-specs | 59 | 23,778 | 175,372 | 268,531 | 3 | 49 | 9.4 | $3.29 | $193.87 | 97.1% |
| development-security | 38 | 25,064 | 123,474 | 215,738 | 0 | 14 | 4.5 | $3.58 | $136.00 | 89.1% |
| shukuba-refine | 51 | 27,233 | 152,107 | 215,747 | 0 | 40 | 5.1 | $2.60 | $132.44 | 96.8% |
| development-design | 29 | 23,995 | 239,119 | 412,632 | 9 | 51 | 10.6 | $4.40 | $127.72 | 97.0% |
| product-architecture | 54 | 24,736 | 136,047 | 229,117 | 0 | 33 | 4.5 | $2.19 | $118.37 | 96.3% |
| companion-self-answer (architecture) | 52 | 24,803 | 127,842 | 212,966 | 0 | 28 | 3.9 | $2.09 | $108.56 | 95.7% |
| development-audit | 218 | 24,199 | 66,040 | 185,876 | 0 | 11 | 1.1 | $0.39 | $84.19 | 89.0% |
| development-content | 25 | 23,881 | 165,514 | 231,498 | 0 | 25 | 5.6 | $2.42 | $60.53 | 94.3% |
| development-plan | 44 | 24,359 | 124,825 | 281,823 | 1 | 18 | 2.7 | $0.96 | $42.20 | 93.0% |
| changelog-line | 38 | 23,903 | 79,328 | 97,394 | 0 | 16 | 1.6 | $0.95 | $36.21 | 92.4% |
| tobiishi-open | 59 | 27,149 | 77,902 | 119,680 | 0 | 11 | 0.9 | $0.52 | $30.58 | 90.2% |
| tobiishi-seal | 54 | 27,179 | 95,504 | 135,034 | 0 | 12 | 1.2 | $0.52 | $27.87 | 89.7% |
| nemawashi-refine | 9 | 26,937 | 139,937 | 188,748 | 0 | 30 | 3.8 | $2.23 | $20.08 | 96.1% |
| product-fdr | 6 | 26,132 | 149,530 | 292,176 | 1 | 32 | 4.1 | $2.70 | $16.21 | 96.5% |
| change-blind-review | 6 | 25,658 | 118,238 | 136,825 | 0 | 22 | 4.0 | $1.66 | $9.97 | 93.4% |
| companion-self-answer (FDR) | 4 | 24,302 | 171,854 | 226,502 | 0 | 29 | 3.8 | $2.46 | $9.84 | 95.3% |
| shukuba-open | 23 | 26,481 | 61,534 | 91,762 | 0 | 11 | 0.8 | $0.33 | $7.61 | 89.1% |
| shukuba-retire | 26 | 23,872 | 53,272 | 60,867 | 0 | 10 | 0.7 | $0.28 | $7.29 | 89.6% |
| product-srs | 4 | 27,424 | 116,294 | 165,242 | 0 | 27 | 2.7 | $1.73 | $6.91 | 95.3% |
| product-prd | 4 | 27,326 | 126,732 | 138,889 | 0 | 24 | 4.1 | $1.69 | $6.74 | 94.6% |
| companion-self-answer (CONTENT) | 5 | 24,773 | 171,146 | 200,253 | 0 | 25 | 5.3 | $1.29 | $6.46 | 94.7% |
| companion-self-answer (SRS) | 3 | 27,145 | 142,110 | 174,702 | 0 | 21 | 3.2 | $1.96 | $5.88 | 93.7% |
| companion-self-answer (UXD) | 2 | 27,662 | 181,268 | 208,010 | 0 | 32 | 5.4 | $2.69 | $5.39 | 95.6% |
| product-design | 2 | 27,966 | 145,682 | 173,872 | 0 | 40 | 4.9 | $2.34 | $4.68 | 96.8% |
| product-uxd | 2 | 28,674 | 147,283 | 193,826 | 0 | 33 | 5.0 | $2.30 | $4.59 | 96.4% |
| seeds-from-product-docs | 5 | 25,335 | 130,106 | 158,433 | 0 | 22 | 2.0 | $0.87 | $4.34 | 93.7% |
| stations-from-seed | 10 | 26,464 | 75,160 | 133,748 | 0 | 11 | 0.9 | $0.41 | $4.06 | 89.8% |
| companion-self-answer (PRD) | 3 | 27,148 | 113,497 | 118,937 | 0 | 17 | 1.9 | $1.33 | $3.98 | 93.1% |
| readme-status | 12 | 22,789 | 56,790 | 97,581 | 0 | 9 | 0.6 | $0.32 | $3.86 | 87.7% |
| product-card | 3 | 24,294 | 100,834 | 105,172 | 0 | 14 | 1.7 | $1.17 | $3.52 | 90.6% |
| nemawashi-pick | 8 | 26,420 | 53,936 | 85,709 | 0 | 10 | 0.7 | $0.40 | $3.18 | 89.9% |
| companion-self-answer (DESIGN) | 2 | 27,134 | 133,592 | 164,645 | 0 | 16 | 1.9 | $1.52 | $3.04 | 91.6% |
| product-content | 5 | 25,738 | 92,645 | 133,811 | 0 | 14 | 1.3 | $0.56 | $2.81 | 91.7% |
| companion-self-answer (fdr) | 1 | 24,817 | 171,805 | 171,805 | 0 | 31 | 4.8 | $2.58 | $2.58 | 95.7% |
| first-what-left | 1 | 25,594 | 143,209 | 143,209 | 0 | 37 | 6.3 | $2.02 | $2.02 | 95.8% |
| red-behaviour | 2 | 24,197 | 80,009 | 96,405 | 0 | 14 | 2.0 | $0.96 | $1.92 | 90.8% |
| nemawashi-unpick | 1 | 25,929 | 89,288 | 89,288 | 0 | 11 | 0.7 | $0.89 | $0.89 | 89.4% |
| seed-pick | 2 | 27,158 | 62,305 | 68,223 | 0 | 10 | 0.6 | $0.31 | $0.61 | 89.2% |
| nemawashi-retire | 5 | 23,719 | 47,487 | 77,829 | 0 | 11 | 0.7 | $0.09 | $0.46 | 88.4% |
| dependency-repair | 2 | 25,821 | 66,704 | 69,138 | 0 | 16 | 1.1 | $0.02 | $0.05 | 91.8% |

## Writing the product's documents

Before any change, KensaiApp's definition roles write the product down, document by document. Each document's run parks what it cannot settle in a companion file of open questions, and a later run answers them and writes the document again. Writing the documents cost **$977.92** in all.

| document | runs | writing | answering its questions | total |
|---|--:|--:|--:|--:|
| SDD | 85 | $390.43 | $282.53 | $672.95 |
| architecture | 106 | $118.37 | $108.56 | $226.93 |
| FDR | 10 | $16.21 | $9.84 | $26.05 |
| SRS | 7 | $6.91 | $5.88 | $12.80 |
| PRD | 7 | $6.74 | $3.98 | $10.72 |
| CONTENT | 10 | $2.81 | $6.46 | $9.27 |
| DESIGN | 4 | $4.68 | $3.04 | $7.71 |
| UXD | 2 | $0.00 | $5.39 | $5.39 |
| project card | 3 | $3.52 | $0.00 | $3.52 |
| fdr | 1 | $0.00 | $2.58 | $2.58 |

## What a change costs

47 changes were walked to their seal. A change typically cost **$23.41**, the highest $69.85, $1,339.51 in all. 18 of them halted and were resumed, so their cost spans more than one walk; each change is counted whole. 2 more were not sealed when the data ends, dropped or still being walked, and are left out.

```mermaid
xychart-beta
    title "Cost of each sealed change, in the order they were opened, USD"
    x-axis ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47"]
    y-axis "USD" 0 --> 76
    bar [6.53, 11.42, 10.5, 15.38, 16.89, 17.56, 15.09, 26.3, 20.27, 17.68, 22.56, 13.18, 18.49, 16.09, 23.41, 16.05, 15.86, 49.74, 59.33, 50.96, 27.91, 39.34, 31.81, 45.97, 39.67, 32.61, 20.49, 35.15, 32.75, 24.96, 32.65, 22.83, 20.34, 21.29, 36.35, 46.32, 40.68, 22.62, 35.46, 69.85, 26.84, 54.77, 36.1, 21.87, 22.22, 21.91, 33.46]
```

## What a walk costs

A walk is one launch of a chain, and every run it started: *walk* carries a change from its station to its seal and the review after it, *change* carries a change toward its seal (the older chain), *product* and *agari* write the product's documents, *build-idea* moves the journey between changes.

| chain | walks | median | highest | total |
|---|--:|--:|--:|--:|
| walk | 55 | $20.24 | $59.33 | $1,009.51 |
| product | 53 | $17.10 | $67.08 | $963.05 |
| change | 31 | $10.26 | $26.30 | $332.50 |
| (none) | 1 | $56.27 | $56.27 | $56.27 |
| build-idea | 15 | $0.85 | $4.99 | $26.06 |
| development | 3 | $4.72 | $5.77 | $13.30 |

## The most expensive runs

| started (UTC) | step | model · effort | cost | requests | peak | minutes |
|---|---|---|--:|--:|--:|--:|
| 2026-12-02 13:48 | product-sdd | claude-fable-5-1 · high | $27.25 | 55 | 344,538 | 57 |
| 2026-11-24 15:34 | product-sdd | claude-fable-5-1 · high | $22.39 | 26 | 453,345 | 43 |
| 2026-11-18 21:38 | product-sdd | claude-fable-5-1 · high | $18.86 | 20 | 497,602 | 39 |
| 2026-11-06 16:19 | companion-self-answer (SDD) | claude-fable-5-1 · high | $17.78 | 49 | 207,994 | 24 |
| 2026-11-10 22:15 | product-sdd | claude-fable-5-1 · high | $16.92 | 23 | 399,711 | 35 |

## Cost by week

```mermaid
xychart-beta
    title "Claude cost by week, USD"
    x-axis ["2026-W41", "2026-W42", "2026-W43", "2026-W44", "2026-W45", "2026-W46", "2026-W47", "2026-W48", "2026-W49"]
    y-axis "USD" 0 --> 807
    bar [12.86, 298.2, 210.58, 131.38, 733.64, 503.94, 210.48, 162.82, 136.79]
```

## How it was measured

- Source: the OpenTelemetry events Claude Code sent while the runs worked, received by ka-telemetry, keeping the runs labelled `kensai.instance=kensaiapp-opensource` and `kensai.project=ka-reader`.
- A run is one `kensai.run_id`. Only `claude_code.api_request` events of the main agent count; helper calls inside a run, such as a web search or fetch, are left out.
- A request's context is its input + cache-read + cache-write tokens. *Entry* is a run's first request's context, *peak* its largest.
- *Cost* is the `cost_usd` Claude Code reported. *$/run* is the average, so runs × $/run is the total. *Cache hit* is cache-read tokens over all input tokens.
- *Minutes* run from a run's first request to its last. A walk is every run sharing one `kensai.walk_id`.
- A change is the walks of the walk, change and development chains from one walk that opens it and writes its spec to the next, in start order; a project walks one change at a time. A walk that only opened a change counts toward the change after it. A change counts once a walk sealed it.
- A run started by a launcher arm rather than a skill, such as the self-answer of a document's open questions, is named by that arm and the document.
- Generated 2026-12-02 from data up to 2026-12-02 14:53 UTC.
