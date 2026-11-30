using module ../AsposeCellsCloud.psd1

Describe 'WorksheetController' {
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

    It 'GetWorksheets' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheets.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetsRequest]::new('Book1_WorksheetController_GetWorksheets.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetWithFormat' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetWithFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetWithFormatRequest]::new('Book1_WorksheetController_GetWorksheetWithFormat.xlsx', 'Sheet1')
        $request.Format = 'png'
        $request.PageIndex = 0
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PutChangeVisibilityWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutChangeVisibilityWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [PutChangeVisibilityWorksheetRequest]::new('Book1_WorksheetController_PutChangeVisibilityWorksheet.xlsx', 'Sheet1', $true)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutActiveWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutActiveWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [PutActiveWorksheetRequest]::new('Book1_WorksheetController_PutActiveWorksheet.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutInsertNewWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutInsertNewWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [PutInsertNewWorksheetRequest]::new('Book1_WorksheetController_PutInsertNewWorksheet.xlsx', 'Sheet1', 1, 'VB')
        $request.Newsheetname = 'VBASheet'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutAddNewWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutAddNewWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [PutAddNewWorksheetRequest]::new('Book1_WorksheetController_PutAddNewWorksheet.xlsx', 'Sheet1')
        $request.Position = 0
        $request.Sheettype = 'VB'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_DeleteWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetRequest]::new('Book1_WorksheetController_DeleteWorksheet.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheets' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_DeleteWorksheets.xlsx')
        $null = $client.Do($upload)
        $class1 = [MatchConditionRequest]::new()
        $class1.RegexPattern = '{*}'
        $request = [DeleteWorksheetsRequest]::new('Book1_WorksheetController_DeleteWorksheets.xlsx')
        $request.MatchCondition = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostMoveWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostMoveWorksheet.xlsx')
        $null = $client.Do($upload)
        $class1 = [WorksheetMovingRequest]::new()
        $class1.DestinationWorksheet = 'Sheet4'
        $class1.Position = 'After'
        $request = [PostMoveWorksheetRequest]::new('Book1_WorksheetController_PostMoveWorksheet.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutProtectWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutProtectWorksheet.xlsx')
        $null = $client.Do($upload)
        $class1 = [ProtectSheetParameter]::new()
        $class1.ProtectionType = 'ALL'
        $class1.Password = '123'
        $request = [PutProtectWorksheetRequest]::new('Book1_WorksheetController_PutProtectWorksheet.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteUnprotectWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_DeleteUnprotectWorksheet.xlsx')
        $null = $client.Do($upload)
        $class1 = [ProtectSheetParameter]::new()
        $class1.ProtectionType = 'ALL'
        $class1.Password = '123'
        $request = [DeleteUnprotectWorksheetRequest]::new('Book1_WorksheetController_DeleteUnprotectWorksheet.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetTextItems' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetTextItems.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetTextItemsRequest]::new('Book1_WorksheetController_GetWorksheetTextItems.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetComments' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetComments.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetCommentsRequest]::new('Book1_WorksheetController_GetWorksheetComments.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetComment' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetComment.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetCommentRequest]::new('Book1_WorksheetController_GetWorksheetComment.xlsx', 'Sheet1', 'B3')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetComment' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutWorksheetComment.xlsx')
        $null = $client.Do($upload)
        $class1 = [Comment]::new()
        $class1.Author = 'aspose cells developer'
        $class1.Note = 'aspose cells cloud api add comment.'
        $request = [PutWorksheetCommentRequest]::new('Book1_WorksheetController_PutWorksheetComment.xlsx', 'Sheet1', 'C1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetComment' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostWorksheetComment.xlsx')
        $null = $client.Do($upload)
        $class1 = [Comment]::new()
        $class1.Author = 'aspose cells developer'
        $class1.Note = 'aspose cells cloud api update comment.'
        $request = [PostWorksheetCommentRequest]::new('Book1_WorksheetController_PostWorksheetComment.xlsx', 'Sheet1', 'B3', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetComment' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_DeleteWorksheetComment.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetCommentRequest]::new('Book1_WorksheetController_DeleteWorksheetComment.xlsx', 'Sheet1', 'B3')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetComments' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_DeleteWorksheetComments.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetCommentsRequest]::new('Book1_WorksheetController_DeleteWorksheetComments.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetMergedCells' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetMergedCells.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetMergedCellsRequest]::new('Book1_WorksheetController_GetWorksheetMergedCells.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetMergedCell' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetMergedCell.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetMergedCellRequest]::new('Book1_WorksheetController_GetWorksheetMergedCell.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetCalculateFormula' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetCalculateFormula.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetCalculateFormulaRequest]::new('Book1_WorksheetController_GetWorksheetCalculateFormula.xlsx', 'Sheet1', '=NOW()')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCalculateFormula' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostWorksheetCalculateFormula.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetCalculateFormulaRequest]::new('Book1_WorksheetController_PostWorksheetCalculateFormula.xlsx', 'Sheet1', '=NOW()')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetTextSearch' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostWorksheetTextSearch.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetTextSearchRequest]::new('Book1_WorksheetController_PostWorksheetTextSearch.xlsx', 'Sheet1', '123')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetTextReplace' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostWorksheetTextReplace.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetTextReplaceRequest]::new('Book1_WorksheetController_PostWorksheetTextReplace.xlsx', 'Sheet1', '123', '456')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetRangeSort' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostWorksheetRangeSort.xlsx')
        $null = $client.Do($upload)
        $class1 = [DataSorter]::new()
        $class1.CaseSensitive = $true
        $request = [PostWorksheetRangeSortRequest]::new('Book1_WorksheetController_PostWorksheetRangeSort.xlsx', 'Sheet1', 'A1:C10', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostAutofitWorksheetRow' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostAutofitWorksheetRow.xlsx')
        $null = $client.Do($upload)
        $request = [PostAutofitWorksheetRowRequest]::new('Book1_WorksheetController_PostAutofitWorksheetRow.xlsx', 'Sheet1', 1)
        $request.FirstColumn = 1
        $request.LastColumn = 8
        $request.Folder = 'TestData/In'
        $request.RowCount = 1

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostAutofitWorksheetRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostAutofitWorksheetRows.xlsx')
        $null = $client.Do($upload)
        $request = [PostAutofitWorksheetRowsRequest]::new('Book1_WorksheetController_PostAutofitWorksheetRows.xlsx', 'Sheet1')
        $request.StartRow = 1
        $request.EndRow = 9
        $request.OnlyAuto = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostAutofitWorksheetColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostAutofitWorksheetColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PostAutofitWorksheetColumnsRequest]::new('Book1_WorksheetController_PostAutofitWorksheetColumns.xlsx', 'Sheet1')
        $request.StartColumn = 1
        $request.EndColumn = 9
        $request.OnlyAuto = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetBackground' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutWorksheetBackground.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'WaterMark.png'), 'TestData/In/WaterMark.png')
        $null = $client.Do($upload)
        $request = [PutWorksheetBackgroundRequest]::new('Book1_WorksheetController_PutWorksheetBackground.xlsx', 'Sheet1')
        $request.PicPath = 'TestData/In/WaterMark.png'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetBackground' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_DeleteWorksheetBackground.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetBackgroundRequest]::new('Book1_WorksheetController_DeleteWorksheetBackground.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetFreezePanes' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PutWorksheetFreezePanes.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetFreezePanesRequest]::new('Book1_WorksheetController_PutWorksheetFreezePanes.xlsx', 'Sheet1', 1, 1, 4, 5)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetFreezePanes' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_DeleteWorksheetFreezePanes.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetFreezePanesRequest]::new('Book1_WorksheetController_DeleteWorksheetFreezePanes.xlsx', 'Sheet1', 1, 1, 4, 5)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostCopyWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostCopyWorksheet.xlsx')
        $null = $client.Do($upload)
        $class1 = [CopyOptions]::new()
        $class1.ColumnCharacterWidth = $true
        $request = [PostCopyWorksheetRequest]::new('Book1_WorksheetController_PostCopyWorksheet.xlsx', 'Sheet15', 'Sheet6', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostRenameWorksheet' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostRenameWorksheet.xlsx')
        $null = $client.Do($upload)
        $request = [PostRenameWorksheetRequest]::new('Book1_WorksheetController_PostRenameWorksheet.xlsx', 'Sheet5', 'Sheet55')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUpdateWorksheetProperty' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostUpdateWorksheetProperty.xlsx')
        $null = $client.Do($upload)
        $class1 = [Worksheet]::new()
        $class1.Name = 'sheet65'
        $class1.IsGridlinesVisible = $true
        $request = [PostUpdateWorksheetPropertyRequest]::new('Book1_WorksheetController_PostUpdateWorksheetProperty.xlsx', 'Sheet5', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetNamedRanges' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetNamedRanges.xlsx')
        $null = $client.Do($upload)
        $request = [GetNamedRangesRequest]::new('Book1_WorksheetController_GetNamedRanges.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetNamedRangeValue' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetNamedRangeValue.xlsx')
        $null = $client.Do($upload)
        $request = [GetNamedRangeValueRequest]::new('Book1_WorksheetController_GetNamedRangeValue.xlsx', 'Name_2')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUpdateWorksheetZoom' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_PostUpdateWorksheetZoom.xlsx')
        $null = $client.Do($upload)
        $request = [PostUpdateWorksheetZoomRequest]::new('Book1_WorksheetController_PostUpdateWorksheetZoom.xlsx', 'Sheet1', 90)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetPageCount' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorksheetController_GetWorksheetPageCount.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetPageCountRequest]::new('Book1_WorksheetController_GetWorksheetPageCount.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
