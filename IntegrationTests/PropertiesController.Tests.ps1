using module ../AsposeCellsCloud.psd1

Describe 'PropertiesController' {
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

    It 'GetDocumentProperties' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PropertiesController_GetDocumentProperties.xlsx')
        $null = $client.Do($upload)
        $request = [GetDocumentPropertiesRequest]::new('Book1_PropertiesController_GetDocumentProperties.xlsx')
        $request.Type = 'All'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetDocumentProperty' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PropertiesController_GetDocumentProperty.xlsx')
        $null = $client.Do($upload)
        $request = [GetDocumentPropertyRequest]::new('Book1_PropertiesController_GetDocumentProperty.xlsx', 'Author')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutDocumentProperty' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PropertiesController_PutDocumentProperty.xlsx')
        $null = $client.Do($upload)
        $class1 = [CellsDocumentProperty]::new()
        $class1.Name = 'Author'
        $class1.Value = 'cells developer'
        $request = [PutDocumentPropertyRequest]::new('Book1_PropertiesController_PutDocumentProperty.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteDocumentProperty' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PropertiesController_DeleteDocumentProperty.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteDocumentPropertyRequest]::new('Book1_PropertiesController_DeleteDocumentProperty.xlsx', 'Author')
        $request.Type = 'All'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteDocumentProperties' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PropertiesController_DeleteDocumentProperties.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteDocumentPropertiesRequest]::new('Book1_PropertiesController_DeleteDocumentProperties.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
