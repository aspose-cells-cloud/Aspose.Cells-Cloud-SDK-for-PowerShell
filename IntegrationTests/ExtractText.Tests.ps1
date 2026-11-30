using module ../AsposeCellsCloud.psd1

Describe 'ExtractText' {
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

    It 'ExtractText' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ExtractTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ExtractFirstCharacter', 'F1:F10')
        $request.BeforePosition = 10
        $request.AfterPosition = 0
        $request.Worksheet = 'Bikes'
        $request.Range = 'A1:A10'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExtractTextWithExtractLastCharacter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ExtractTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ExtractLastCharacter', 'F1:F10')
        $request.BeforePosition = 0
        $request.AfterPosition = 10
        $request.Worksheet = 'Bikes'
        $request.Range = 'A1:A10'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ExtractTextWithExtractTextAfter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ExtractTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ExtractTextAfter', 'F1:F10')
        $request.AfterText = 'bikes'
        $request.BeforePosition = 0
        $request.AfterPosition = 0
        $request.Worksheet = 'Bikes'
        $request.Range = 'A1:A10'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
