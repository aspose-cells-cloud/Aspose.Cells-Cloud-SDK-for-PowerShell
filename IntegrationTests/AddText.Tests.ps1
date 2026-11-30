using module ../AsposeCellsCloud.psd1

Describe 'AddText' {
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

    It 'AddText' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [AddTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'New', 'AtTheBeginning')
        $request.SelectText = 'text'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'AddTextSkipEmptyCells' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [AddTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'New', 'AtTheBeginning')
        $request.SkipEmptyCells = $true
        $request.Worksheet = 'Bikes'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'AddTextInRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [AddTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'New', 'AtTheBeginning')
        $request.SkipEmptyCells = $true
        $request.Worksheet = 'Bikes'
        $request.Range = 'A1:B15'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'AddTextBeforeText' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [AddTextRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'New', 'BeforeText')
        $request.SelectText = 'bike'
        $request.Worksheet = 'Bikes'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
