using module ../AsposeCellsCloud.psd1

Describe 'Searcher' {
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

    It 'SearchTextInLocalFile' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SearchSpreadsheetContentRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'Bike')
        $request.IgnoringCase = $false

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchTextFromWorksheetInLocalFile' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SearchSpreadsheetContentRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'Bike')
        $request.IgnoringCase = $false
        $request.Worksheet = 'Sales'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchTextInRemoteSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'TestData/In/BookText_Searcher_SearchTextInRemoteSpreadsheet.xlsx')
        $null = $client.Do($upload)
        $request = [SearchContentInRemoteSpreadsheetRequest]::new('BookText_Searcher_SearchTextInRemoteSpreadsheet.xlsx', 'Bike')
        $request.IgnoringCase = $false
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchTextInRemoteRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'TestData/In/BookText_Searcher_SearchTextInRemoteRange.xlsx')
        $null = $client.Do($upload)
        $request = [SearchContentInRemoteRangeRequest]::new('BookText_Searcher_SearchTextInRemoteRange.xlsx', 'Sales', 'A1:A10', 'Bike')
        $request.IgnoringCase = $false
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchSpreadsheetBrokenLinks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SearchSpreadsheetBrokenLinksRequest]::new((Join-Path $TestData 'BookFormula.xlsx'))

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchBrokenLinksInRemoteSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookFormula.xlsx'), 'TestData/In/BookFormula_Searcher_SearchBrokenLinksInRemoteSpreadsheet.xlsx')
        $null = $client.Do($upload)
        $request = [SearchBrokenLinksInRemoteSpreadsheetRequest]::new('BookFormula_Searcher_SearchBrokenLinksInRemoteSpreadsheet.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchBrokenLinksInRemoteWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookFormula.xlsx'), 'TestData/In/BookFormula_Searcher_SearchBrokenLinksInRemoteWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [SearchBrokenLinksInRemoteWorksheetRequest]::new('BookFormula_Searcher_SearchBrokenLinksInRemoteWorksheet.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchBrokenLinksInRemoteRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookFormula.xlsx'), 'TestData/In/BookFormula_Searcher_SearchBrokenLinksInRemoteRange.xlsx')
        $null = $client.Do($upload)
        $request = [SearchBrokenLinksInRemoteRangeRequest]::new('BookFormula_Searcher_SearchBrokenLinksInRemoteRange.xlsx', 'Sheet1', 'A1:F40')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchAllTextItemsInRemoteSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookFormula.xlsx'), 'TestData/In/BookFormula_Searcher_SearchAllTextItemsInRemoteSpreadsheet.xlsx')
        $null = $client.Do($upload)
        $request = [SearchAllTextItemsInRemoteSpreadsheetRequest]::new('BookFormula_Searcher_SearchAllTextItemsInRemoteSpreadsheet.xlsx', 'TestData/In')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SearchSpreadsheetAllTextItems' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SearchSpreadsheetAllTextItemsRequest]::new((Join-Path $TestData 'EmployeeSalesSummary.xlsx'))

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
