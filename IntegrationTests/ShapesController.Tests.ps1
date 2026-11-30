using module ../AsposeCellsCloud.psd1

Describe 'ShapesController' {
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

    It 'GetWorksheetShapes' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_GetWorksheetShapes.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetShapesRequest]::new('Book1_ShapesController_GetWorksheetShapes.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetShape' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_GetWorksheetShape.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetShapeRequest]::new('Book1_ShapesController_GetWorksheetShape.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetShape' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_PutWorksheetShape.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetShapeRequest]::new('Book1_ShapesController_PutWorksheetShape.xlsx', 'Sheet1')
        $request.DrawingType = 'arc'
        $request.UpperLeftRow = 1
        $request.UpperLeftColumn = 1
        $request.Top = 10
        $request.Left = 10
        $request.Width = 100
        $request.Height = 100
        $request.Folder = 'TestData/In'
        # TODO: set required fields on Class parameters above

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetShapes' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_DeleteWorksheetShapes.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetShapesRequest]::new('Book1_ShapesController_DeleteWorksheetShapes.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetShape' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_DeleteWorksheetShape.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetShapeRequest]::new('Book1_ShapesController_DeleteWorksheetShape.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetShape' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_PostWorksheetShape.xlsx')
        $null = $client.Do($upload)
        $class1 = [Shape]::new()
        $class1.LowerRightColumn = 10
        $request = [PostWorksheetShapeRequest]::new('Book1_ShapesController_PostWorksheetShape.xlsx', 'Sheet1', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetGroupShape' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_PostWorksheetGroupShape.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetGroupShapeRequest]::new('Book1_ShapesController_PostWorksheetGroupShape.xlsx', 'Sheet6', @(0, 1))
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetUngroupShape' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_ShapesController_PostWorksheetUngroupShape.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetUngroupShapeRequest]::new('Book1_ShapesController_PostWorksheetUngroupShape.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
