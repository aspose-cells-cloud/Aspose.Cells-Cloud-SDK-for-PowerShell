using module ../AsposeCellsCloud.psd1

Describe 'ConditionalFormattingsController' {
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

    It 'GetWorksheetConditionalFormattings' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_GetWorksheetConditionalFormattings.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetConditionalFormattingsRequest]::new('Book1_ConditionalFormattingsController_GetWorksheetConditionalFormattings.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetConditionalFormatting' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_GetWorksheetConditionalFormatting.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetConditionalFormattingRequest]::new('Book1_ConditionalFormattingsController_GetWorksheetConditionalFormatting.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetConditionalFormatting' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_PutWorksheetConditionalFormatting.xlsx')
        $null = $client.Do($upload)
        $class1 = [FormatCondition]::new()
        $class1.Type = 'CellValue'
        $class1.Operator = 'Between'
        $class1.Formula1 = 'v1'
        $class1.Formula2 = 'v2'
        $request = [PutWorksheetConditionalFormattingRequest]::new('Book1_ConditionalFormattingsController_PutWorksheetConditionalFormatting.xlsx', 'Sheet1', $class1, 'A1:C10')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetFormatCondition' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_PutWorksheetFormatCondition.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetFormatConditionRequest]::new('Book1_ConditionalFormattingsController_PutWorksheetFormatCondition.xlsx', 'Sheet1', 0, 'A1:C10', 'CellValue', 'Between', 'v1', 'v2')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetFormatConditionArea' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_PutWorksheetFormatConditionArea.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetFormatConditionAreaRequest]::new('Book1_ConditionalFormattingsController_PutWorksheetFormatConditionArea.xlsx', 'Sheet1', 0, 'A1:C10')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetFormatConditionCondition' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_PutWorksheetFormatConditionCondition.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetFormatConditionConditionRequest]::new('Book1_ConditionalFormattingsController_PutWorksheetFormatConditionCondition.xlsx', 'Sheet1', 0, 'CellValue', 'Between', 'v1', 'v2')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetConditionalFormattings' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_DeleteWorksheetConditionalFormattings.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetConditionalFormattingsRequest]::new('Book1_ConditionalFormattingsController_DeleteWorksheetConditionalFormattings.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetConditionalFormatting' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_DeleteWorksheetConditionalFormatting.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetConditionalFormattingRequest]::new('Book1_ConditionalFormattingsController_DeleteWorksheetConditionalFormatting.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetConditionalFormattingArea' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ConditionalFormattingsController_DeleteWorksheetConditionalFormattingArea.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetConditionalFormattingAreaRequest]::new('Book1_ConditionalFormattingsController_DeleteWorksheetConditionalFormattingArea.xlsx', 'Sheet1', 1, 1, 4, 6)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
