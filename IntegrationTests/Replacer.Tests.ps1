using module ../AsposeCellsCloud.psd1

Describe 'Replacer' {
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

    It 'ReplaceTextInLocalFile' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ReplaceSpreadsheetContentRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'Bike', '****')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ReplaceTextFromWorksheetInLocalFile' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ReplaceSpreadsheetContentRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'Bike', '****')
        $request.Worksheet = 'Sales'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ReplaceTextInRemoteRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'TestData/In/BookText_Replacer_ReplaceTextInRemoteRange.xlsx')
        $null = $client.Do($upload)
        $request = [ReplaceContentInRemoteRangeRequest]::new('BookText_Replacer_ReplaceTextInRemoteRange.xlsx', 'Bike', '****', 'Sales', 'A1:A10')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
