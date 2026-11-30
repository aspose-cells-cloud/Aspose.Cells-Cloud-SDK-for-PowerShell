using module ../AsposeCellsCloud.psd1

Describe 'ListObjectsController' {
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

    It 'GetWorksheetListObjects' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_GetWorksheetListObjects.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetListObjectsRequest]::new('Book1_ListObjectsController_GetWorksheetListObjects.xlsx', 'Sheet7')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetListObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_GetWorksheetListObject.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetListObjectRequest]::new('Book1_ListObjectsController_GetWorksheetListObject.xlsx', 'Sheet7', 0)
        $request.Format = 'pdf'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PutWorksheetListObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_PutWorksheetListObject.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetListObjectRequest]::new('Book1_ListObjectsController_PutWorksheetListObject.xlsx', 'Sheet7')
        $request.StartRow = 1
        $request.StartColumn = 1
        $request.EndRow = 6
        $request.EndColumn = 6
        $request.Folder = 'TestData/In'
        $request.HasHeaders = $true
        $request.DisplayName = 'true'
        $request.ShowTotals = $false

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetListObjects' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_DeleteWorksheetListObjects.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetListObjectsRequest]::new('Book1_ListObjectsController_DeleteWorksheetListObjects.xlsx', 'Sheet7')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetListObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_DeleteWorksheetListObject.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetListObjectRequest]::new('Book1_ListObjectsController_DeleteWorksheetListObject.xlsx', 'Sheet7', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_PostWorksheetListObject.xlsx')
        $null = $client.Do($upload)
        $class1 = [ListObject]::new()
        $class1.ShowHeaderRow = $true
        $request = [PostWorksheetListObjectRequest]::new('Book1_ListObjectsController_PostWorksheetListObject.xlsx', 'Sheet7', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListObjectConvertToRange' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_PostWorksheetListObjectConvertToRange.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetListObjectConvertToRangeRequest]::new('Book1_ListObjectsController_PostWorksheetListObjectConvertToRange.xlsx', 'Sheet7', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListObjectSummarizeWithPivotTable' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_PostWorksheetListObjectSummarizeWithPivotTable.xlsx')
        $null = $client.Do($upload)
        $class1 = [CreatePivotTableRequest]::new()
        $class1.DestCellName = 'C1'
        $class1.Name = 'testp'
        $class1.SourceData = '=Sheet2!A1:E8'
        $class1.UseSameSource = $true
        $class1.PivotFieldColumns = @(2)
        $class1.PivotFieldData = @(1)
        $class1.PivotFieldRows = @(0)
        $request = [PostWorksheetListObjectSummarizeWithPivotTableRequest]::new('Book1_ListObjectsController_PostWorksheetListObjectSummarizeWithPivotTable.xlsx', 'Sheet7', 0, 'Sheet2', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListObjectSortTable' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_PostWorksheetListObjectSortTable.xlsx')
        $null = $client.Do($upload)
        $class1 = [DataSorter]::new()
        $class1.CaseSensitive = $true
        $request = [PostWorksheetListObjectSortTableRequest]::new('Book1_ListObjectsController_PostWorksheetListObjectSortTable.xlsx', 'Sheet7', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListColumn' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_PostWorksheetListColumn.xlsx')
        $null = $client.Do($upload)
        $class1 = [ListColumn]::new()
        $class1.Name = 'test cloumn'
        $request = [PostWorksheetListColumnRequest]::new('Book1_ListObjectsController_PostWorksheetListColumn.xlsx', 'Sheet7', 0, 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListColumnsTotal' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ListObjectsController_PostWorksheetListColumnsTotal.xlsx')
        $null = $client.Do($upload)
        $class1 = [TableTotalRequest]::new()
        $class1.ListColumnIndex = 1
        $class1.TotalsCalculation = 'Average'
        $request = [PostWorksheetListColumnsTotalRequest]::new('Book1_ListObjectsController_PostWorksheetListColumnsTotal.xlsx', 'Sheet7', 0, @($class1))
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListObjectRemoveDuplicates' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'TestData/In/TestTables_ListObjectsController_PostWorksheetListObjectRemoveDuplicates.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetListObjectRemoveDuplicatesRequest]::new('TestTables_ListObjectsController_PostWorksheetListObjectRemoveDuplicates.xlsx', 'Sheet2', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetListObjectInsertSlicer' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestTables.xlsx'), 'TestData/In/TestTables_ListObjectsController_PostWorksheetListObjectInsertSlicer.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetListObjectInsertSlicerRequest]::new('TestTables_ListObjectsController_PostWorksheetListObjectInsertSlicer.xlsx', 'Sheet1', 0, 2, 'j9')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
