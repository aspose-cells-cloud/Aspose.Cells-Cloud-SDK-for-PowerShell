# Testing Guide

The SDK ships two test suites:

| Suite | Location | Credentials | Network | What it covers |
|-------|----------|-------------|---------|----------------|
| **Unit** | `Tests/` | no | no | JSON serializer, request constructors, `SDKError`, `RichResponse`, client retry + error semantics (mock HTTP server), codegen drift guard |
| **Integration** | `IntegrationTests/` | **yes** | **yes** | every one of the 491 test cases exercising the live Aspose.Cells Cloud API |

Both suites are run with [Pester](https://pester.dev/) 5+.

## 1. Prerequisites

### PowerShell 7+

```powershell
$PSVersionTable.PSVersion    # must be >= 7.0
```

Install on Windows: `winget install Microsoft.PowerShell` · on macOS: `brew install powershell`.

### Pester 5

The `run_tests.ps1` runner auto-installs Pester 5 if missing. Manual install:

```powershell
Install-Module Pester -MinimumVersion 5.0 -MaximumVersion 5.99 -Scope CurrentUser -Force
```

### Aspose Cloud credentials

Three environment variables are read by every generated integration test:

| Variable | Example |
|----------|---------|
| `CellsCloudClientId` | `a73d6131-1f51-4fde-bc2e-bd499ed3fc22` |
| `CellsCloudClientSecret` | `b770daf30685a37aa61c08ddcbf232b2` |
| `CellsCloudApiBaseUrl` | `https://api.aspose.cloud` *(optional, this is the default)* |

There are **three ways** to make them available — pick the one that fits your workflow:

#### (a) In the current shell (quick one-off)

```powershell
$env:CellsCloudClientId     = '<your client id>'
$env:CellsCloudClientSecret = '<your client secret>'
$env:CellsCloudApiBaseUrl   = 'https://api.aspose.cloud'
```

#### (b) Via machine / user environment (persistent)

```powershell
[System.Environment]::SetEnvironmentVariable('CellsCloudClientId', '<id>',  'User')
[System.Environment]::SetEnvironmentVariable('CellsCloudClientSecret', '<secret>', 'User')
[System.Environment]::SetEnvironmentVariable('CellsCloudApiBaseUrl', 'https://api.aspose.cloud', 'User')
# restart the shell (or `refreshenv` on Windows) for them to take effect
```

#### (c) As parameters to `run_tests.ps1` (no env var needed)

```powershell
pwsh -File ./run_tests.ps1 -ClientId <id> -ClientSecret <secret> -BaseUrl https://api.aspose.cloud
```

> **Quick check** — are the credentials set in this shell?
> ```powershell
> "id=$($env:CellsCloudClientId.Length) secret=$($env:CellsCloudClientSecret.Length) url=$env:CellsCloudApiBaseUrl"
> ```
> If `id` or `secret` prints `0`, tests will fail with a token `400` — that is a credential problem, **not** a test bug.

### The module

Integration tests import the module themselves. No manual `Import-Module` is needed when invoking
through `run_tests.ps1`. If running `Invoke-Pester` directly:

```powershell
Import-Module ./AsposeCellsCloud.psd1 -Force
```

Or, for class visibility in scripts (preferred):

```powershell
using module ./AsposeCellsCloud.psd1
```

## 2. Running integration tests

### The canonical runner: `run_tests.ps1`

```powershell
# Full suite
pwsh -File ./run_tests.ps1

# A single controller
pwsh -File ./run_tests.ps1 -TestName 'WorksheetController'

# A single case by exact name
pwsh -File ./run_tests.ps1 -TestName 'PostClearContents'

# Skip rebuilding the module (faster iteration)
pwsh -File ./run_tests.ps1 -TestName 'WorksheetController'
```

The runner does, in order:

1. **Environment check** — PowerShell 7+, Pester 5 availability (auto-installs if `-NoInstall` not set),
   module present (auto-rebuilds if `-Rebuild` passed).
2. **Credential check** — warns if `CellsCloudClientId` / `CellsCloudClientSecret` are empty.
3. **Test execution** via `Invoke-Pester` with the filters you passed.
4. **Report generation** — three formats under `TestReports/`:
   - `test_report_<yyyyMMdd_HHmmss>.json` — machine-readable
   - `test_report_<yyyyMMdd_HHmmss>.md` — GitHub / PR friendly
   - `test_report_<yyyyMMdd_HHmmss>.html` — open in a browser for sortable / searchable view
5. **Exit code** — `0` on success, `1` on any failure, `2` on prerequisite failure (useful in CI).

Switches:

| Switch | Effect |
|--------|--------|
| `-TestName <filter>` | Pester `-FullNameFilter` (substring match on Describe/It name) |
| `-Tag <tag>` | Pester `-TagFilter` |
| `-ReportFormat Html\|Markdown\|Json\|All` | default `All` |
| `-Output None\|Normal\|Detailed\|Diagnostic` | default `Detailed` |
| `-NoInstall` | don't auto-install Pester |
| `-Rebuild` | run `build_module.ps1` first |
| `-PassThru` | return the Pester run object |
| `-ClientId` / `-ClientSecret` / `-BaseUrl` | credential overrides (no env var needed) |

### Direct `Invoke-Pester` (when you don't need reports)

```powershell
# Everything
Invoke-Pester ./IntegrationTests

# One controller file
Invoke-Pester ./IntegrationTests/WorksheetController.Tests.ps1

# Filter by test name (substring / regex)
Invoke-Pester ./IntegrationTests -FullNameFilter '*PostRenameWorksheet*'

# Multiple filters (OR)
Invoke-Pester ./IntegrationTests -FullNameFilter @('*PostRenameWorksheet*','*PostUpdateWorksheetProperty*')

# PassThru for scripting
$r = Invoke-Pester ./IntegrationTests -PassThru
$r.FailedCount   # 0 = all good
```

## 3. Running the unit suite (offline)

```powershell
pwsh -File ./build_module.ps1     # (re)build the concatenated psm1
Invoke-Pester ./Tests             # 49 tests across 6 files, ~20s, no credentials required
```

The unit suite includes `Tests/Generator.Tests.ps1` — a **codegen drift guard** that regenerates
`Src/Models`, `Src/Requests`, `IntegrationTests`, and `docs/api_reference.md` into temp directories
and asserts byte-identical output to the committed artifacts. If this fails, run
`./regenerate_all.ps1` and commit the diff.

## 4. What a generated test looks like

```powershell
BeforeDiscovery {
    Import-Module $PSScriptRoot/../../AsposeCellsCloud.psd1 -Force
}

Describe 'WorksheetController' {
    BeforeAll {
        $client = [AsposeCellsCloudClient]::new(
            $env:CellsCloudClientId,
            $env:CellsCloudClientSecret,
            $env:CellsCloudApiBaseUrl)
        $client.Timeout = 90   # seconds — slow-cloud default
        $client.Retries = 1    # retry transient errors once
    }

    It 'PostRenameWorksheet returns 200' {
        # 1. Upload the fixture (if the case declares Files)
        Upload-File 'TestData/In/Book1.xlsx' '../testdata/Book1.xlsx'

        # 2. Build the request (required params in constructor, optional as properties)
        $request = [PostRenameWorksheetRequest]::new('Book1.xlsx', 'Sheet1')
        $request.NewName = 'Renamed'

        # 3. Execute — throws SDKError on non-2xx
        $response = $null
        { $response = $client.Do($request) } | Should -Not -Throw

        # 4. Assert
        $response.StatusCode | Should -Be 200
    }
}
```

Key points:

- **`$client.Timeout = 90`** and **`$client.Retries = 1`** are emitted by the generator (tunable via
  `-ClientTimeout` / `-ClientRetries` parameters to `generate_tests.ps1`). The SDK defaults are
  30s / 0 retries; the generated tests override because the live cloud is routinely slow.
- **Remote file names are uniquified per case** (`%RemoteName%` → `Book1_<Group>_<Case>.xlsx`) so
  two cases writing the same cloud path cannot race. This is a structural guarantee, not a
  convention — see `references/test_generation_rules.md` §8a.
- **Failures throw `SDKError`** (not silently returning a non-2xx `RichResponse`). `Code` is the
  HTTP status; `Message` contains `HTTP <status>: <body>`.

## 5. Troubleshooting

| Symptom | Most likely cause | Fix |
|---------|-------------------|-----|
| Token endpoint returns `400` | `CellsCloudClientId` / `CellsCloudClientSecret` empty or wrong | run the credential check from §1; verify in the Aspose Cloud dashboard |
| `SDKError: HTTP 404` on the first request | fixture file not uploaded, or wrong cloud path | confirm `TestData/In/` contains the file referenced in the case |
| `SDKError: HTTP 500` with `No such host is known` | Aspose Cloud backend infrastructure issue (not the SDK) | retry later; if persistent, file a support ticket with the `RequestId` |
| Many tests timing out after ~30s | slow cloud day | the generated tests already use `Timeout = 90`; if still failing, pass `-ClientTimeout 180` to `generate_tests.ps1` and regenerate |
| `SDKError: HTTP 429` | rate-limited by Aspose | the client will retry once (`Retries = 1`); if still hitting it, back off manually or reduce parallelism |
| Drift guard fails (`Generator.Tests.ps1`) | a generator changed but committed artifacts weren't regenerated | run `./regenerate_all.ps1` and commit |

## 6. Test configuration format (`TestingData/`)

Each JSON file describes one controller group. The schema mirrors the Go SDK:

```json
{
  "Name": "CellsController",
  "Folder": "CellsCloud30",
  "Variables": { "RemoteFolder": "TestData/In" },
  "Cases": [
    {
      "Name": "PostClearContents",
      "ApiMethod": "PostClearContents",
      "Description": ["Test for PostClearContents."],
      "Variables": { "LocalName": "Book1.xlsx", "RemoteName": "Book1.xlsx" },
      "Files": [
        {
          "LocalPath": "%LocalName%",
          "RemotePath": "%RemoteFolder%/%RemoteName%",
          "StorageName": ""
        }
      ],
      "Parameters": [
        { "Name": "name", "DataType": { "Identifier": "String" }, "Value": "%RemoteName%" }
      ],
      "Assertions": [
        { "Type": "EqualsInteger", "Expression": "Code", "Value": "200" }
      ]
    }
  ]
}
```

- `Variables` — group-level or case-level; merged at generation time, case wins.
- `%Var%` placeholders — resolved against the merged map. A `%Var%` referenced by a `Files`
  `RemotePath` whose value is a bare filename (no `/`) is **auto-uniquified** per case.
- `ApiMethod` — must match an operation in `aspose.cells.cloud.specification.json`. If it doesn't,
  generation **throws** (it used to silently drop the case — a coverage regression nobody noticed).

## 7. Adding a new test

1. **Add the case** to the relevant JSON file under `TestingData/`.
2. **Regenerate**:
   ```powershell
   ./generate_tests.ps1                    # one group
   # or
   ./regenerate_all.ps1                    # everything + build + unit suite
   ```
3. **Add any sample file** referenced by `Files.LocalPath` to `testdata/`.
4. **Run** the generated test to confirm it passes:
   ```powershell
   pwsh -File ./run_tests.ps1 -TestName '<CaseName>'
   ```
5. **Commit** `IntegrationTests/<Group>.Tests.ps1` alongside the `TestingData/` change — the drift
   guard will fail if the two get out of sync.

## 8. Continuous Integration

### GitHub Actions (this repo)

`.github/workflows/ci.yml` defines two jobs:

- `unit` — runs on every push / PR, offline, no credentials. Runs `build_module.ps1` + `Invoke-Pester ./Tests`.
- `integration` — runs on `workflow_dispatch` only (manual trigger), with credentials from repository
  secrets. Runs `run_tests.ps1`.

### Other CI systems

```yaml
# GitLab CI example
stages:
  - test

unit:
  stage: test
  image: mcr.microsoft.com/powershell:latest
  script:
    - pwsh -File ./build_module.ps1
    - pwsh -Command "Invoke-Pester ./Tests"

integration:
  stage: test
  image: mcr.microsoft.com/powershell:latest
  variables:
    CellsCloudClientId:     $CELLS_CLIENT_ID
    CellsCloudClientSecret: $CELLS_CLIENT_SECRET
    CellsCloudApiBaseUrl:   https://api.aspose.cloud
  script:
    - pwsh -File ./run_tests.ps1
  when: manual     # never auto-run; credentials are expensive
  only:
    - master
```

## 9. Known limitations

1. **Complex object initialization** — `Class` / `Container` parameters are initialized with empty
   model placeholders. Tests requiring specific field values need manual editing of the generated
   case (or a custom case in `TestingData/` with the desired structure).
2. **Unresolved variables** — `%Var%` placeholders not present in the merged variable map resolve to
   empty strings. The generator does not warn on this; verify by inspection if a test behaves oddly.
3. **`ApiMethod` must exist in the spec** — a stale `ApiMethod` in `TestingData/` now fails
   generation with a clear error (used to be silently dropped).
4. **File uploads are per-case** — each case uploads its own fixture to a uniquified cloud path. If
   the cloud already contains stale files from a previous run, they are simply overwritten.

## 10. Further reading

- [references/test_generation_rules.md](../references/test_generation_rules.md) — generator contract
  (the generator must produce output that complies with this).
- [docs/development.md](development.md) — codegen, adding new APIs, publishing a release.
- [docs/usage.md](usage.md) — client construction, error handling, worked examples.
