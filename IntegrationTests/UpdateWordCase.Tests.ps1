using module ../AsposeCellsCloud.psd1

Describe 'UpdateWordCase' {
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

    It 'UpdateWordCase' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [UpdateWordCaseRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ProperCase')
        $request.Worksheet = 'Bikes'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'UpdateWordCaseInRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [UpdateWordCaseRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ProperCase')
        $request.Worksheet = 'Bikes'
        $request.Range = 'A1:B15'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'UpdateWordCaseInSpreadsheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [UpdateWordCaseRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ProperCase')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
