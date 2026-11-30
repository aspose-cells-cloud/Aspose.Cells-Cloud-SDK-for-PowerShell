# Usage Guide

How to use the Aspose.Cells Cloud SDK for PowerShell.

## 1. Loading the module

The SDK is implemented entirely with PowerShell `class` types. PowerShell exposes a module's classes
to a calling script **only** through the `using module` statement — plain `Import-Module` imports the
module's functions but does **not** make `[Font]`, `[AsposeCellsCloudClient]`, etc. resolvable.

The `using module` statement must be the **first** executable statement in your script (it may be
preceded only by other `using` statements):

```powershell
using module ./AsposeCellsCloud.psd1

# ... everything else
```

> **Why this matters:** the module is shipped as a single concatenated `.psm1` precisely so that
> `using module` can expose every class. If you only `Import-Module`, the `[Type]` literals below
> will fail with `Unable to find type`.

## 2. Create a client

```powershell
using module ./AsposeCellsCloud.psd1

$client = [AsposeCellsCloudClient]::new(
    'your-client-id',           # Aspose Cloud Client ID
    'your-client-secret',       # Aspose Cloud Client Secret
    'https://api.aspose.cloud'  # base URL (optional; this is the default)
)

# Optional tuning
$client.Timeout = 30              # HTTP timeout in seconds (default 30)
$client.Retries = 0               # retry count (default 0)

# Add a custom default header sent on every request
$client.Configuration.AddDefaultHeader('X-Custom', 'value')
```

The client obtains an OAuth2 client-credentials access token automatically on the first request and
attaches it as an `Authorization: Bearer …` header. The token is cached and reused (~1h) instead of
being fetched on every call.

**Retries.** `$client.Retries` controls how many extra attempts the client makes for *transient*
failures (default `0` = no retry). Between attempts the client backs off exponentially
(250 ms, 500 ms, 1 s, …). Only network/transport errors and HTTP `408`, `429`, and `5xx` responses
are retried — a `4xx` client error such as `400` always fails fast on the first attempt.

## 3. The request / response model

Every API operation is represented by a `<Operation>Request` class that derives from `RequestOption`.
Required parameters are **constructor arguments** (in spec order); optional parameters are **settable
properties**.

Calling `$client.Do($request)` executes the request. A `2xx` response returns a single `RichResponse`;
any non-`2xx` status **throws an `SDKError`** carrying the status code and response body (see
[Error handling](#6-error-handling)):

```powershell
class RichResponse {
    [int]$StatusCode          # HTTP status code (e.g. 200)
    [hashtable]$Headers       # response headers
    [byte[]]$Body             # raw body bytes

    [object] GetJson([type]$Target)   # parse the JSON body into an object
    [byte[]] ToBytes()                 # raw bytes (for binary formats)
    [string] ToString()                # body decoded as UTF-8
}
```

## 4. Worked examples

### Upload a file

```powershell
$request = [UploadFileRequest]::new('C:\data\sample.xlsx', 'TestData/In/sample.xlsx')
$request.StorageName = 'MyStorage'   # optional
$response = $client.Do($request)
```

### Convert a workbook (e.g. XLSX → PDF)

```powershell
$request  = [PutConvertWorkbookRequest]::new('C:\data\sample.xlsx', 'pdf')
$response = $client.Do($request)

$response.StatusCode          # 200
[IO.File]::WriteAllBytes('C:\out\sample.pdf', $response.ToBytes())
```

### Save an existing file in another format

```powershell
$request = [PostWorkbookSaveAsRequest]::new('sample.xlsx', 'sample.pdf')
$request.Folder      = 'TestData/In'
$request.SaveOptions = [PdfSaveOptions]::new()   # optional body model
$response = $client.Do($request)
```

### Create a workbook

```powershell
$request  = [PutWorkbookCreateRequest]::new('newbook.xlsx')
$request.Folder = 'TestData/In'
$response = $client.Do($request)
```

### Read cells from a worksheet

```powershell
$request  = [GetWorksheetCellsRequest]::new('sample.xlsx', 'Sheet1')
$request.Folder = 'TestData/In'
$response = $client.Do($request)

$cells = $response.GetJson([object])   # parsed JSON body
$cells.Cells.Count
```

### Download a file

```powershell
$request  = [DownloadFileRequest]::new('TestData/In/sample.xlsx')
$response = $client.Do($request)
[IO.File]::WriteAllBytes('C:\out\sample.xlsx', $response.ToBytes())
```

## 5. Working with model classes

Body `Class` parameters are model classes under `Src/Models/`. Build them as plain objects and assign
them to the request. Nullable value-type properties are `[Nullable[T]]` and default to `$null`, so
they are omitted from the serialized JSON — matching the Go SDK's `omitempty` behavior.

```powershell
$options = [SaveOptions]::new()
$options.SaveFormat = 'pdf'

$request = [PostWorkbookSaveAsRequest]::new('sample.xlsx', 'sample.pdf')
$request.SaveOptions = $options

$response = $client.Do($request)
```

Arrays of models use a plain PowerShell array:

```powershell
$request.Options = @($fontSetting1, $fontSetting2)
```

## 6. Error handling

Failures throw an `SDKError` (which carries an HTTP status `Code` and a `Message`). The client never
returns an error as a response — a `2xx` status returns a `RichResponse`, and anything else throws:

- **HTTP `>= 300`** → `SDKError` with `Code` = the HTTP status and `Message` = `HTTP <status>: <body>`
  (the response body is included for diagnosis).
- **Transport/network failures** (timeout, connection refused, DNS) → `SDKError` with `Code = 0` and
  `Message` = the underlying exception message. These are retried first if `$client.Retries > 0`.
- **Bad input** (missing required constructor arguments) → `[System.ArgumentException]`.

```powershell
try {
    $response = $client.Do($request)   # returns RichResponse only on 2xx
}
catch [SDKError] {
    Write-Error "SDK error [$($_.Exception.Code)]: $($_.Exception.Message)"
}
catch {
    Write-Error "Unexpected error: $_"
}
```

## 7. Common parameters

Most operations accept these optional settable properties:

| Property | Type | Description |
|----------|------|-------------|
| `Folder` | `[string]` | Remote folder path (e.g. `TestData/In`) |
| `StorageName` | `[string]` | Storage name (default: empty) |
| `Password` | `[string]` | Password for encrypted files |
| `Region` | `[string]` | Locale setting (e.g. `en-US`) |

## 8. JSON helper functions

The module exports three serialization helpers:

| Function | Purpose |
|----------|---------|
| `ConvertTo-AsposeJson` | Serialize a model/hashtable to JSON, omitting null/empty values |
| `ConvertTo-AsposeHashtable` | Convert a model to a hashtable of only non-empty values |
| `ConvertTo-AsposeQueryString` | Convert a query value to its wire string |

These are used internally by the client, but are exported for advanced callers who need the same
`omitempty` semantics in their own code.
