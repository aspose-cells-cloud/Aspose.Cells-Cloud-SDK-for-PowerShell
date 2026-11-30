using module ../AsposeCellsCloud.psd1

Describe 'DataProcessingController' {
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

    It 'PostWorkbookDataCleansing' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookCsvDuplicateData.csv'), 'TestData/In/BookCsvDuplicateData_DataProcessingController_PostWorkbookDataCleansing.csv')
        $null = $client.Do($upload)
        $class1 = [DataCleansing]::new()
        $class1.NeedFillData = $true
        $class2 = [DataFill]::new()
        $class3 = [DataFillValue]::new()
        $class3.DefaultDate = '2024-01-01'
        $class3.DefaultNumber = 0
        $class3.DefaultBoolean = $false
        $class2.DataFillDefaultValue = $class3
        $class1.DataFill = $class2
        $request = [PostWorkbookDataCleansingRequest]::new('BookCsvDuplicateData_DataProcessingController_PostWorkbookDataCleansing.csv', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostWorkbookDataDeduplication' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookCsvDuplicateData.csv'), 'TestData/In/BookCsvDuplicateData_DataProcessingController_PostWorkbookDataDeduplication.csv')
        $null = $client.Do($upload)
        $class1 = [DeduplicationRegion]::new()
        $class1.Ranges = @()
        $request = [PostWorkbookDataDeduplicationRequest]::new('BookCsvDuplicateData_DataProcessingController_PostWorkbookDataDeduplication.csv', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostWorkbookDataFill' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookCsvDuplicateData.csv'), 'TestData/In/BookCsvDuplicateData_DataProcessingController_PostWorkbookDataFill.csv')
        $null = $client.Do($upload)
        $class1 = [DataFill]::new()
        $class2 = [DataFillValue]::new()
        $class2.DefaultDate = '2024-01-01'
        $class2.DefaultNumber = 0
        $class2.DefaultBoolean = $false
        $class1.DataFillDefaultValue = $class2
        $request = [PostWorkbookDataFillRequest]::new('BookCsvDuplicateData_DataProcessingController_PostWorkbookDataFill.csv', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostDataTransformation' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookTableL2W.xlsx'), 'TestData/In/BookTableL2W_DataProcessingController_PostDataTransformation.xlsx')
        $null = $client.Do($upload)
        $class1 = [DataTransformationRequest]::new()
        $class2 = [LoadData]::new()
        $class3 = [LoadTo]::new()
        $class3.BeginColumnIndex = 2
        $class3.BeginRowIndex = 3
        $class3.Worksheet = 'L2W'
        $class2.LoadTo = $class3
        $class4 = [DataQuery]::new()
        $class4.Name = 'DataQuery'
        $class5 = [DataItem]::new()
        $class5.DataItemType = 'Table'
        $class5.Value = 'Table1'
        $class4.DataItem = $class5
        $class6 = [DataSource]::new()
        $class6.DataSourceType = 'CloudFileSystem'
        $class6.DataPath = 'TestData/In/BookTableL2W.xlsx'
        $class4.DataSource = $class6
        $class4.DataSourceDataType = 'ListObject'
        $class2.DataQuery = $class4
        $class1.LoadData = $class2
        $class7 = [AppliedStep]::new()
        $class7.StepName = 'UnpivotColumn'
        $class8 = [UnpivotColumn]::new()
        $class8.AppliedOperateType = 'UnpivotColumn'
        $class8.ValueMapName = 'Count'
        $class8.ColumnMapName = 'Date'
        $class8.UnpivotColumnNames = @('2017', '2018', '2019')
        $class7.AppliedOperate = $class8
        $class1.AppliedSteps = @($class7)
        $request = [PostDataTransformationRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
