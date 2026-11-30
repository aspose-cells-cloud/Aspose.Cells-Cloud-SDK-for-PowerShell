using module ../AsposeCellsCloud.psd1

Describe 'ConvertText' {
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

    It 'ConvertText' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ConvertNumberToText')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTextWithConvertCharacters' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ConvertCharacters')
        $request.SourceCharacters = 'Bikes'
        $request.TargetCharacters = 'MOTO'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertTextWithConvertWriteSpace' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [ConvertTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'ConvertWriteSpace')
        $request.TargetCharacters = 'MOTO'
        $request.Worksheet = 'Bikes'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
