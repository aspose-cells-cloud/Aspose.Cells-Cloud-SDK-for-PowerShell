using module ../AsposeCellsCloud.psd1

Describe 'ChartAreaController' {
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

    It 'GetChartArea' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartAreaController_GetChartArea.xlsx')
        $null = $client.Do($upload)
        $request = [GetChartAreaRequest]::new('Book1_ChartAreaController_GetChartArea.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetChartAreaFillFormat' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartAreaController_GetChartAreaFillFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetChartAreaFillFormatRequest]::new('Book1_ChartAreaController_GetChartAreaFillFormat.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetChartAreaBorder' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ChartAreaController_GetChartAreaBorder.xlsx')
        $null = $client.Do($upload)
        $request = [GetChartAreaBorderRequest]::new('Book1_ChartAreaController_GetChartAreaBorder.xlsx', 'Sheet4', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
