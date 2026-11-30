using module ../AsposeCellsCloud.psd1

Describe 'ChartsController' {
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

    It 'GetWorksheetCharts' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_GetWorksheetCharts.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetChartsRequest]::new('Book1_ChartsController_GetWorksheetCharts.xlsx', 'Sheet4')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetChart' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_GetWorksheetChart.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetChartRequest]::new('Book1_ChartsController_GetWorksheetChart.xlsx', 'Sheet4', 0)
        $request.Format = 'png'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PutWorksheetChart' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_PutWorksheetChart.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetChartRequest]::new('Book1_ChartsController_PutWorksheetChart.xlsx', 'Sheet4', 'Pie')
        $request.UpperLeftRow = 5
        $request.UpperLeftColumn = 5
        $request.LowerRightRow = 10
        $request.LowerRightColumn = 10
        $request.Area = 'C7:D11'
        $request.IsVertical = $true
        $request.Title = 'Aspose Chart'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetChart' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_DeleteWorksheetChart.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetChartRequest]::new('Book1_ChartsController_DeleteWorksheetChart.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetChart' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_PostWorksheetChart.xlsx')
        $null = $client.Do($upload)
        $class1 = [Chart]::new()
        $class1.ShowLegend = $true
        $class1.ShowDataTable = $true
        $request = [PostWorksheetChartRequest]::new('Book1_ChartsController_PostWorksheetChart.xlsx', 'Sheet4', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetChartLegend' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_GetWorksheetChartLegend.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetChartLegendRequest]::new('Book1_ChartsController_GetWorksheetChartLegend.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetChartLegend' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_PostWorksheetChartLegend.xlsx')
        $null = $client.Do($upload)
        $class1 = [Legend]::new()
        $class1.Position = 'Top'
        $request = [PostWorksheetChartLegendRequest]::new('Book1_ChartsController_PostWorksheetChartLegend.xlsx', 'Sheet4', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetChartLegend' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_PutWorksheetChartLegend.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetChartLegendRequest]::new('Book1_ChartsController_PutWorksheetChartLegend.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetChartLegend' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_DeleteWorksheetChartLegend.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetChartLegendRequest]::new('Book1_ChartsController_DeleteWorksheetChartLegend.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetCharts' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_DeleteWorksheetCharts.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetChartsRequest]::new('Book1_ChartsController_DeleteWorksheetCharts.xlsx', 'Sheet4')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetChartTitle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_GetWorksheetChartTitle.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetChartTitleRequest]::new('Book1_ChartsController_GetWorksheetChartTitle.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetChartTitle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_PostWorksheetChartTitle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Title]::new()
        $class1.IsVisible = $true
        $request = [PostWorksheetChartTitleRequest]::new('Book1_ChartsController_PostWorksheetChartTitle.xlsx', 'Sheet4', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetChartTitle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_PutWorksheetChartTitle.xlsx')
        $null = $client.Do($upload)
        $class1 = [Title]::new()
        $class1.IsVisible = $true
        $request = [PutWorksheetChartTitleRequest]::new('Book1_ChartsController_PutWorksheetChartTitle.xlsx', 'Sheet4', 0)
        $request.Title = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetChartTitle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartsController_DeleteWorksheetChartTitle.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetChartTitleRequest]::new('Book1_ChartsController_DeleteWorksheetChartTitle.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
