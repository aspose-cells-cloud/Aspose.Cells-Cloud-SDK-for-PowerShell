using module ../AsposeCellsCloud.psd1

Describe 'SplitText' {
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

    It 'SplitText' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [SplitTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'Comma')
        $request.KeepDelimitersInResultingCells = $true
        $request.KeepDelimitersPosition = 'BeforeText'
        $request.HowToSplit = 'SplitToColumns'
        $request.Worksheet = 'Bikes'
        $request.Range = 'A1:A10'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
