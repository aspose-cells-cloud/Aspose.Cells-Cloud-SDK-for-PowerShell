using module ../AsposeCellsCloud.psd1

Describe 'OleObjectsController' {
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

    It 'GetWorksheetOleObjects' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_OleObjectsController_GetWorksheetOleObjects.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetOleObjectsRequest]::new('Book1_OleObjectsController_GetWorksheetOleObjects.xlsx', 'Sheet6')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetOleObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_OleObjectsController_GetWorksheetOleObject.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetOleObjectRequest]::new('Book1_OleObjectsController_GetWorksheetOleObject.xlsx', 'Sheet6', 0)
        $request.Format = 'png'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'DeleteWorksheetOleObjects' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_OleObjectsController_DeleteWorksheetOleObjects.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetOleObjectsRequest]::new('Book1_OleObjectsController_DeleteWorksheetOleObjects.xlsx', 'Sheet6')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetOleObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_OleObjectsController_DeleteWorksheetOleObject.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetOleObjectRequest]::new('Book1_OleObjectsController_DeleteWorksheetOleObject.xlsx', 'Sheet6', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostUpdateWorksheetOleObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_OleObjectsController_PostUpdateWorksheetOleObject.xlsx')
        $null = $client.Do($upload)
        $class1 = [OleObject]::new()
        $class1.Left = 10
        $class1.Right = 10
        $class1.Height = 90
        $class1.Width = 78
        $request = [PostUpdateWorksheetOleObjectRequest]::new('Book1_OleObjectsController_PostUpdateWorksheetOleObject.xlsx', 'Sheet6', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetOleObject' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_OleObjectsController_PutWorksheetOleObject.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'OLEDoc.docx'), 'OLEDoc.docx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'word.jpg'), 'word.jpg')
        $null = $client.Do($upload)
        $request = [PutWorksheetOleObjectRequest]::new('Book1_OleObjectsController_PutWorksheetOleObject.xlsx', 'Sheet6')
        $request.UpperLeftRow = 1
        $request.UpperLeftColumn = 1
        $request.Height = 100
        $request.Width = 80
        $request.OleFile = 'OLEDoc.docx'
        $request.ImageFile = 'word.jpg'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
