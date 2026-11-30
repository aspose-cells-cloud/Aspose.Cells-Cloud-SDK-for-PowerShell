using module ../AsposeCellsCloud.psd1

Describe 'PivotTablesController' {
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

    It 'GetWorksheetPivotTables' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_GetWorksheetPivotTables.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetPivotTablesRequest]::new('TestCase_PivotTablesController_GetWorksheetPivotTables.xlsx', 'Sheet4')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetPivotTable' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_GetWorksheetPivotTable.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetPivotTableRequest]::new('TestCase_PivotTablesController_GetWorksheetPivotTable.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetPivotTableField' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_GetPivotTableField.xlsx')
        $null = $client.Do($upload)
        $request = [GetPivotTableFieldRequest]::new('TestCase_PivotTablesController_GetPivotTableField.xlsx', 'Sheet4', 0, 0, 'Row')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetPivotTableFilters' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_GetWorksheetPivotTableFilters.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetPivotTableFiltersRequest]::new('TestCase_PivotTablesController_GetWorksheetPivotTableFilters.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetPivotTable' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PutWorksheetPivotTable.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetPivotTableRequest]::new('TestCase_PivotTablesController_PutWorksheetPivotTable.xlsx', 'Sheet4')
        $request.Folder = 'TestData/In'
        $request.SourceData = '=Sheet1!C6:E13'
        $request.DestCellName = 'C1'
        $request.TableName = 'TestPivot'
        $request.UseSameSource = $true

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutPivotTableField' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PutPivotTableField.xlsx')
        $null = $client.Do($upload)
        $class1 = [PivotTableFieldRequest]::new()
        $class1.Data = @(0)
        $request = [PutPivotTableFieldRequest]::new('TestCase_PivotTablesController_PutPivotTableField.xlsx', 'Sheet4', 0, 'Row', $class1)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostPivotTableFieldHideItem' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostPivotTableFieldHideItem.xlsx')
        $null = $client.Do($upload)
        $request = [PostPivotTableFieldHideItemRequest]::new('TestCase_PivotTablesController_PostPivotTableFieldHideItem.xlsx', 'Sheet4', 0, 'Row', 0, 1, $true)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostPivotTableFieldMoveTo' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostPivotTableFieldMoveTo.xlsx')
        $null = $client.Do($upload)
        $request = [PostPivotTableFieldMoveToRequest]::new('TestCase_PivotTablesController_PostPivotTableFieldMoveTo.xlsx', 'Sheet4', 0, 0, 'Row', 'Column')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostPivotTableCellStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostPivotTableCellStyle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Style]::new()
        $class2 = [Font]::new()
        $class2.Size = 16
        $class1.Font = $class2
        $request = [PostPivotTableCellStyleRequest]::new('TestCase_PivotTablesController_PostPivotTableCellStyle.xlsx', 'Sheet4', 0, 1, 1, $class1)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostPivotTableStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostPivotTableStyle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Style]::new()
        $class2 = [Font]::new()
        $class2.Size = 16
        $class1.Font = $class2
        $request = [PostPivotTableStyleRequest]::new('TestCase_PivotTablesController_PostPivotTableStyle.xlsx', 'Sheet4', 0, $class1)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostPivotTableUpdatePivotFields' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostPivotTableUpdatePivotFields.xlsx')
        $null = $client.Do($upload)
        $class1 = [PivotField]::new()
        $class1.ShowCompact = $true
        $request = [PostPivotTableUpdatePivotFieldsRequest]::new('TestCase_PivotTablesController_PostPivotTableUpdatePivotFields.xlsx', 'Sheet4', 0, 'Row', $class1)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostPivotTableUpdatePivotField' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostPivotTableUpdatePivotField.xlsx')
        $null = $client.Do($upload)
        $class1 = [PivotField]::new()
        $class1.ShowCompact = $true
        $request = [PostPivotTableUpdatePivotFieldRequest]::new('TestCase_PivotTablesController_PostPivotTableUpdatePivotField.xlsx', 'Sheet4', 0, 0, 'Row', $class1)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetPivotTableCalculate' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostWorksheetPivotTableCalculate.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetPivotTableCalculateRequest]::new('TestCase_PivotTablesController_PostWorksheetPivotTableCalculate.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetPivotTableMove' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_PostWorksheetPivotTableMove.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetPivotTableMoveRequest]::new('TestCase_PivotTablesController_PostWorksheetPivotTableMove.xlsx', 'Sheet4', 0)
        $request.Row = 1
        $request.Column = 1
        $request.DestCellName = 'C10'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetPivotTables' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_DeleteWorksheetPivotTables.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetPivotTablesRequest]::new('TestCase_PivotTablesController_DeleteWorksheetPivotTables.xlsx', 'Sheet4')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetPivotTable' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_DeleteWorksheetPivotTable.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetPivotTableRequest]::new('TestCase_PivotTablesController_DeleteWorksheetPivotTable.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeletePivotTableField' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_DeletePivotTableField.xlsx')
        $null = $client.Do($upload)
        $class1 = [PivotTableFieldRequest]::new()
        $class1.Data = @(0)
        $request = [DeletePivotTableFieldRequest]::new('TestCase_PivotTablesController_DeletePivotTableField.xlsx', 'Sheet4', 0, 'Row', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetPivotTableFilters' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_DeleteWorksheetPivotTableFilters.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetPivotTableFiltersRequest]::new('TestCase_PivotTablesController_DeleteWorksheetPivotTableFilters.xlsx', 'Sheet3', 0)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetPivotTableFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_PivotTablesController_DeleteWorksheetPivotTableFilter.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetPivotTableFilterRequest]::new('TestCase_PivotTablesController_DeleteWorksheetPivotTableFilter.xlsx', 'Sheet3', 0, 0)
        $request.NeedReCalculate = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
