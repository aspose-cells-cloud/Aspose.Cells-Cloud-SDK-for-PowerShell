using module ../AsposeCellsCloud.psd1

Describe 'Management' {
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

    It 'CreateSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [CreateSpreadsheetRequest]::new()
        $request.Format = 'xlsx'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'CreateSpreadsheetWithTemplate' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [CreateSpreadsheetRequest]::new()
        $request.Format = 'pdf'
        $request.Template = 'SalesDataComparisonXLSX'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'AddWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [AddWorksheetToSpreadsheetRequest]::new((Join-Path $TestData 'AggregateCellsByColor.xlsx'))
        $request.SheetType = 'Worksheet'
        $request.Position = 1

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'DeleteWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [DeleteWorksheetFromSpreadsheetRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'Sales')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'RenameWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [RenameWorksheetInSpreadsheetRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'Sales', 'SalesData')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'MoveWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [MoveWorksheetInSpreadsheetRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'Sales', 1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'CompressSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [CompressSpreadsheetRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 9)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'RepairSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [RepairSpreadsheetRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'))

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetMergedCellsInRemotedWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'TestData/In/EmployeeSalesSummary_Management_GetMergedCellsInRemotedWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [GetMergedCellsInRemotedWorksheetRequest]::new('EmployeeSalesSummary_Management_GetMergedCellsInRemotedWorksheet.xlsx', 'Sales')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetMergedCellsInWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [GetMergedCellsInWorksheetRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'), 'Sales')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
