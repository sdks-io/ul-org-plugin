---
name: "r-integrate-chemical-insights-api"
description: "MANDATORY FIRST STEP for Chemical Insights API R SDK work in an R project, script, R Markdown/Quarto document, Shiny app or package (R only, never another language): load before writing R code to integrate Chemical Insights API — chemical search, hazard, exposure and toxicokinetic data; to upgrade existing code to a new Chemical Insights API R SDK version; or when a Chemical Insights API R SDK call errors or behaves unexpectedly. Holds the plan-first workflow: the plan file, the contract sheet and its no-edits gate, and which r-* companion skills to load."
---

# Chemical Insights API R SDK — Integration workflow (lookup layer + contract sheet)

`r-getting-started` is your **lookup layer**; the `r-*` companions are the *usage* skills that Step 1c makes mandatory.

## Your lookup layer

- **`r-getting-started`** is the entry point for every SDK need: the package's identity (name, version, real R floor, install from source), the wrapper and its API classes, servers and `base_path`, the auth pattern, and a **file table** naming the one file that owns each kind of fact. Load it first, always.
- **The SDK map** (`sdk-map.md` and `map/operations/`, at the package root `sdk/r/`) is yours to open and read: `sdk-map.md` once, then the one page your operations live on.
- **The installed package is the ground truth; the file table is only the locator.** Confirm the package loads, with the check in `r-getting-started`, before you rely on a lookup; **if it is not installed, install it first**. Until then mark the fact `UNVERIFIED`, say what would settle it, and do not fill the hole from memory. (The package is not on CRAN — it ships inside this plugin, at `sdk/r/`, and installs from there.)
- **Write a contract sheet with no open lookups** before you implement — every in-scope operation in one pass, against the checklist that ends `r-getting-started`.

**Scope:** the Chemical Insights API **R SDK** (package `chemicalinsights`) in **R code only** — scripts, packages, R Markdown and Quarto documents, Shiny apps, `targets` pipelines.

## The planner agent

`chemical-insights-api-planner` ships with this plugin. It writes `chemical-insights-api-plan.md` — the plan and its contract sheet — and revises it in place; it writes no project code. Start it the first of these ways your host allows:

1. **Your subagent tool lists it.** Some hosts list a plugin's agents under the plugin's name, as `chemical-insights-api:chemical-insights-api-planner`; start it by whichever of the two names your subagent tool lists.
2. **It isn't listed, or you can't start a subagent.** Tell the user in one line that you are writing the plan yourself, then do so as *Step 1* describes. Don't stop to ask.

However you start it:

- **Start it on the same model you are running on.** If your subagent tool takes a model, pass your own model; if it has no model option, leave its default. Tell the user in one line which model you started it on.
- **Start it once per integration.** A plan revision is a follow-up message to that same agent; re-start it, carrying the clarification and the plan path, only where your host cannot message it. Never start a second one for the same integration.

## Workflow

**If the task upgrades existing code to a new SDK version**, load `r-upgrade-chemical-insights-api` before you edit anything and follow it.

**If the user opens with a reported SDK error or unexpected Chemical Insights API behaviour** (not new feature work), skip the plan-first flow: load `r-getting-started` and `r-error-handling`, look the failing operation up on the map and in the file the table names, and fix from what you find. `"Failed to deserialize response"` on a 2xx is the commonest report — `r-error-handling` covers it. Otherwise, for implementation work:

### Step 1 — Plan first (always, for any implementation work)

Your FIRST action, once the SDK is installed and you have reached its source (both prerequisites below), is to start **`chemical-insights-api-planner`**, as *The planner agent* says, once, with the user's full request — all features in scope; one plan covers the whole implementation — and the name of this skill, `r-integrate-chemical-insights-api`. Dictate in its task the absolute project root, the absolute path of the SDK source you reached (`<plugin-root>/sdk/r`) — it reads the map there rather than reaching its own — and the absolute path it must write to — `<project root>/chemical-insights-api-plan.md`. It loads `r-getting-started`, writes the plan and its contract sheet as this step and *Step 1c* describe, and returns the file's path.

**If you couldn't start the planner** (case 2 in *The planner agent*), load `r-getting-started`, work through the request yourself, and write the file at that path.

**Do these two read-only prerequisites before you install the SDK — the install changes the library they read:**

- **establish the toolchain**: which R the project runs on (`R --version` — the SDK needs R ≥ 4.1 through `httr2`), whether it uses `renv` (an `renv.lock` at the root) or a package `DESCRIPTION` of its own, whether `chemicalinsights` is already installed and at what version, and the exact commands that run its checks — `testthat::test_dir("tests/testthat")`, `devtools::test()`, `R CMD check`, `lintr::lint_dir()`, `quarto render`, whatever it has;
- a baseline run of those checks on the UNTOUCHED tree, so later failures are attributable to your changes.

**Then install the SDK and reach its source, before you start the planner** (both per `r-getting-started`).

**Do the rest while the planner works — they need no SDK knowledge and touch no project file:**

- the repo survey (read-only): how the project is laid out (scripts, an R package with `R/` and `NAMESPACE`, a Shiny app, a `targets` pipeline, `.Rmd`/`.qmd` documents), how it handles configuration and secrets (`.Renviron`, `config::get()`, environment variables), whether it works in base R, the tidyverse or `data.table` — capture each convention as *pattern + the ONE exemplar file path to imitate*, not inline snippets;
- credentials/environment verification — `Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")` (or the project's name for it) is set where the code runs, and which `base_path` it will call, since leaving it out is silent and means production;
- setting up your task tracking.

**HARD GATE — no project-file creation or edits until** the planner has returned, `chemical-insights-api-plan.md` exists at the project root (check it — a helper can misreport where it saved), its contract sheet has **no open lookups**, and you have read it. If you wrote the plan yourself, the gate is the same without the return.

**What the gate does not cover:** installing `chemicalinsights` and its dependencies into the project's library, and the files those writes produce (an `renv/library/` entry, the `renv.lock` update `renv::snapshot()` makes) are **prerequisites, not project-file edits**. Nothing you author by hand may change.

**One read-only prerequisite waits for the signatures: a smoke of each in-scope operation against the real key**, run from a scratch script outside the project, once you have read the sheet and before your first project edit. Call each operation with the arguments the sheet records and check three things: the status, that the result decodes (an operation the map marks `parses` can still abort with `"Failed to deserialize response"` on a value the model's checks reject — record it, switch the row to `.parse = FALSE`), and the fields the code will read are present — for a `oneOf` operation, on `$actual_instance`, which `$actual_type` names (`r-models`). A plan- or entitlement-gated operation answers `403` here. Send each finding to the SAME planner as a revision and implement from its reply; if you wrote the plan yourself, revise the sheet in place. Skip only operations that change data (`sdk-map.md`, *Calls that change data*) — never smoke `POST /apikey/request`: it files a real request with the API's owners.

**DUPLICATE CLAIMS** — one row per write a caller can trigger twice; `none` if the task has no such write (`r-configuration-resilience`, *The same operation arriving twice*). This API's writes are the API-key request and the UI-config writes; most integrations only read.

| Write | Where the claim is stored | What rejects the second one | Where that rejection is caught | Where in the code |
| --- | --- | --- | --- | --- |

Every row follows one order: **claim → SDK call → record the result**. The claim is a write of its own, made before the SDK call, in a store this application owns; a read before the write is not a refusal. If the code has nowhere to keep a claim that outlives the R session, that is a Blocker in the plan's **Assumptions & Blockers**, not a row. Write `TBD` in **Where in the code** while you plan; replace each with the two functions, claim then SDK call, once the code runs.

### Step 1c — Required reading (do this before you write any code)

End the contract sheet with a **REQUIRED READING** block whose rows carry inline `MUST load <skill>` pointers. **Load every `r-*` skill the sheet names, now, before you start implementing** — not lazily at the step that needs it.

**A fixed floor applies regardless of what the sheet says**: `r-error-handling` always (every integration writes an error boundary); `r-client-initialization` before the client is constructed; `r-models` before the first response field is read (decode status and wire names decide whether the code works at all); `r-testing` before the first test file you create or edit, *including* a throwaway script that fakes the API.

Before implementing, check the plan's **Assumptions & Blockers** section:

- Blocker or major assumption → surface it to the user in plain language, get their answer, and send it to the SAME planner as a follow-up message. It revises `chemical-insights-api-plan.md` in place and replies with the changed rows verbatim: work from that reply. If you wrote the plan yourself, revise it in place.
- Minor assumptions only → proceed.

### Step 2 — Implement from the contract sheet

1. Read `chemical-insights-api-plan.md` once. Treat its contracts as authoritative. When a lookup revises a row, update the file so the sheet and the code never disagree.
2. **Build one client and one wrapper, once**, where the project keeps shared state (`r-client-initialization`), and pass them to the functions that call the API.
3. **Pick the decode mode per operation, at write time:** the sheet's `parses` rows read R6 models; its `unparseable` rows pass `.parse = FALSE` and read JSON text. Where the code wants a data frame anyway, `.parse = FALSE` + `jsonlite::fromJSON()` is the shorter path for any operation (`r-models`).
4. Implement in the project's own conventions, in line with the companion that governs each step. Take every contract *fact* from the sheet or a fresh lookup.
5. After every change: run the project's checks. R has no type checker, so **run each new call once for real** (from a scratch script, against the server the sheet names) before you build on its result — a misspelled field name returns `NULL` silently rather than failing. Where the project is a package, run `R CMD check` (or `devtools::check()`) as well.
6. **Any error involving an SDK name** — `attempt to apply non-function` (an operation or class name that does not exist), `unused argument`, `could not find function` — → go back to `r-getting-started`'s file table and read the one file that owns the fact. Do not attempt more than one self-fix before doing that lookup.
7. Once the code is complete, open each function the **DUPLICATE CLAIMS** rows name and confirm it runs when that write runs.
8. Run the project's tests; verify the integration end to end the way the task demands. Say whether you turned retries on and why. To see what went on the wire, run a call once under `httr2::with_verbosity(..., verbosity = 1)` (`r-configuration-resilience`).

### Step 3 — Answering pure questions

A standalone Chemical Insights API R question with no code change: look it up in `r-getting-started`, on the map and in the file its table names, then give the grounded answer. Never answer from memory, even for "easy" questions.

## Anti-patterns — never do these

- **Never create or edit a project file while `chemical-insights-api-planner` is running**, and never start a second one for the same integration.
- **Never write a Chemical Insights API/SDK fact from memory** — every operation name, argument, field name and enum value in your code must come from the contract sheet or a lookup.
- **Never borrow from another language's skills.** The R SDK comes from a different generator: no typed error arms, no default retries, no environment variables for credentials, no logging options. A fact from `python-*` or `typescript-*` is wrong here more often than not.
- **Don't web-search Chemical Insights API topics, or OpenAPI Generator's R docs, for an implementation detail** — the generated source in `sdk/r/` is the ground truth, and it is patched; upstream docs describe the unpatched output.
- **Never introspect the SDK at runtime to discover its shape.** `ls(api$chemical_search_api)`, `names(hit)` or `str()` on an R6 object answers what exists, never what the API returns: read the source file or the map instead. (`str()` on data you have already fetched, to check it, is fine.)
- **Never "fix" a decode failure by editing the package.** Use `.parse = FALSE` for that operation and read the JSON; report the operation so the SDK can be patched.
- **Never call `POST /apikey/request` to test anything.** It files a real key request.
