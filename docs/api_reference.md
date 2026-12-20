# API Reference

## Overview

The Aspose.Cells Cloud SDK for PowerShell exposes **475 API operations across 42 controllers** through
a single `AsposeCellsCloudClient` class.

## Client

### Initialization

```powershell
Import-Module ./AsposeCellsCloud.psd1

$client = [AsposeCellsCloudClient]::new(
    'your-client-id',             # Aspose Cloud Client ID
    'your-client-secret',         # Aspose Cloud Client Secret
    'https://api.aspose.cloud'    # base URL
)

$client.Timeout = 30              # seconds (default 30)
$client.Retries = 0               # retry count for transient failures (default 0)
$client.Configuration.AddDefaultHeader('X-Custom', 'value')
```

### Executing Requests

```powershell
$request = [PostCellCharactersRequest]::new('Book1.xlsx', 'Sheet1', 'D4')
$request.Folder = 'TestData/In'          # optional
$request.Options = @($fontSetting)       # optional

try {
    $response = $client.Do($request)     # throws SDKError on non-2xx / transport failure
}
catch {
    Write-Error "SDK error: $_"
    throw
}

$response.StatusCode
$response.ToString()
```

`Do(...)` accepts one or more request objects and returns an array of `RichResponse`. On failure it
throws an `SDKError` (never returns a non-2xx response).

### Response

```powershell
class RichResponse {
    [int]$StatusCode          # HTTP status code
    [hashtable]$Headers       # response headers (name -> string[])
    [byte[]]$Body             # raw body bytes

    [object] GetJson([type]$Target)   # parse JSON body into a model class
    [byte[]] ToBytes()
    [string] ToString()               # body decoded as UTF-8
}
```

## Controllers

Operations are grouped by controller. Each operation maps to a request class under `Src/Requests/`.

### ConversionController (44 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `ConvertChartToImage` | PUT | /cells/convert/chart/image |
| `ConvertChartToPdf` | PUT | /cells/convert/chart/pdf |
| `ConvertPage` | PUT | /cells/convert/page |
| `ConvertRangeToCsv` | PUT | /cells/convert/range/csv |
| `ConvertRangeToHtml` | PUT | /cells/convert/range/html |
| `ConvertRangeToImage` | PUT | /cells/convert/range/image |
| `ConvertRangeToJson` | PUT | /cells/convert/range/json |
| `ConvertRangeToPdf` | PUT | /cells/convert/range/pdf |
| `ConvertSpreadsheet` | PUT | /cells/convert/spreadsheet |
| `ConvertSpreadsheetToCsv` | PUT | /cells/convert/spreadsheet/csv |
| `ConvertSpreadsheetToJson` | PUT | /cells/convert/spreadsheet/json |
| `ConvertSpreadsheetToPdf` | PUT | /cells/convert/spreadsheet/pdf |
| `ConvertTableToCsv` | PUT | /cells/convert/table/csv |
| `ConvertTableToHtml` | PUT | /cells/convert/table/html |
| `ConvertTableToImage` | PUT | /cells/convert/table/image |
| `ConvertTableToJson` | PUT | /cells/convert/table/json |
| `ConvertTableToPdf` | PUT | /cells/convert/table/pdf |
| `ConvertWorksheetToCsv` | PUT | /cells/convert/worksheet/csv |
| `ConvertWorksheetToHtml` | PUT | /cells/convert/worksheet/html |
| `ConvertWorksheetToHtmlTable` | PUT | /cells/convert/worksheet/html-table |
| `ConvertWorksheetToImage` | PUT | /cells/convert/worksheet/image |
| `ConvertWorksheetToJson` | PUT | /cells/convert/worksheet/json |
| `ConvertWorksheetToPdf` | PUT | /cells/convert/worksheet/pdf |
| `ExportChartAsFormat` | GET | /cells/{name}/worksheets/{worksheet}/charts/{chartIndex} |
| `ExportPageAsFormat` | GET | /cells/{name}/worksheets/{worksheet}/pages/{index} |
| `ExportRangeAsFormat` | GET | /cells/{name}/worksheets/{worksheet}/ranges/{range} |
| `ExportSpreadsheetAsFormat` | GET | /cells/{name} |
| `ExportTableAsFormat` | GET | /cells/{name}/worksheets/{worksheet}/tables/{tableName} |
| `ExportWorksheetAsFormat` | GET | /cells/{name}/worksheets/{worksheet} |
| `GetWorkbook` | GET | /cells/{name} |
| `PostConvertWorkbook` | POST | /cells/convertWorkbook |
| `PostConvertWorkbookToCSV` | POST | /cells/convert/csv |
| `PostConvertWorkbookToDocx` | POST | /cells/convert/docx |
| `PostConvertWorkbookToHtml` | POST | /cells/convert/html |
| `PostConvertWorkbookToJson` | POST | /cells/convert/json |
| `PostConvertWorkbookToMarkdown` | POST | /cells/convert/markdown |
| `PostConvertWorkbookToPDF` | POST | /cells/convert/pdf |
| `PostConvertWorkbookToPNG` | POST | /cells/convert/png |
| `PostConvertWorkbookToPptx` | POST | /cells/convert/pptx |
| `PostConvertWorkbookToSQL` | POST | /cells/convert/sql |
| `PostConvertWorksheetToImage` | POST | /cells/convertWorksheetToImage |
| `PostWorkbookSaveAs` | POST | /cells/{name}/SaveAs |
| `PutConvertWorkbook` | PUT | /cells/convert |
| `SaveSpreadsheetAs` | PUT | /cells/{name}/saveas |

### CellsController (40 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetColumns` | DELETE | /cells/{name}/worksheets/{sheetName}/cells/columns/{columnIndex} |
| `DeleteWorksheetRow` | DELETE | /cells/{name}/worksheets/{sheetName}/cells/rows/{rowIndex} |
| `DeleteWorksheetRows` | DELETE | /cells/{name}/worksheets/{sheetName}/cells/rows/ |
| `GetCellHtmlString` | GET | /cells/{name}/worksheets/{sheetName}/cells/{cellName}/htmlstring |
| `GetWorksheetCell` | GET | /cells/{name}/worksheets/{sheetName}/cells/{cellOrMethodName} |
| `GetWorksheetCells` | GET | /cells/{name}/worksheets/{sheetName}/cells |
| `GetWorksheetCellStyle` | GET | /cells/{name}/worksheets/{sheetName}/cells/{cellName}/style |
| `GetWorksheetColumn` | GET | /cells/{name}/worksheets/{sheetName}/cells/columns/{columnIndex} |
| `GetWorksheetColumns` | GET | /cells/{name}/worksheets/{sheetName}/cells/columns/ |
| `GetWorksheetRow` | GET | /cells/{name}/worksheets/{sheetName}/cells/rows/{rowIndex} |
| `GetWorksheetRows` | GET | /cells/{name}/worksheets/{sheetName}/cells/rows/ |
| `PostCellCalculate` | POST | /cells/{name}/worksheets/{sheetName}/cells/{cellName}/calculate |
| `PostCellCharacters` | POST | /cells/{name}/worksheets/{sheetName}/cells/{cellName}/characters |
| `PostClearContents` | POST | /cells/{name}/worksheets/{sheetName}/cells/clearcontents |
| `PostClearFormats` | POST | /cells/{name}/worksheets/{sheetName}/cells/clearformats |
| `PostColumnStyle` | POST | /cells/{name}/worksheets/{sheetName}/cells/columns/{columnIndex}/style |
| `PostCopyCellIntoCell` | POST | /cells/{name}/worksheets/{sheetName}/cells/{destCellName}/copy |
| `PostCopyWorksheetColumns` | POST | /cells/{name}/worksheets/{sheetName}/cells/columns/copy |
| `PostCopyWorksheetRows` | POST | /cells/{name}/worksheets/{sheetName}/cells/rows/copy |
| `PostGroupWorksheetColumns` | POST | /cells/{name}/worksheets/{sheetName}/cells/columns/group |
| `PostGroupWorksheetRows` | POST | /cells/{name}/worksheets/{sheetName}/cells/rows/group |
| `PostHideWorksheetColumns` | POST | /cells/{name}/worksheets/{sheetName}/cells/columns/hide |
| `PostHideWorksheetRows` | POST | /cells/{name}/worksheets/{sheetName}/cells/rows/hide |
| `PostRowStyle` | POST | /cells/{name}/worksheets/{sheetName}/cells/rows/{rowIndex}/style |
| `PostSetCellHtmlString` | POST | /cells/{name}/worksheets/{sheetName}/cells/{cellName}/htmlstring |
| `PostSetCellRangeValue` | POST | /cells/{name}/worksheets/{sheetName}/cells |
| `PostSetWorksheetColumnWidth` | POST | /cells/{name}/worksheets/{sheetName}/cells/columns/{columnIndex} |
| `PostUngroupWorksheetColumns` | POST | /cells/{name}/worksheets/{sheetName}/cells/columns/ungroup |
| `PostUngroupWorksheetRows` | POST | /cells/{name}/worksheets/{sheetName}/cells/rows/ungroup |
| `PostUnhideWorksheetColumns` | POST | /cells/{name}/worksheets/{sheetName}/cells/columns/unhide |
| `PostUnhideWorksheetRows` | POST | /cells/{name}/worksheets/{sheetName}/cells/rows/unhide |
| `PostUpdateWorksheetCellStyle` | POST | /cells/{name}/worksheets/{sheetName}/cells/{cellName}/style |
| `PostUpdateWorksheetRangeStyle` | POST | /cells/{name}/worksheets/{sheetName}/cells/style |
| `PostUpdateWorksheetRow` | POST | /cells/{name}/worksheets/{sheetName}/cells/rows/{rowIndex} |
| `PostWorksheetCellSetValue` | POST | /cells/{name}/worksheets/{sheetName}/cells/{cellName} |
| `PostWorksheetMerge` | POST | /cells/{name}/worksheets/{sheetName}/cells/merge |
| `PostWorksheetUnmerge` | POST | /cells/{name}/worksheets/{sheetName}/cells/unmerge |
| `PutInsertWorksheetColumns` | PUT | /cells/{name}/worksheets/{sheetName}/cells/columns/{columnIndex} |
| `PutInsertWorksheetRow` | PUT | /cells/{name}/worksheets/{sheetName}/cells/rows/{rowIndex} |
| `PutInsertWorksheetRows` | PUT | /cells/{name}/worksheets/{sheetName}/cells/rows/ |

### WorksheetsController (39 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteUnprotectWorksheet` | DELETE | /cells/{name}/worksheets/{sheetName}/protection |
| `DeleteWorksheet` | DELETE | /cells/{name}/worksheets/{sheetName} |
| `DeleteWorksheetBackground` | DELETE | /cells/{name}/worksheets/{sheetName}/background |
| `DeleteWorksheetComment` | DELETE | /cells/{name}/worksheets/{sheetName}/comments/{cellName} |
| `DeleteWorksheetComments` | DELETE | /cells/{name}/worksheets/{sheetName}/comments |
| `DeleteWorksheetFreezePanes` | DELETE | /cells/{name}/worksheets/{sheetName}/freezepanes |
| `DeleteWorksheets` | DELETE | /cells/{name}/worksheets |
| `GetNamedRanges` | GET | /cells/{name}/worksheets/ranges |
| `GetNamedRangeValue` | GET | /cells/{name}/worksheets/ranges/{namerange}/value |
| `GetWorksheetCalculateFormula` | GET | /cells/{name}/worksheets/{sheetName}/formulaResult |
| `GetWorksheetComment` | GET | /cells/{name}/worksheets/{sheetName}/comments/{cellName} |
| `GetWorksheetComments` | GET | /cells/{name}/worksheets/{sheetName}/comments |
| `GetWorksheetMergedCell` | GET | /cells/{name}/worksheets/{sheetName}/mergedCells/{mergedCellIndex} |
| `GetWorksheetMergedCells` | GET | /cells/{name}/worksheets/{sheetName}/mergedCells |
| `GetWorksheetPageCount` | GET | /cells/{name}/worksheets/{sheetName}/pagecount |
| `GetWorksheets` | GET | /cells/{name}/worksheets |
| `GetWorksheetTextItems` | GET | /cells/{name}/worksheets/{sheetName}/textItems |
| `GetWorksheetWithFormat` | GET | /cells/{name}/worksheets/{sheetName} |
| `PostAutofitWorksheetColumns` | POST | /cells/{name}/worksheets/{sheetName}/autofitcolumns |
| `PostAutofitWorksheetRow` | POST | /cells/{name}/worksheets/{sheetName}/autofitrow |
| `PostAutofitWorksheetRows` | POST | /cells/{name}/worksheets/{sheetName}/autofitrows |
| `PostCopyWorksheet` | POST | /cells/{name}/worksheets/{sheetName}/copy |
| `PostMoveWorksheet` | POST | /cells/{name}/worksheets/{sheetName}/position |
| `PostRenameWorksheet` | POST | /cells/{name}/worksheets/{sheetName}/rename |
| `PostUpdateWorksheetProperty` | POST | /cells/{name}/worksheets/{sheetName} |
| `PostUpdateWorksheetZoom` | POST | /cells/{name}/worksheets/{sheetName}/zoom |
| `PostWorksheetCalculateFormula` | POST | /cells/{name}/worksheets/{sheetName}/calculateformula |
| `PostWorksheetComment` | POST | /cells/{name}/worksheets/{sheetName}/comments/{cellName} |
| `PostWorksheetRangeSort` | POST | /cells/{name}/worksheets/{sheetName}/sort |
| `PostWorksheetTextReplace` | POST | /cells/{name}/worksheets/{sheetName}/replaceText |
| `PostWorksheetTextSearch` | POST | /cells/{name}/worksheets/{sheetName}/findText |
| `PutActiveWorksheet` | PUT | /cells/{name}/worksheets/{sheetName}/active |
| `PutAddNewWorksheet` | PUT | /cells/{name}/worksheets/{sheetName} |
| `PutChangeVisibilityWorksheet` | PUT | /cells/{name}/worksheets/{sheetName}/visible |
| `PutInsertNewWorksheet` | PUT | /cells/{name}/worksheets/insert |
| `PutProtectWorksheet` | PUT | /cells/{name}/worksheets/{sheetName}/protection |
| `PutWorksheetBackground` | PUT | /cells/{name}/worksheets/{sheetName}/background |
| `PutWorksheetComment` | PUT | /cells/{name}/worksheets/{sheetName}/comments/{cellName} |
| `PutWorksheetFreezePanes` | PUT | /cells/{name}/worksheets/{sheetName}/freezepanes |

### WorkbookController (25 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorkbookBackground` | DELETE | /cells/{name}/background |
| `DeleteWorkbookName` | DELETE | /cells/{name}/names/{nameName} |
| `DeleteWorkbookNames` | DELETE | /cells/{name}/names |
| `GetAllStyles` | GET | /cells/{name}/allstyles |
| `GetPageCount` | GET | /cells/{name}/pagecount |
| `GetWorkbookDefaultStyle` | GET | /cells/{name}/defaultstyle |
| `GetWorkbookName` | GET | /cells/{name}/names/{nameName} |
| `GetWorkbookNames` | GET | /cells/{name}/names |
| `GetWorkbookNameValue` | GET | /cells/{name}/names/{nameName}/value |
| `GetWorkbookSettings` | GET | /cells/{name}/settings |
| `GetWorkbookTextItems` | GET | /cells/{name}/textItems |
| `PostAutofitWorkbookColumns` | POST | /cells/{name}/autofitcolumns |
| `PostAutofitWorkbookRows` | POST | /cells/{name}/autofitrows |
| `PostWorkbookCalculateFormula` | POST | /cells/{name}/calculateformula |
| `PostWorkbookGetSmartMarkerResult` | POST | /cells/{name}/smartmarker |
| `PostWorkbookName` | POST | /cells/{name}/names/{nameName} |
| `PostWorkbookSettings` | POST | /cells/{name}/settings |
| `PostWorkbooksMerge` | POST | /cells/{name}/merge |
| `PostWorkbookSplit` | POST | /cells/{name}/split |
| `PostWorkbooksTextSearch` | POST | /cells/{name}/findText |
| `PostWorkbookTextReplace` | POST | /cells/{name}/replaceText |
| `PutWorkbookBackground` | PUT | /cells/{name}/background |
| `PutWorkbookCreate` | PUT | /cells/{name} |
| `PutWorkbookName` | PUT | /cells/{name}/names |
| `PutWorkbookWaterMarker` | PUT | /cells/{name}/watermarker |

### ChartsController (24 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetChart` | DELETE | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex} |
| `DeleteWorksheetChartLegend` | DELETE | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/legend |
| `DeleteWorksheetCharts` | DELETE | /cells/{name}/worksheets/{sheetName}/charts |
| `DeleteWorksheetChartTitle` | DELETE | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/title |
| `GetChartCategoryAxis` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/categoryaxis |
| `GetChartSecondCategoryAxis` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/secondcategoryaxis |
| `GetChartSecondValueAxis` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/secondvalueaxis |
| `GetChartSeriesAxis` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/seriesaxis |
| `GetChartValueAxis` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/valueaxis |
| `GetWorksheetChart` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartNumber} |
| `GetWorksheetChartLegend` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/legend |
| `GetWorksheetCharts` | GET | /cells/{name}/worksheets/{sheetName}/charts |
| `GetWorksheetChartTitle` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/title |
| `PostChartCategoryAxis` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/categoryaxis |
| `PostChartSecondCategoryAxis` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/secondcategoryaxis |
| `PostChartSecondValueAxis` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/secondvalueaxis |
| `PostChartSeriesAxis` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/seriesaxis |
| `PostChartValueAxis` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/valueaxis |
| `PostWorksheetChart` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex} |
| `PostWorksheetChartLegend` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/legend |
| `PostWorksheetChartTitle` | POST | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/title |
| `PutWorksheetChart` | PUT | /cells/{name}/worksheets/{sheetName}/charts |
| `PutWorksheetChartLegend` | PUT | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/legend |
| `PutWorksheetChartTitle` | PUT | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/title |

### TextProcessingController (24 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `AddText` | PUT | /cells/content/add/text |
| `AddTextInRemoteSpreadsheet` | PUT | /cells/{name}/worksheets/{worksheet}/range/{range}/content/add/text |
| `ConvertText` | PUT | /cells/content/convert/text |
| `ConvertTextInRemoteSpreadsheet` | PUT | /cells/{name}/worksheets/{worksheet}/range/{range}/content/convert/text |
| `ExtractText` | PUT | /cells/content/extract/text |
| `PostAddTextContent` | POST | /cells/addtext |
| `PostConvertText` | POST | /cells/converttext |
| `PostExtractText` | POST | /cells/extracttext |
| `PostRemoveCharacters` | POST | /cells/removecharacters |
| `PostRemoveDuplicates` | POST | /cells/removeduplicates |
| `PostSplitText` | POST | /cells/splittext |
| `PostTrimContent` | POST | /cells/trimcontent |
| `PostUpdateWordCase` | POST | /cells/updatewordcase |
| `RemoveCharacters` | PUT | /cells/content/remove/characters |
| `RemoveCharactersByPosition` | PUT | /cells/content/remove/characters-by-position |
| `RemoveCharactersByPositionInRemoteSpreadsheet` | PUT | /cells/{name}/worksheets/{worksheet}/range/{range}/content/remove/characters-by-position |
| `RemoveCharactersInRemoteSpreadsheet` | PUT | /cells/{name}/worksheets/{worksheet}/range/{range}/content/remove/characters |
| `RemoveDuplicateSubstrings` | PUT | /cells/content/remove/duplicate-substrings |
| `RemoveDuplicateSubstringsInRemoteSpreadsheet` | PUT | /cells/{name}/worksheets/{worksheet}/range/{range}/content/remove/duplicate-substrings |
| `SplitText` | PUT | /cells/content/split/text |
| `TrimCharacter` | PUT | /cells/content/trim |
| `TrimCharacterInRemoteSpreadsheet` | PUT | /cells/{name}/worksheets/{worksheet}/range/{range}/content/trim |
| `UpdateWordCase` | PUT | /cells/content/wordcase |
| `UpdateWordCaseInRemoteSpreadsheet` | PUT | /cells/{name}/worksheets/{worksheet}/range/{range}/content/wordcase |

### DataProcessingController (23 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `ImportCSVDataIntoSpreadsheet` | PUT | /cells/import/data/csv |
| `ImportDataIntoSpreadsheet` | PUT | /cells/import/data |
| `ImportJSONDataIntoSpreadsheet` | PUT | /cells/import/data/json |
| `ImportXMLDataIntoSpreadsheet` | PUT | /cells/import/data/xml |
| `MergeRemoteSpreadsheet` | PUT | /cells/{name}/merge/spreadsheet |
| `MergeSpreadsheets` | PUT | /cells/merge/spreadsheet |
| `MergeSpreadsheetsInRemoteFolder` | PUT | /cells/merge/remote-spreadsheets |
| `PostDataCleansing` | POST | /cells/datacleansing |
| `PostDataDeduplication` | POST | /cells/datadeduplication |
| `PostDataFill` | POST | /cells/datafill |
| `PostDataTransformation` | POST | /cells/datatransformation |
| `PostDeleteIncompleteRows` | POST | /cells/deleteincompleterows |
| `PostExport` | POST | /cells/export |
| `PostImportData` | POST | /cells/{name}/importdata |
| `PostWorkbookDataCleansing` | POST | /cells/{name}/datacleansing |
| `PostWorkbookDataDeduplication` | POST | /cells/{name}/datadeduplication |
| `PostWorkbookDataFill` | POST | /cells/{name}/datafill |
| `PostWorkbookExportXML` | POST | /cells/{name}/exportxml |
| `PostWorkbookImportJson` | POST | /cells/{name}/importjson |
| `PostWorkbookImportXML` | POST | /cells/{name}/importxml |
| `SplitRemoteSpreadsheet` | PUT | /cells/{name}/split/spreadsheet |
| `SplitSpreadsheet` | PUT | /cells/split/spreadsheet |
| `SplitTable` | PUT | /cells/split/table |

### PivotTablesController (21 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeletePivotTableField` | DELETE | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotField |
| `DeleteWorksheetPivotTable` | DELETE | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex} |
| `DeleteWorksheetPivotTableFilter` | DELETE | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotFilters/{fieldIndex} |
| `DeleteWorksheetPivotTableFilters` | DELETE | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotFilters |
| `DeleteWorksheetPivotTables` | DELETE | /cells/{name}/worksheets/{sheetName}/pivottables |
| `GetPivotTableField` | GET | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotField |
| `GetWorksheetPivotTable` | GET | /cells/{name}/worksheets/{sheetName}/pivottables/{pivottableIndex} |
| `GetWorksheetPivotTableFilter` | GET | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotFilters/{filterIndex} |
| `GetWorksheetPivotTableFilters` | GET | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotFilters |
| `GetWorksheetPivotTables` | GET | /cells/{name}/worksheets/{sheetName}/pivottables |
| `PostPivotTableCellStyle` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/Format |
| `PostPivotTableFieldHideItem` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotField/Hide |
| `PostPivotTableFieldMoveTo` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotField/Move |
| `PostPivotTableStyle` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/FormatAll |
| `PostPivotTableUpdatePivotField` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotFields/{pivotFieldIndex} |
| `PostPivotTableUpdatePivotFields` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotFields |
| `PostWorksheetPivotTableCalculate` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/Calculate |
| `PostWorksheetPivotTableMove` | POST | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/Move |
| `PutPivotTableField` | PUT | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotField |
| `PutWorksheetPivotTable` | PUT | /cells/{name}/worksheets/{sheetName}/pivottables |
| `PutWorksheetPivotTableFilter` | PUT | /cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/PivotFilters |

### SearchController (21 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `ReplaceContentInRemoteRange` | PUT | /cells/{name}/worksheets/{worksheet}/ranges/{cellArea}/replace/content |
| `ReplaceContentInRemoteSpreadsheet` | PUT | /cells/{name}/replace/content |
| `ReplaceContentInRemoteWorksheet` | PUT | /cells/{name}/worksheets/{worksheet}/replace/content |
| `ReplaceSpreadsheetContent` | PUT | /cells/replace/content |
| `SearchAllTextItemsInRemoteSpreadsheet` | GET | /cells/{name}/search/content/all-textitems |
| `SearchAllTextItemsInRemoteSpreadsheet_LegacyPut` | PUT | /cells/{name}/search/content/all-textitems |
| `SearchBrokenLinksInRemoteRange` | GET | /cells/{name}/worksheets/{worksheet}/ranges/{cellArea}/search/broken-links |
| `SearchBrokenLinksInRemoteRange_LegacyPut` | PUT | /cells/{name}/worksheets/{worksheet}/ranges/{cellArea}/search/broken-links |
| `SearchBrokenLinksInRemoteSpreadsheet` | GET | /cells/{name}/search/broken-links |
| `SearchBrokenLinksInRemoteSpreadsheet_LegacyPut` | PUT | /cells/{name}/search/broken-links |
| `SearchBrokenLinksInRemoteWorksheet` | GET | /cells/{name}/worksheets/{worksheet}/search/broken-links |
| `SearchBrokenLinksInRemoteWorksheet_LegacyPut` | PUT | /cells/{name}/worksheets/{worksheet}/search/broken-links |
| `SearchContentInRemoteRange` | GET | /cells/{name}/worksheets/{worksheet}/ranges/{cellArea}/search/content |
| `SearchContentInRemoteRange_LegacyPut` | PUT | /cells/{name}/worksheets/{worksheet}/ranges/{cellArea}/search/content |
| `SearchContentInRemoteSpreadsheet` | GET | /cells/{name}/search/content |
| `SearchContentInRemoteSpreadsheet_LegacyPut` | PUT | /cells/{name}/search/content |
| `SearchContentInRemoteWorksheet` | GET | /cells/{name}/worksheets/{worksheet}/search/content |
| `SearchContentInRemoteWorksheet_LegacyPut` | PUT | /cells/{name}/worksheets/{worksheet}/search/content |
| `SearchSpreadsheetAllTextItems` | PUT | /cells/search/content/all-textitems |
| `SearchSpreadsheetBrokenLinks` | PUT | /cells/search/broken-links |
| `SearchSpreadsheetContent` | PUT | /cells/search/content |

### LightCellsController (15 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteMetadata` | POST | /cells/metadata/delete |
| `GetMetadata` | POST | /cells/metadata/get |
| `PostAssemble` | POST | /cells/assemble |
| `PostClearObjects` | POST | /cells/clearobjects |
| `PostCompress` | POST | /cells/compress |
| `PostImport` | POST | /cells/import |
| `PostMerge` | POST | /cells/merge |
| `PostMetadata` | POST | /cells/metadata/update |
| `PostRepair` | POST | /cells/repair |
| `PostReplace` | POST | /cells/replace |
| `PostReverse` | POST | /cells/reverse |
| `PostRotate` | POST | /cells/rotate |
| `PostSearch` | POST | /cells/search |
| `PostSplit` | POST | /cells/split |
| `PostWatermark` | POST | /cells/watermark |

### ManagementController (14 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `AcceptAllRevisions` | PUT | /cells/spreadsheet/accept-all-revisions |
| `AcceptAllRevisionsInRemoteSpreadsheet` | PUT | /cells/{name}/accept-all-revisions |
| `AddWorksheetToSpreadsheet` | PUT | /cells/spreadsheet/add/worksheet |
| `CompressSpreadsheet` | PUT | /cells/spreadsheet/compress |
| `CreateSpreadsheet` | PUT | /cells/spreadsheet/create |
| `DeleteWorksheetFromSpreadsheet` | PUT | /cells/spreadsheet/delete/worksheet |
| `GetMergedCellsInRemotedWorksheet` | GET | /cells/{name}/worksheets/{worksheet}/mergedcells |
| `GetMergedCellsInWorksheet` | PUT | /cells/spreadsheet/mergedcells |
| `GetSpreadsheetStructure` | PUT | /cells/spreadsheet/structure |
| `GetStructureInRemoteSpreadsheet` | GET | /cells/{name}/structure |
| `GetWorksheetsWithLocalSpreadsheet` | PUT | /cells/spreadsheet/worksheets |
| `MoveWorksheetInSpreadsheet` | PUT | /cells/spreadsheet/move/worksheet |
| `RenameWorksheetInSpreadsheet` | PUT | /cells/spreadsheet/rename/worksheet |
| `RepairSpreadsheet` | PUT | /cells/spreadsheet/repair |

### RangesController (14 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetCellsRange` | DELETE | /cells/{name}/worksheets/{sheetName}/ranges |
| `GetWorksheetCellsRangeValue` | GET | /cells/{name}/worksheets/{sheetName}/ranges/value |
| `PostWorksheetCellsRangeColumnWidth` | POST | /cells/{name}/worksheets/{sheetName}/ranges/columnWidth |
| `PostWorksheetCellsRangeMerge` | POST | /cells/{name}/worksheets/{sheetName}/ranges/merge |
| `PostWorksheetCellsRangeMoveTo` | POST | /cells/{name}/worksheets/{sheetName}/ranges/moveto |
| `PostWorksheetCellsRangeOutlineBorder` | POST | /cells/{name}/worksheets/{sheetName}/ranges/outlineBorder |
| `PostWorksheetCellsRangeRowHeight` | POST | /cells/{name}/worksheets/{sheetName}/ranges/rowHeight |
| `PostWorksheetCellsRangesCopy` | POST | /cells/{name}/worksheets/{sheetName}/ranges/copy |
| `PostWorksheetCellsRangeSort` | POST | /cells/{name}/worksheets/{sheetName}/ranges/sort |
| `PostWorksheetCellsRangeStyle` | POST | /cells/{name}/worksheets/{sheetName}/ranges/style |
| `PostWorksheetCellsRangeToImage` | POST | /cells/{name}/worksheets/{sheetName}/ranges/convertToImage |
| `PostWorksheetCellsRangeUnMerge` | POST | /cells/{name}/worksheets/{sheetName}/ranges/unmerge |
| `PostWorksheetCellsRangeValue` | POST | /cells/{name}/worksheets/{sheetName}/ranges/value |
| `PutWorksheetCellsRange` | PUT | /cells/{name}/worksheets/{sheetName}/ranges |

### AutoFilterController (13 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetDateFilter` | DELETE | /cells/{name}/worksheets/{sheetName}/autoFilter/dateFilter |
| `DeleteWorksheetFilter` | DELETE | /cells/{name}/worksheets/{sheetName}/autoFilter/filter |
| `GetWorksheetAutoFilter` | GET | /cells/{name}/worksheets/{sheetName}/autoFilter |
| `PostWorksheetAutoFilterRefresh` | POST | /cells/{name}/worksheets/{sheetName}/autoFilter/refresh |
| `PostWorksheetMatchBlanks` | POST | /cells/{name}/worksheets/{sheetName}/autoFilter/matchBlanks |
| `PostWorksheetMatchNonBlanks` | POST | /cells/{name}/worksheets/{sheetName}/autoFilter/matchNonBlanks |
| `PutWorksheetColorFilter` | PUT | /cells/{name}/worksheets/{sheetName}/autoFilter/colorFilter |
| `PutWorksheetCustomFilter` | PUT | /cells/{name}/worksheets/{sheetName}/autoFilter/custom |
| `PutWorksheetDateFilter` | PUT | /cells/{name}/worksheets/{sheetName}/autoFilter/dateFilter |
| `PutWorksheetDynamicFilter` | PUT | /cells/{name}/worksheets/{sheetName}/autoFilter/dynamicFilter |
| `PutWorksheetFilter` | PUT | /cells/{name}/worksheets/{sheetName}/autoFilter/filter |
| `PutWorksheetFilterTop10` | PUT | /cells/{name}/worksheets/{sheetName}/autoFilter/filterTop10 |
| `PutWorksheetIconFilter` | PUT | /cells/{name}/worksheets/{sheetName}/autoFilter/iconFilter |

### ListObjectsController (13 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetListObject` | DELETE | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex} |
| `DeleteWorksheetListObjects` | DELETE | /cells/{name}/worksheets/{sheetName}/listobjects |
| `GetWorksheetListObject` | GET | /cells/{name}/worksheets/{sheetName}/listobjects/{listobjectindex} |
| `GetWorksheetListObjects` | GET | /cells/{name}/worksheets/{sheetName}/listobjects |
| `PostWorksheetListColumn` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex}/listcolumns/{columnIndex} |
| `PostWorksheetListColumnsTotal` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex}/listcolumns/total |
| `PostWorksheetListObject` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex} |
| `PostWorksheetListObjectConvertToRange` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex}/ConvertToRange |
| `PostWorksheetListObjectInsertSlicer` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex}/InsertSlicer |
| `PostWorksheetListObjectRemoveDuplicates` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex}/RemoveDuplicates |
| `PostWorksheetListObjectSortTable` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex}/sort |
| `PostWorksheetListObjectSummarizeWithPivotTable` | POST | /cells/{name}/worksheets/{sheetName}/listobjects/{listObjectIndex}/SummarizeWithPivotTable |
| `PutWorksheetListObject` | PUT | /cells/{name}/worksheets/{sheetName}/listobjects |

### ProtectionController (13 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteDecryptWorkbook` | DELETE | /cells/{name}/encryption |
| `DeleteDocumentUnProtectFromChanges` | DELETE | /cells/{name}/writeProtection |
| `DeleteUnProtectWorkbook` | DELETE | /cells/{name}/protection |
| `PostDigitalSignature` | POST | /cells/{name}/digitalsignature |
| `PostEncryptWorkbook` | POST | /cells/{name}/encryption |
| `PostLock` | POST | /cells/lock |
| `PostProtect` | POST | /cells/protect |
| `PostProtectWorkbook` | POST | /cells/{name}/protection |
| `PostUnlock` | POST | /cells/unlock |
| `ProtectSpreadsheet` | PUT | /cells/protection/spreadsheet |
| `PutDocumentProtectFromChanges` | PUT | /cells/{name}/writeProtection |
| `SpreadsheetDigitalsignature` | PUT | /cells/digitalsignature/spreadsheet |
| `UnprotectSpreadsheet` | PUT | /cells/unprotection/spreadsheet |

### PageBreaksController (10 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteHorizontalPageBreak` | DELETE | /cells/{name}/worksheets/{sheetName}/horizontalpagebreaks/{index} |
| `DeleteHorizontalPageBreaks` | DELETE | /cells/{name}/worksheets/{sheetName}/horizontalpagebreaks |
| `DeleteVerticalPageBreak` | DELETE | /cells/{name}/worksheets/{sheetName}/verticalpagebreaks/{index} |
| `DeleteVerticalPageBreaks` | DELETE | /cells/{name}/worksheets/{sheetName}/verticalpagebreaks |
| `GetHorizontalPageBreak` | GET | /cells/{name}/worksheets/{sheetName}/horizontalpagebreaks/{index} |
| `GetHorizontalPageBreaks` | GET | /cells/{name}/worksheets/{sheetName}/horizontalpagebreaks |
| `GetVerticalPageBreak` | GET | /cells/{name}/worksheets/{sheetName}/verticalpagebreaks/{index} |
| `GetVerticalPageBreaks` | GET | /cells/{name}/worksheets/{sheetName}/verticalpagebreaks |
| `PutHorizontalPageBreak` | PUT | /cells/{name}/worksheets/{sheetName}/horizontalpagebreaks |
| `PutVerticalPageBreak` | PUT | /cells/{name}/worksheets/{sheetName}/verticalpagebreaks |

### ConditionalFormattingsController (9 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetConditionalFormatting` | DELETE | /cells/{name}/worksheets/{sheetName}/conditionalFormattings/{index} |
| `DeleteWorksheetConditionalFormattingArea` | DELETE | /cells/{name}/worksheets/{sheetName}/conditionalFormattings/area |
| `DeleteWorksheetConditionalFormattings` | DELETE | /cells/{name}/worksheets/{sheetName}/conditionalFormattings |
| `GetWorksheetConditionalFormatting` | GET | /cells/{name}/worksheets/{sheetName}/conditionalFormattings/{index} |
| `GetWorksheetConditionalFormattings` | GET | /cells/{name}/worksheets/{sheetName}/conditionalFormattings |
| `PutWorksheetConditionalFormatting` | PUT | /cells/{name}/worksheets/{sheetName}/conditionalFormattings |
| `PutWorksheetFormatCondition` | PUT | /cells/{name}/worksheets/{sheetName}/conditionalFormattings/{index} |
| `PutWorksheetFormatConditionArea` | PUT | /cells/{name}/worksheets/{sheetName}/conditionalFormattings/{index}/area |
| `PutWorksheetFormatConditionCondition` | PUT | /cells/{name}/worksheets/{sheetName}/conditionalFormattings/{index}/condition |

### PageSetupController (9 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteHeaderFooter` | DELETE | /cells/{name}/worksheets/{sheetName}/pagesetup/clearheaderfooter |
| `GetFooter` | GET | /cells/{name}/worksheets/{sheetName}/pagesetup/footer |
| `GetHeader` | GET | /cells/{name}/worksheets/{sheetName}/pagesetup/header |
| `GetPageSetup` | GET | /cells/{name}/worksheets/{sheetName}/pagesetup |
| `PostFitTallToPages` | POST | /cells/{name}/worksheets/{sheetName}/pagesetup/fittalltopages |
| `PostFitWideToPages` | POST | /cells/{name}/worksheets/{sheetName}/pagesetup/fitwidetopages |
| `PostFooter` | POST | /cells/{name}/worksheets/{sheetName}/pagesetup/footer |
| `PostHeader` | POST | /cells/{name}/worksheets/{sheetName}/pagesetup/header |
| `PostPageSetup` | POST | /cells/{name}/worksheets/{sheetName}/pagesetup |

### TransformController (9 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `FlipData` | PUT | /cells/flip |
| `RemoveDuplicates` | PUT | /cells/remove/duplicates |
| `RemoveSpreadsheetBlankColumns` | PUT | /cells/remove/blank-columns |
| `RemoveSpreadsheetBlankRows` | PUT | /cells/remove/blank-rows |
| `RemoveSpreadsheetBlankWorksheets` | PUT | /cells/remove/blank-worksheets |
| `SwapRange` | PUT | /cells/swap/range |
| `TransposeData` | PUT | /cells/transpose |
| `UnpivotRange` | PUT | /cells/unpivot/range |
| `UnpivotTable` | PUT | /cells/unpivot/table |

### ShapesController (8 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetShape` | DELETE | /cells/{name}/worksheets/{sheetName}/shapes/{shapeindex} |
| `DeleteWorksheetShapes` | DELETE | /cells/{name}/worksheets/{sheetName}/shapes |
| `GetWorksheetShape` | GET | /cells/{name}/worksheets/{sheetName}/shapes/{shapeindex} |
| `GetWorksheetShapes` | GET | /cells/{name}/worksheets/{sheetName}/shapes |
| `PostWorksheetGroupShape` | POST | /cells/{name}/worksheets/{sheetName}/shapes/group |
| `PostWorksheetShape` | POST | /cells/{name}/worksheets/{sheetName}/shapes/{shapeindex} |
| `PostWorksheetUngroupShape` | POST | /cells/{name}/worksheets/{sheetName}/shapes/{shapeindex}/ungroup |
| `PutWorksheetShape` | PUT | /cells/{name}/worksheets/{sheetName}/shapes |

### PicturesController (7 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `AddPictureInCell` | POST | /cells/{name}/worksheets/{sheetName}/pictures/addPictureInCell |
| `DeleteWorksheetPicture` | DELETE | /cells/{name}/worksheets/{sheetName}/pictures/{pictureIndex} |
| `DeleteWorksheetPictures` | DELETE | /cells/{name}/worksheets/{sheetName}/pictures |
| `GetWorksheetPictures` | GET | /cells/{name}/worksheets/{sheetName}/pictures |
| `GetWorksheetPictureWithFormat` | GET | /cells/{name}/worksheets/{sheetName}/pictures/{pictureNumber} |
| `PostWorksheetPicture` | POST | /cells/{name}/worksheets/{sheetName}/pictures/{pictureIndex} |
| `PutWorksheetAddPicture` | PUT | /cells/{name}/worksheets/{sheetName}/pictures |

### AIController (6 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `CategorizeSpreadsheet` | PUT | /cells/ai/categorize/spreadsheet |
| `DecomposeUserTask` | PUT | /cells/ai/task/decompose |
| `ReportAIAnalysis` | PUT | /cells/ai/report/analysis |
| `SummarizeSpreadsheet` | PUT | /cells/ai/summarize/spreadsheet |
| `TranslateSpreadsheet` | PUT | /cells/ai/translate/spreadsheet |
| `TranslateTextFile` | PUT | /cells/ai/translate/text-file |

### HypelinksController (6 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetHyperlink` | DELETE | /cells/{name}/worksheets/{sheetName}/hyperlinks/{hyperlinkIndex} |
| `DeleteWorksheetHyperlinks` | DELETE | /cells/{name}/worksheets/{sheetName}/hyperlinks |
| `GetWorksheetHyperlink` | GET | /cells/{name}/worksheets/{sheetName}/hyperlinks/{hyperlinkIndex} |
| `GetWorksheetHyperlinks` | GET | /cells/{name}/worksheets/{sheetName}/hyperlinks |
| `PostWorksheetHyperlink` | POST | /cells/{name}/worksheets/{sheetName}/hyperlinks/{hyperlinkIndex} |
| `PutWorksheetHyperlink` | PUT | /cells/{name}/worksheets/{sheetName}/hyperlinks |

### OleObjectsController (6 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetOleObject` | DELETE | /cells/{name}/worksheets/{sheetName}/oleobjects/{oleObjectIndex} |
| `DeleteWorksheetOleObjects` | DELETE | /cells/{name}/worksheets/{sheetName}/oleobjects |
| `GetWorksheetOleObject` | GET | /cells/{name}/worksheets/{sheetName}/oleobjects/{objectNumber} |
| `GetWorksheetOleObjects` | GET | /cells/{name}/worksheets/{sheetName}/oleobjects |
| `PostUpdateWorksheetOleObject` | POST | /cells/{name}/worksheets/{sheetName}/oleobjects/{oleObjectIndex} |
| `PutWorksheetOleObject` | PUT | /cells/{name}/worksheets/{sheetName}/oleobjects |

### SparklineGroupsController (6 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetSparklineGroup` | DELETE | /cells/{name}/worksheets/{sheetName}/sparklineGroups/{sparklineIndex} |
| `DeleteWorksheetSparklineGroups` | DELETE | /cells/{name}/worksheets/{sheetName}/sparklineGroups |
| `GetWorksheetSparklineGroup` | GET | /cells/{name}/worksheets/{sheetName}/sparklineGroups/{sparklineIndex} |
| `GetWorksheetSparklineGroups` | GET | /cells/{name}/worksheets/{sheetName}/sparklineGroups |
| `PostWorksheetSparklineGroup` | POST | /cells/{name}/worksheets/{sheetName}/sparklineGroups/{sparklineGroupIndex} |
| `PutWorksheetSparklineGroup` | PUT | /cells/{name}/worksheets/{sheetName}/sparklineGroups |

### WorksheetValidationsController (6 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteWorksheetValidation` | DELETE | /cells/{name}/worksheets/{sheetName}/validations/{validationIndex} |
| `DeleteWorksheetValidations` | DELETE | /cells/{name}/worksheets/{sheetName}/validations |
| `GetWorksheetValidation` | GET | /cells/{name}/worksheets/{sheetName}/validations/{validationIndex} |
| `GetWorksheetValidations` | GET | /cells/{name}/worksheets/{sheetName}/validations |
| `PostWorksheetValidation` | POST | /cells/{name}/worksheets/{sheetName}/validations/{validationIndex} |
| `PutWorksheetValidation` | PUT | /cells/{name}/worksheets/{sheetName}/validations |

### BatchController (5 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `PostBatchConvert` | POST | /cells/batch/convert |
| `PostBatchLock` | POST | /cells/batch/lock |
| `PostBatchProtect` | POST | /cells/batch/protect |
| `PostBatchSplit` | POST | /cells/batch/split |
| `PostBatchUnlock` | POST | /cells/batch/unlock |

### FileController (5 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `CopyFile` | PUT | /cells/storage/file/copy/{srcPath} |
| `DeleteFile` | DELETE | /cells/storage/file/{path} |
| `DownloadFile` | GET | /cells/storage/file/{path} |
| `MoveFile` | PUT | /cells/storage/file/move/{srcPath} |
| `UploadFile` | PUT | /cells/storage/file/{path} |

### FolderController (5 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `CopyFolder` | PUT | /cells/storage/folder/copy/{srcPath} |
| `CreateFolder` | PUT | /cells/storage/folder/{path} |
| `DeleteFolder` | DELETE | /cells/storage/folder/{path} |
| `GetFilesList` | GET | /cells/storage/folder/{path} |
| `MoveFolder` | PUT | /cells/storage/folder/move/{srcPath} |

### PropertiesController (5 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `DeleteDocumentProperties` | DELETE | /cells/{name}/documentproperties |
| `DeleteDocumentProperty` | DELETE | /cells/{name}/documentproperties/{propertyName} |
| `GetDocumentProperties` | GET | /cells/{name}/documentproperties |
| `GetDocumentProperty` | GET | /cells/{name}/documentproperties/{propertyName} |
| `PutDocumentProperty` | PUT | /cells/{name}/documentproperties |

### CalculateController (4 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `AggregateCellsByColor` | PUT | /cells/calculate/aggregate/color |
| `AggregateCellsByColor_Deprecated` | PUT | /cells/calculate/aggergate/color |
| `CalculationFormula` | PUT | /cells/calculate/formula |
| `MathCalculate` | PUT | /cells/calculate/math |

### CellsStatusController (4 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `CheckCloudServiceHealth` | GET | /cells/status/check |
| `GetAsposeCellsCloudStatus` | GET | /cells |
| `GetCellsCloudServicesHealthCheck` | GET | /cells |
| `GetCellsCloudServiceStatus` | GET | /cells/status/check |

### ReportController (4 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `FillReport` | PUT | /cells/report/fill |
| `GenerateBatchReport` | PUT | /cells/report/generate/batch |
| `GenerateReport` | PUT | /cells/report/generate |
| `SmartMarkerTemplate` | PUT | /cells/report/smart/template |

### StorageController (4 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `GetDiscUsage` | GET | /cells/storage/disc |
| `GetFileVersions` | GET | /cells/storage/version/{path} |
| `ObjectExists` | GET | /cells/storage/exist/{path} |
| `StorageExists` | GET | /cells/storage/{storageName}/exist |

### ChartAreaController (3 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `GetChartArea` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/chartArea |
| `GetChartAreaBorder` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/chartArea/border |
| `GetChartAreaFillFormat` | GET | /cells/{name}/worksheets/{sheetName}/charts/{chartIndex}/chartArea/fillFormat |

### StatisticalCharactersController (3 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `PostCharacterCount` | POST | /cells/charactercount |
| `PostSpecifyWordsCount` | POST | /cells/specifywordscount |
| `PostWordsCount` | POST | /cells/wordscount |

### DataCheckingController (2 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `CheckWorkbookFormulaErrors` | POST | /cells/checkformulaerrors |
| `CheckWrokbookExternalReference` | POST | /cells/checkexternalreference |

### SpecificationController (2 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `CodegenSpec` | GET | /cells/codegen/spec |
| `Spec` | GET | /cells/swagger/spec |

### AnalyseController (1 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `PostAnalyzeExcel` | POST | /cells/analyze |

### CellsAuthorityController (1 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `PostAccessToken` | POST | /cells/connect/token |

### KeyController (1 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `GetPublicKey` | GET | /cells/publickey |

### TaskController (1 operations)

| Operation | Method | Path |
|-----------|--------|------|
| `PostRunTask` | POST | /cells/task/runtask |

## Common Parameters

Available across most operations (as settable properties):

| Property | PowerShell type | Description |
|----------|-----------------|-------------|
| `Folder` | `[string]` | Remote folder path |
| `StorageName` | `[string]` | Storage name (default: empty) |
| `Password` | `[string]` | File password for encrypted files |
| `Region` | `[string]` | Locale setting (e.g. `en-US`) |

## Error Handling

All failures throw an `SDKError` (derives from `[System.Exception]`):

```powershell
try {
    $response = $client.Do($request)
}
catch [SDKError] {
    Write-Error "SDK Error [$($_.Exception.Code)]: $($_.Exception.Message)"
}
catch {
    Write-Error "Unexpected error: $_"
}
```
