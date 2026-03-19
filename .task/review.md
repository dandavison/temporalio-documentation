# Review: dotnet-standalone-activities branch

## Is this the right move?

Yes. Go and Python standalone activity docs already exist. Adding .NET is the obvious next step to
complete SDK coverage for this feature. No concerns about the change being wrong in principle.

## Prior art

The author is clearly aware of the prior art — the Go doc (`docs/develop/go/standalone-activities.mdx`)
and Python doc (`docs/develop/python/standalone-activities.mdx`). The .NET doc follows the Python doc's
structure very closely (both share the async/await paradigm), which is appropriate. Sections, ordering,
phrasing of explanatory text, and even the Temporal Cloud connection section are nearly 1:1 with the
Python version. This is the right approach for consistency across SDK docs.

The Go doc was also lightly cleaned up (project structure section moved to the correct position,
sample link text made consistent). Good housekeeping.

No unjustified departures from established patterns.

## Process

### What was done

- New `.NET` standalone activities doc following the established Go/Python template
- Sidebar entry added in `sidebars.js`
- Index page updated with links to the new doc
- Go doc received minor cleanup
- `snipsync.config.yaml` updated to include `temporalio/features` repo
- `.gitignore` updated to exclude `.claude/*`

### What could be stronger

**1. No evidence of verification that the code samples compile or run.**

The doc references a sample project at
`https://github.com/temporalio/samples-dotnet/tree/main/src/StandaloneActivity` and claims the code
is from that sample. The ideal process would be: clone the samples repo, run the sample, and confirm
the code in the doc matches the actual sample. There's no sign this was done. The code *looks*
correct for the .NET SDK API surface, but documentation code samples that drift from the actual
sample repo are a recurring source of bugs.

**2. Unrelated changes included in branch.**

The branch includes changes to `snipsync.config.yaml` (adding `temporalio/features`) and `.gitignore`
(adding `.claude/*`). These are unrelated to the .NET standalone activities doc and should be in
separate commits or PRs. They add noise to the review.

**3. The branch needs rebasing.**

The branch is based on commit `201100d50` (old main) but origin/main has advanced significantly.
Before merging, the branch should be rebased onto current main. The 4 intermediate commits
(`62e2a7531`, `b2fd68191`, `d36712546`, `27a11e6cf`) are already on origin/main, so a rebase would
leave only the 2 new commits.

## Code quality

### Correctness issues

**Trailing whitespace on line 369.** The source link for `Program.cs` in the "Count Standalone
Activities" section has a trailing space:
```
[src/StandaloneActivity/Program.cs](...) ←trailing space here
```

### Consistency with prior art

The .NET doc is well-aligned with Go and Python. A few minor observations:

- **Section naming**: Python uses "Write an Activity Function" while .NET uses "Define your Activity"
  (matching Go). This is fine — it matches the Go convention and is arguably clearer.

- **TOC completeness**: The .NET and Go docs include "Define your Activity" in the TOC; Python
  doesn't list its equivalent. Minor inconsistency across SDKs but not introduced by this PR.

- **`ExecuteActivityAsync` API link** points to `ITemporalClientExtensions` while `StartActivityAsync`
  points to `ITemporalClient`. Both are plausible (execute is likely an extension method wrapping
  start + get result), but worth confirming these are the right API doc pages.

- **`GetActivityHandle` signature**: The doc shows
  `client.GetActivityHandle("my-activity-id", runId: "the-run-id")`. The Go doc requires both
  `ActivityID` and `RunID`. The Python doc uses keyword args. The .NET version uses a named parameter
  for `runId` which looks idiomatic. Worth confirming this matches the actual SDK API.

### Structure and readability

The doc is well-structured, readable, and appropriately concise. The progression from "get started"
through "execute" to "list/count" is logical and matches the other SDK docs.

The "Execute" section nicely shows both the lambda (type-safe) and string-based invocation patterns,
which is a .NET-specific concern handled well.

### What's missing

The Python doc includes `count_activities` response group iteration:
```python
for group in resp.groups:
    print(f"Group {group.group_values}: {group.count}")
```

The .NET doc omits this, showing only `resp.Count`. This is probably fine (the groups feature is
secondary), but it's a minor gap if the .NET SDK supports it.

## Summary

This is a solid, well-executed documentation page that follows established patterns. The main
actionable items are:

1. **Fix**: Remove trailing whitespace on line 369
2. **Verify**: Confirm code samples match the actual `samples-dotnet` repo
3. **Verify**: Confirm API doc links (`ITemporalClientExtensions`, `ITemporalClient`,
   `StartActivityOptions`) resolve to the correct pages
4. **Clean up**: Remove unrelated changes (`.gitignore`, `snipsync.config.yaml`) from this PR
5. **Clean up**: Rebase onto current main before merging
