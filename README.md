# Chemical Insights API SDK Plugin

A plugin whose skills teach a coding agent to install and use the APIMatic-generated **Chemical Insights API SDK**, in C#/.NET, Java, Python, R, TypeScript. Every SDK fact the skills state is grounded in the SDK's own source and generated documentation, not in what a model remembers about this API.

## What's inside

One skill set per language. The entry point is that language's getting-started skill, which carries what is specific to this SDK; the rest are API-agnostic and describe how to use any SDK the same generator produces.

| Language | Skill prefix | Skills |
| --- | --- | --- |
| C#/.NET | `dotnet-` | `dotnet-authentication`, `dotnet-calling-endpoints`, `dotnet-client-initialization`, `dotnet-configuration-resilience`, `dotnet-error-handling`, `dotnet-getting-started`, `dotnet-integrate-chemical-insights-api`, `dotnet-models`, `dotnet-testing`, `dotnet-upgrade-chemical-insights-api` |
| Java | `java-` | `java-authentication`, `java-calling-endpoints`, `java-client-initialization`, `java-configuration-resilience`, `java-error-handling`, `java-event-streams`, `java-file-handling`, `java-getting-started`, `java-integrate-chemical-insights-api`, `java-models`, `java-testing`, `java-upgrade-chemical-insights-api` |
| Python | `python-` | `python-authentication`, `python-calling-endpoints`, `python-client-initialization`, `python-configuration-resilience`, `python-error-handling`, `python-event-streams`, `python-file-handling`, `python-getting-started`, `python-integrate-chemical-insights-api`, `python-models`, `python-testing`, `python-upgrade-chemical-insights-api` |
| R | `r-` | `r-authentication`, `r-calling-endpoints`, `r-client-initialization`, `r-configuration-resilience`, `r-error-handling`, `r-file-handling`, `r-getting-started`, `r-integrate-chemical-insights-api`, `r-models`, `r-testing`, `r-upgrade-chemical-insights-api` |
| TypeScript | `typescript-` | `typescript-authentication`, `typescript-calling-endpoints`, `typescript-client-initialization`, `typescript-configuration-resilience`, `typescript-error-handling`, `typescript-event-streams`, `typescript-getting-started`, `typescript-integrate-chemical-insights-api`, `typescript-models`, `typescript-testing`, `typescript-upgrade-chemical-insights-api` |

### About the R skills

APIMatic does not generate R. The R SDK (`sdk/r/`, package `chemicalinsights`) is built with the open-source OpenAPI Generator and patched for its bugs, and its skills (`skills/r/`) are written by hand in the same layout as the generated ones: a getting-started lookup layer, an integrate workflow that uses the same planner, and companion skills. Its SDK map (`sdk/r/sdk-map.md`, `sdk/r/map/operations/`) is generated from the package source, and every behaviour the skills state was checked against the installed package. The R SDK differs from the others — R6 classes, conditions instead of typed errors, no default retries — so its skills never borrow facts from another language's.

## Agents

| Agent | What it does |
| --- | --- |
| `chemical-insights-api-planner` | Writes `chemical-insights-api-plan.md`, the plan and its contract sheet, before any project code is written, and revises it in place. `dotnet-integrate-chemical-insights-api`, `typescript-integrate-chemical-insights-api`, `python-integrate-chemical-insights-api`, `java-integrate-chemical-insights-api` and `r-integrate-chemical-insights-api` each start it once the SDK is installed or its source reached, on the main agent's own model. |

How each host gets it:

- **Claude Code** loads it from `scoped/agents/` with the plugin and lists it as `chemical-insights-api:chemical-insights-api-planner`. Its file sets `model: inherit`, so it runs on the main agent's model.
- **Where no subagent tool lists it** (a host that doesn't load a plugin's agents, or subagents turned off), the main agent says so in one line and writes the plan itself before any code.

## Install

This plugin was **generated for you, not published to a shared plugin marketplace** — so you install it from a local path rather than by name. Point your coding agent at the directory holding this plugin, then install it:

```
/plugin marketplace add <path to the directory containing this plugin>
/plugin install chemical-insights-api
```

In Codex the same two steps are CLI commands:

```
codex plugin marketplace add <path to the directory containing this plugin>
codex plugin add chemical-insights-api@<marketplace>
```

`<marketplace>` is the name the directory you just added registers under — `codex plugin marketplace list` prints it.

Once your team publishes it to a plugin marketplace, add that marketplace in place of the local path and install `chemical-insights-api` from it by name.

Then ask a usage question (e.g. *"how do I authenticate this SDK with an API key?"*) to trigger the relevant skill.

