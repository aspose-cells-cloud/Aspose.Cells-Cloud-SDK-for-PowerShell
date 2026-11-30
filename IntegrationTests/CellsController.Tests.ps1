using module ../AsposeCellsCloud.psd1

Describe 'CellsController' {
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

    It 'PostClearContents' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostClearContents.xlsx')
        $null = $client.Do($upload)
        $request = [PostClearContentsRequest]::new('Book1_CellsController_PostClearContents.xlsx', 'Sheet1')
        $request.Range = 'A1:C10'
        $request.StartRow = 1
        $request.StartColumn = 1
        $request.EndRow = 3
        $request.EndColumn = 3
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostClearFormats' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostClearFormats.xlsx')
        $null = $client.Do($upload)
        $request = [PostClearFormatsRequest]::new('Book1_CellsController_PostClearFormats.xlsx', 'Sheet1')
        $request.Range = 'A1:C10'
        $request.StartRow = 1
        $request.StartColumn = 1
        $request.EndRow = 3
        $request.EndColumn = 3
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUpdateWorksheetRangeStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostUpdateWorksheetRangeStyle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Style]::new()
        $class2 = [Font]::new()
        $class2.Size = 16
        $class1.Font = $class2
        $request = [PostUpdateWorksheetRangeStyleRequest]::new('Book1_CellsController_PostUpdateWorksheetRangeStyle.xlsx', 'Sheet1', 'A1:C10', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetMerge' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostWorksheetMerge.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetMergeRequest]::new('Book1_CellsController_PostWorksheetMerge.xlsx', 'Sheet1', 1, 1, 4, 4)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetUnmerge' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostWorksheetUnmerge.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetUnmergeRequest]::new('Book1_CellsController_PostWorksheetUnmerge.xlsx', 'Sheet1', 1, 1, 4, 4)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetCells' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetWorksheetCells.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetCellsRequest]::new('Book1_CellsController_GetWorksheetCells.xlsx', 'Sheet1')
        $request.Offest = 1
        $request.Count = 10
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetCell' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetWorksheetCell.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetCellRequest]::new('Book1_CellsController_GetWorksheetCell.xlsx', 'Sheet1', 'A1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorksheetCellStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetWorksheetCellStyle.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetCellStyleRequest]::new('Book1_CellsController_GetWorksheetCellStyle.xlsx', 'Sheet1', 'A1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellSetValue' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostWorksheetCellSetValue.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetCellSetValueRequest]::new('Book1_CellsController_PostWorksheetCellSetValue.xlsx', 'Sheet1', 'A1')
        $request.Value = '1'
        $request.Type = 'int'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUpdateWorksheetCellStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostUpdateWorksheetCellStyle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Style]::new()
        $class2 = [Font]::new()
        $class2.Size = 16
        $class1.Font = $class2
        $request = [PostUpdateWorksheetCellStyleRequest]::new('Book1_CellsController_PostUpdateWorksheetCellStyle.xlsx', 'Sheet1', 'A1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostSetCellRangeValue' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostSetCellRangeValue.xlsx')
        $null = $client.Do($upload)
        $request = [PostSetCellRangeValueRequest]::new('Book1_CellsController_PostSetCellRangeValue.xlsx', 'Sheet1', 'A1:C10', 'Test', 'string')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostCopyCellIntoCell' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostCopyCellIntoCell.xlsx')
        $null = $client.Do($upload)
        $request = [PostCopyCellIntoCellRequest]::new('Book1_CellsController_PostCopyCellIntoCell.xlsx', 'C1', 'Sheet1', 'Sheet2')
        $request.Cellname = 'A1'
        $request.Row = 1
        $request.Column = 1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetCellHtmlString' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetCellHtmlString.xlsx')
        $null = $client.Do($upload)
        $request = [GetCellHtmlStringRequest]::new('Book1_CellsController_GetCellHtmlString.xlsx', 'Sheet1', 'A1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostSetCellHtmlString' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostSetCellHtmlString.xlsx')
        $null = $client.Do($upload)
        $request = [PostSetCellHtmlStringRequest]::new('Book1_CellsController_PostSetCellHtmlString.xlsx', 'Sheet1', 'A1', '<b>Hello</b>')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostCellCalculate' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostCellCalculate.xlsx')
        $null = $client.Do($upload)
        $class1 = [CalculationOptions]::new()
        $class1.Recursive = $true
        $class1.IgnoreError = $true
        $request = [PostCellCalculateRequest]::new('Book1_CellsController_PostCellCalculate.xlsx', 'Sheet1', 'A1')
        $request.Options = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostCellCharacters' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostCellCharacters.xlsx')
        $null = $client.Do($upload)
        $class1 = [FontSetting]::new()
        $class1.Length = 5
        $class1.StartIndex = 0
        $class2 = [Font]::new()
        $class2.IsBold = $true
        $class2.Size = 16
        $class1.Font = $class2
        $request = [PostCellCharactersRequest]::new('Book1_CellsController_PostCellCharacters.xlsx', 'Sheet1', 'E36')
        $request.Options = @($class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetColumnsRequest]::new()
        $request.Name = 'Book1_CellsController_GetWorksheetColumns.xlsx'
        $request.SheetName = 'Sheet1'
        $request.Offset = 1
        $request.Count = 10
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostSetWorksheetColumnWidth' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostSetWorksheetColumnWidth.xlsx')
        $null = $client.Do($upload)
        $request = [PostSetWorksheetColumnWidthRequest]::new('Book1_CellsController_PostSetWorksheetColumnWidth.xlsx', 'Sheet1', 1, 10.9)
        $request.Count = 10
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetColumn' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetWorksheetColumn.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetColumnRequest]::new('Book1_CellsController_GetWorksheetColumn.xlsx', 'Sheet1', 1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutInsertWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PutInsertWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PutInsertWorksheetColumnsRequest]::new('Book1_CellsController_PutInsertWorksheetColumns.xlsx', 'Sheet1', 1, 10)
        $request.UpdateReference = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_DeleteWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetColumnsRequest]::new('Book1_CellsController_DeleteWorksheetColumns.xlsx', 'Sheet1', 1, 10, $true)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostHideWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostHideWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PostHideWorksheetColumnsRequest]::new('Book1_CellsController_PostHideWorksheetColumns.xlsx', 'Sheet1', 1, 10)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUnhideWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostUnhideWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PostUnhideWorksheetColumnsRequest]::new('Book1_CellsController_PostUnhideWorksheetColumns.xlsx', 'Sheet1', 1, 10)
        $request.Width = 10.9
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostGroupWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostGroupWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PostGroupWorksheetColumnsRequest]::new('Book1_CellsController_PostGroupWorksheetColumns.xlsx', 'Sheet1', 1, 9)
        $request.Hide = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUngroupWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostUngroupWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PostUngroupWorksheetColumnsRequest]::new('Book1_CellsController_PostUngroupWorksheetColumns.xlsx', 'Sheet1', 1, 9)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostCopyWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostCopyWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PostCopyWorksheetColumnsRequest]::new('Book1_CellsController_PostCopyWorksheetColumns.xlsx', 'Sheet1', 1, 19, 8)
        $request.Worksheet = 'Sheet2'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostColumnStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostColumnStyle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Style]::new()
        $class2 = [Font]::new()
        $class2.Size = 16
        $class1.Font = $class2
        $request = [PostColumnStyleRequest]::new('Book1_CellsController_PostColumnStyle.xlsx', 'Sheet1', 1, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetRowsRequest]::new('Book1_CellsController_GetWorksheetRows.xlsx', 'Sheet1')
        $request.Offset = 1
        $request.Count = 10
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetRow' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_GetWorksheetRow.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetRowRequest]::new('Book1_CellsController_GetWorksheetRow.xlsx', 'Sheet1', 1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetRow' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_DeleteWorksheetRow.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetRowRequest]::new('Book1_CellsController_DeleteWorksheetRow.xlsx', 'Sheet1', 1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_DeleteWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetRowsRequest]::new('Book1_CellsController_DeleteWorksheetRows.xlsx', 'Sheet1', 1)
        $request.TotalRows = 10
        $request.UpdateReference = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutInsertWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PutInsertWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [PutInsertWorksheetRowsRequest]::new('Book1_CellsController_PutInsertWorksheetRows.xlsx', 'Sheet1', 1)
        $request.TotalRows = 10
        $request.UpdateReference = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutInsertWorksheetRow' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PutInsertWorksheetRow.xlsx')
        $null = $client.Do($upload)
        $request = [PutInsertWorksheetRowRequest]::new('Book1_CellsController_PutInsertWorksheetRow.xlsx', 'Sheet1', 1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUpdateWorksheetRow' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostUpdateWorksheetRow.xlsx')
        $null = $client.Do($upload)
        $request = [PostUpdateWorksheetRowRequest]::new('Book1_CellsController_PostUpdateWorksheetRow.xlsx', 'Sheet1', 1)
        $request.Height = 10.8
        $request.Count = 9
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostHideWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostHideWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [PostHideWorksheetRowsRequest]::new('Book1_CellsController_PostHideWorksheetRows.xlsx', 'Sheet1', 1, 6)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUnhideWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostUnhideWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [PostUnhideWorksheetRowsRequest]::new('Book1_CellsController_PostUnhideWorksheetRows.xlsx', 'Sheet1', 1, 8)
        $request.Height = 10.9
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostGroupWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostGroupWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [PostGroupWorksheetRowsRequest]::new('Book1_CellsController_PostGroupWorksheetRows.xlsx', 'Sheet1', 1, 9)
        $request.Hide = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUngroupWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostUngroupWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [PostUngroupWorksheetRowsRequest]::new('Book1_CellsController_PostUngroupWorksheetRows.xlsx', 'Sheet1', 1, 9)
        $request.IsAll = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostCopyWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostCopyWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [PostCopyWorksheetRowsRequest]::new('Book1_CellsController_PostCopyWorksheetRows.xlsx', 'Sheet1', 1, 12, 5)
        $request.Worksheet = 'Sheet2'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostRowStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_CellsController_PostRowStyle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Style]::new()
        $class2 = [Font]::new()
        $class2.Size = 16
        $class1.Font = $class2
        $request = [PostRowStyleRequest]::new('Book1_CellsController_PostRowStyle.xlsx', 'Sheet1', 1, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
