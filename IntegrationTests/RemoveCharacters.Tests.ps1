using module ../AsposeCellsCloud.psd1

Describe 'RemoveCharacters' {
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

    It 'RemoveCharacters' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [RemoveCharactersRequest]::new((Join-Path $TestData 'BookText.xlsx'))
        $request.RemoveTextMethod = 'RemoveCharacterSets'
        $request.CharacterSets = 'NonPrintingCharacters'
        $request.Worksheet = 'Text'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'RemoveDuplicateSubstrings' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [RemoveDuplicateSubstringsRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'Space')
        $request.Worksheet = 'Text'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'RemoveCharactersWithFirstNCharacters' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [RemoveCharactersByPositionRequest]::new((Join-Path $TestData 'BookText.xlsx'))
        $request.TheFirstNCharacters = 5
        $request.TheLastNCharacters = 3
        $request.Worksheet = 'Text'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'RemoveCharactersWithAllCharactersBeforeText' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [RemoveCharactersByPositionRequest]::new((Join-Path $TestData 'BookText.xlsx'))
        $request.TheFirstNCharacters = 0
        $request.TheLastNCharacters = 0
        $request.AllCharactersBeforeText = 'Designed'
        $request.AllCharactersAfterText = 'distance'
        $request.Worksheet = 'Text'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'RemoveCharactersByPosition' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [RemoveCharactersByPositionRequest]::new((Join-Path $TestData 'BookText.xlsx'))
        $request.TheFirstNCharacters = 5
        $request.TheLastNCharacters = 3

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
