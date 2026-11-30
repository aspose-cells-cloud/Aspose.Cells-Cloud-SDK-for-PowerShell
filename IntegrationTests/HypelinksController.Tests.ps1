using module ../AsposeCellsCloud.psd1

Describe 'HypelinksController' {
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

    It 'GetWorksheetHyperlinks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_HypelinksController_GetWorksheetHyperlinks.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetHyperlinksRequest]::new('Book1_HypelinksController_GetWorksheetHyperlinks.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetHyperlink' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_HypelinksController_GetWorksheetHyperlink.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetHyperlinkRequest]::new('Book1_HypelinksController_GetWorksheetHyperlink.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetHyperlink' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_HypelinksController_DeleteWorksheetHyperlink.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetHyperlinkRequest]::new('Book1_HypelinksController_DeleteWorksheetHyperlink.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetHyperlink' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_HypelinksController_PostWorksheetHyperlink.xlsx')
        $null = $client.Do($upload)
        $class1 = [Hyperlink]::new()
        $class1.Address = 'https://products.aspose.cloud/cells/'
        $request = [PostWorksheetHyperlinkRequest]::new('Book1_HypelinksController_PostWorksheetHyperlink.xlsx', 'Sheet1', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetHyperlink' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_HypelinksController_PutWorksheetHyperlink.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetHyperlinkRequest]::new('Book1_HypelinksController_PutWorksheetHyperlink.xlsx', 'Sheet1', 1, 1, 2, 3, 'https://products.aspose.cloud/cells/')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetHyperlinks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_HypelinksController_DeleteWorksheetHyperlinks.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetHyperlinksRequest]::new('Book1_HypelinksController_DeleteWorksheetHyperlinks.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
