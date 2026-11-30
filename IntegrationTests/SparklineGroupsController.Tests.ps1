using module ../AsposeCellsCloud.psd1

Describe 'SparklineGroupsController' {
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

    It 'GetWorksheetSparklineGroups' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_SparklineGroupsController_GetWorksheetSparklineGroups.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetSparklineGroupsRequest]::new('TestCase_SparklineGroupsController_GetWorksheetSparklineGroups.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetSparklineGroup' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_SparklineGroupsController_GetWorksheetSparklineGroup.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetSparklineGroupRequest]::new('TestCase_SparklineGroupsController_GetWorksheetSparklineGroup.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetSparklineGroups' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_SparklineGroupsController_DeleteWorksheetSparklineGroups.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetSparklineGroupsRequest]::new('TestCase_SparklineGroupsController_DeleteWorksheetSparklineGroups.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetSparklineGroup' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_SparklineGroupsController_DeleteWorksheetSparklineGroup.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetSparklineGroupRequest]::new('TestCase_SparklineGroupsController_DeleteWorksheetSparklineGroup.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetSparklineGroup' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_SparklineGroupsController_PutWorksheetSparklineGroup.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetSparklineGroupRequest]::new('TestCase_SparklineGroupsController_PutWorksheetSparklineGroup.xlsx', 'Sheet1', 'Line', 'C6:E13', $false, 'G6:G13')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetSparklineGroup' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'TestCase.xlsx'), 'TestData/In/TestCase_SparklineGroupsController_PostWorksheetSparklineGroup.xlsx')
        $null = $client.Do($upload)
        $class1 = [SparklineGroup]::new()
        $class1.DisplayHidden = $true
        $class1.PlotRightToLeft = $true
        $request = [PostWorksheetSparklineGroupRequest]::new('TestCase_SparklineGroupsController_PostWorksheetSparklineGroup.xlsx', 'Sheet1', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
