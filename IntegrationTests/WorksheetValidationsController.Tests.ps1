using module ../AsposeCellsCloud.psd1

Describe 'WorksheetValidationsController' {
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

    It 'GetWorksheetValidations' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetValidationsController_GetWorksheetValidations.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetValidationsRequest]::new('Book1_WorksheetValidationsController_GetWorksheetValidations.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetValidation' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetValidationsController_GetWorksheetValidation.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetValidationRequest]::new('Book1_WorksheetValidationsController_GetWorksheetValidation.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetValidation' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetValidationsController_PutWorksheetValidation.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetValidationRequest]::new('Book1_WorksheetValidationsController_PutWorksheetValidation.xlsx', 'Sheet1')
        $request.Range = 'A1:C10'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetValidation' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetValidationsController_PostWorksheetValidation.xlsx')
        $null = $client.Do($upload)
        $class1 = [Validation]::new()
        $class1.Formula1 = '=A1'
        $class1.Type = 'Custom'
        $request = [PostWorksheetValidationRequest]::new('Book1_WorksheetValidationsController_PostWorksheetValidation.xlsx', 'Sheet1', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetValidation' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetValidationsController_DeleteWorksheetValidation.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetValidationRequest]::new('Book1_WorksheetValidationsController_DeleteWorksheetValidation.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetValidations' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetValidationsController_DeleteWorksheetValidations.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetValidationsRequest]::new('Book1_WorksheetValidationsController_DeleteWorksheetValidations.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
