using module ../AsposeCellsCloud.psd1

Describe 'Splitter' {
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

    It 'SplitLocalFile' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SplitSpreadsheetRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.OutFormat = 'PDF'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SplitLocalFileToRemoteFolder' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SplitSpreadsheetRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.OutFormat = 'PDF'
        $request.OutPath = 'TestData/Out'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'SplitFileInRemote' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SplitRemoteSpreadsheetRequest]::new('Book1.xlsx')
        $request.Folder = 'TestData/In'
        $request.OutFormat = 'PDF'
        $request.OutPath = 'TestData/Out'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
