using module ../AsposeCellsCloud.psd1

Describe 'RangesController' {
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

    It 'PostWorksheetCellsRangesCopy' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangesCopy.xlsx')
        $null = $client.Do($upload)
        $class1 = [RangeCopyRequest]::new()
        $class1.Operate = 'copydata'
        $class2 = [Range]::new()
        $class2.ColumnCount = 3
        $class2.FirstColumn = 8
        $class2.FirstRow = 3
        $class2.RowCount = 2
        $class1.Source = $class2
        $class3 = [Range]::new()
        $class3.ColumnCount = 3
        $class3.FirstColumn = 8
        $class3.FirstRow = 13
        $class3.RowCount = 2
        $class1.Target = $class3
        $request = [PostWorksheetCellsRangesCopyRequest]::new('Book1_RangesController_PostWorksheetCellsRangesCopy.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeMerge' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeMerge.xlsx')
        $null = $client.Do($upload)
        $class1 = [Range]::new()
        $class1.ColumnCount = 1
        $class1.ColumnWidth = 10
        $class1.FirstRow = 1
        $class1.RowCount = 10
        $request = [PostWorksheetCellsRangeMergeRequest]::new('Book1_RangesController_PostWorksheetCellsRangeMerge.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeUnMerge' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeUnMerge.xlsx')
        $null = $client.Do($upload)
        $class1 = [Range]::new()
        $class1.ColumnCount = 1
        $class1.ColumnWidth = 10
        $class1.FirstRow = 1
        $class1.RowCount = 10
        $request = [PostWorksheetCellsRangeUnMergeRequest]::new('Book1_RangesController_PostWorksheetCellsRangeUnMerge.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeStyle.xlsx')
        $null = $client.Do($upload)
        $class1 = [RangeSetStyleRequest]::new()
        $class2 = [Style]::new()
        $class3 = [Font]::new()
        $class3.Size = 16
        $class2.Font = $class3
        $class1.Style = $class2
        $class4 = [Range]::new()
        $class4.ColumnCount = 1
        $class4.ColumnWidth = 10
        $class4.FirstRow = 1
        $class4.RowCount = 10
        $class1.Range = $class4
        $request = [PostWorksheetCellsRangeStyleRequest]::new('Book1_RangesController_PostWorksheetCellsRangeStyle.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetCellsRangeValue' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_GetWorksheetCellsRangeValue.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetCellsRangeValueRequest]::new('Book1_RangesController_GetWorksheetCellsRangeValue.xlsx', 'Sheet1')
        $request.Namerange = 'Name_2'
        $request.FirstRow = 0
        $request.FirstColumn = 0
        $request.RowCount = 3
        $request.ColumnCount = 2
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeValue' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeValue.xlsx')
        $null = $client.Do($upload)
        $class1 = [Range]::new()
        $class1.ColumnCount = 1
        $class1.ColumnWidth = 10
        $class1.FirstRow = 1
        $class1.RowCount = 10
        $request = [PostWorksheetCellsRangeValueRequest]::new('Book1_RangesController_PostWorksheetCellsRangeValue.xlsx', 'Sheet1', $class1, '100')
        $request.IsConverted = $true
        $request.SetStyle = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeMoveTo' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeMoveTo.xlsx')
        $null = $client.Do($upload)
        $class1 = [Range]::new()
        $class1.ColumnCount = 1
        $class1.ColumnWidth = 10
        $class1.FirstRow = 1
        $class1.RowCount = 10
        $request = [PostWorksheetCellsRangeMoveToRequest]::new('Book1_RangesController_PostWorksheetCellsRangeMoveTo.xlsx', 'Sheet1', $class1, 10, 10)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeOutlineBorder' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeOutlineBorder.xlsx')
        $null = $client.Do($upload)
        $class1 = [RangeSetOutlineBorderRequest]::new()
        $class1.BorderEdge = 'LeftBorder'
        $class1.BorderStyle = 'Dotted'
        $class2 = [Color]::new()
        $class2.R = 48
        $class2.G = 48
        $class2.B = 48
        $class1.BorderColor = $class2
        $class3 = [Range]::new()
        $class3.ColumnCount = 1
        $class3.ColumnWidth = 10
        $class3.FirstRow = 1
        $class3.RowCount = 10
        $class1.Range = $class3
        $request = [PostWorksheetCellsRangeOutlineBorderRequest]::new('Book1_RangesController_PostWorksheetCellsRangeOutlineBorder.xlsx', 'Sheet1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeColumnWidth' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeColumnWidth.xlsx')
        $null = $client.Do($upload)
        $class1 = [Range]::new()
        $class1.ColumnCount = 1
        $class1.ColumnWidth = 10
        $class1.FirstRow = 1
        $class1.RowCount = 10
        $request = [PostWorksheetCellsRangeColumnWidthRequest]::new('Book1_RangesController_PostWorksheetCellsRangeColumnWidth.xlsx', 'Sheet1', $class1, 10.7)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeRowHeight' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PostWorksheetCellsRangeRowHeight.xlsx')
        $null = $client.Do($upload)
        $class1 = [Range]::new()
        $class1.ColumnCount = 1
        $class1.ColumnWidth = 10
        $class1.FirstRow = 1
        $class1.RowCount = 10
        $request = [PostWorksheetCellsRangeRowHeightRequest]::new('Book1_RangesController_PostWorksheetCellsRangeRowHeight.xlsx', 'Sheet1', $class1, 10.9)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetCellsRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_PutWorksheetCellsRange.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetCellsRangeRequest]::new('Book1_RangesController_PutWorksheetCellsRange.xlsx', 'Sheet1', 'A1:C6', 'Down')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetCellsRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_RangesController_DeleteWorksheetCellsRange.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetCellsRangeRequest]::new('Book1_RangesController_DeleteWorksheetCellsRange.xlsx', 'Sheet1', 'A1:C6', 'Up')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetCellsRangeSort' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Group.xlsx'), 'TestData/In/Group_RangesController_PostWorksheetCellsRangeSort.xlsx')
        $null = $client.Do($upload)
        $class1 = [RangeSortRequest]::new()
        $class2 = [DataSorter]::new()
        $class2.CaseSensitive = $true
        $class1.DataSorter = $class2
        $class3 = [Range]::new()
        $class3.ColumnCount = 3
        $class3.FirstColumn = 0
        $class3.FirstRow = 0
        $class3.RowCount = 15
        $class1.CellArea = $class3
        $request = [PostWorksheetCellsRangeSortRequest]::new('Group_RangesController_PostWorksheetCellsRangeSort.xlsx', 'book1', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
