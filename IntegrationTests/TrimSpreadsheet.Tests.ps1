using module ../AsposeCellsCloud.psd1

Describe 'TrimSpreadsheet' {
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

    It 'TrimCharacter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [TrimCharacterRequest]::new((Join-Path $TestData 'BookText.xlsx'))
        $request.TrimLeading = $true
        $request.TrimTrailing = $true
        $request.TrimSpaceBetweenWordTo1 = $true
        $request.TrimNonBreakingSpaces = $true
        $request.RemoveExtraLineBreaks = $true
        $request.RemoveAllLineBreaks = $true

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'StartTrimCharacter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [TrimCharacterRequest]::new((Join-Path $TestData 'BookText.xlsx'))
        $request.TrimLeading = $true
        $request.TrimTrailing = $false
        $request.TrimSpaceBetweenWordTo1 = $false
        $request.TrimNonBreakingSpaces = $true
        $request.RemoveExtraLineBreaks = $true
        $request.RemoveAllLineBreaks = $true

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
