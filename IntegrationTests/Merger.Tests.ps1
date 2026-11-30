using module ../AsposeCellsCloud.psd1

Describe 'Merger' {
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

    It 'MergeRemoteSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'TestData/In/BookText_Merger_MergeRemoteSpreadsheet.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Merger_MergeRemoteSpreadsheet.xlsx')
        $null = $client.Do($upload)
        $request = [MergeRemoteSpreadsheetRequest]::new('BookText_Merger_MergeRemoteSpreadsheet.xlsx', 'TestData/In/Book1_Merger_MergeRemoteSpreadsheet.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
