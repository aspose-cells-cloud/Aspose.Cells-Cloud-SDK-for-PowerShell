using module ../AsposeCellsCloud.psd1

Describe 'Conversion' {
    BeforeAll {
        $TestData = Join-Path $PSScriptRoot '../testdata'
        $client = [AsposeCellsCloudClient]::new(
            $env:CellsCloudClientId,
            $env:CellsCloudClientSecret,
            $env:CellsCloudApiBaseUrl)
        $hasCreds = -not [string]::IsNullOrEmpty($env:CellsCloudClientId) -and -not [string]::IsNullOrEmpty($env:CellsCloudClientSecret)
        $client.Timeout = 90   # seconds; default 30 times out too often on a slow cloud
        $client.Retries = 1   # transient retry (network/408/429/5xx); never 4xx
    }

    It 'WorkbookSaveAs_CSV' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptionsData]::new()
        $class1.Filename = 'OutResult/PostExcelSaveAs.csv'
        $request = [SaveSpreadsheetAsRequest]::new('Book1_Conversion_WorkbookSaveAs.xlsx', 'csv')
        $request.SaveOptionsData = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptionsData]::new()
        $class1.Filename = 'OutResult/PostExcelSaveAs.pdf'
        $request = [SaveSpreadsheetAsRequest]::new('Book1_Conversion_WorkbookSaveAs.xlsx', 'pdf')
        $request.SaveOptionsData = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'ConvertWorkbook_PNG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertSpreadsheetRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'png')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_SQL' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertSpreadsheetRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'sql')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertSpreadsheetToPdf' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertSpreadsheetToPdfRequest]::new((Join-Path $TestData 'Book1.xlsx'))

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertSpreadsheetToCsv' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertSpreadsheetToCsvRequest]::new((Join-Path $TestData 'Book1.xlsx'))

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertSpreadsheetToJSON' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertSpreadsheetToJsonRequest]::new((Join-Path $TestData 'Book1.xlsx'))

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertSpreadsheetRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'csv')
        $request.OutPath = 'OutResult/ConvertWorkbook.csv'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorksheetToSvg' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertWorksheetToImageRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'svg')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorksheetToPng' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertWorksheetToImageRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'png')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorksheetToTiff' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertWorksheetToImageRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'tiff')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorksheetToPdf' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertWorksheetToPdfRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorksheetToCsv' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertWorksheetToCsvRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorksheetToHtml' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertWorksheetToHtmlRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorksheetToHtmlTable' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertWorksheetToHtmlTableRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTableToSvg' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTableToImageRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'Table13', 'svg')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTableToPng' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTableToImageRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'Table13', 'png')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTableToPdf' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTableToPdfRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'Table13')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTableToCsv' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTableToCsvRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'Table13')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTableToHtml' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTableToHtmlRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'Table13')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTableToJson' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTableToJsonRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'Table13')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertRangeToImage' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertRangeToImageRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'B2:F10', 'svg')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertRangeToPdf' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertRangeToPdfRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'A1:F10')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertRangeToCsv' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertRangeToCsvRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'A1:F10')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertRangeToHtml' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertRangeToHtmlRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'A1:F10')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertRangeToJson' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertRangeToJsonRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'Sheet2', 'A1:F10')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertChartToImage' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertChartToImageRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'Sales', 0, 'svg')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertChartToPdf' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertChartToPdfRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'Sales', 0)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExportSpreadsheetAsFormat_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion_ExportSpreadsheetAsFormat.xlsx')
        $null = $client.Do($upload)
        $request = [ExportSpreadsheetAsFormatRequest]::new('Book1_Conversion_ExportSpreadsheetAsFormat.xlsx', 'pdf')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExportSpreadsheetAsFormat_PPTX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion_ExportSpreadsheetAsFormat.xlsx')
        $null = $client.Do($upload)
        $request = [ExportSpreadsheetAsFormatRequest]::new('Book1_Conversion_ExportSpreadsheetAsFormat.xlsx', 'pptx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExportSpreadsheetAsFormat_JSON' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion_ExportSpreadsheetAsFormat.xlsx')
        $null = $client.Do($upload)
        $request = [ExportSpreadsheetAsFormatRequest]::new('Book1_Conversion_ExportSpreadsheetAsFormat.xlsx', 'json')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExportWorksheetAsFormat' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'TestData/In/EmployeeSalesSummary_Conversion_ExportWorksheetAsFormat.xlsx')
        $null = $client.Do($upload)
        $request = [ExportWorksheetAsFormatRequest]::new('EmployeeSalesSummary.xlsx', 'Sales', 'svg')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExportChartAsFormat' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'TestData/In/EmployeeSalesSummary_Conversion_ExportChartAsFormat.xlsx')
        $null = $client.Do($upload)
        $request = [ExportChartAsFormatRequest]::new('EmployeeSalesSummary.xlsx', 'Sales', 0, 'svg')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExportTableAsFormat' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'TestData/In/TestTables_Conversion_ExportTableAsFormat.xlsx')
        $null = $client.Do($upload)
        $request = [ExportTableAsFormatRequest]::new('TestTables.xlsx', 'Sheet2', 'Table13', 'svg')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExportRangeAsFormat' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'TestData/In/EmployeeSalesSummary_Conversion_ExportRangeAsFormat.xlsx')
        $null = $client.Do($upload)
        $request = [ExportRangeAsFormatRequest]::new('EmployeeSalesSummary.xlsx', 'Sales', 'A1:F16', 'svg')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
