using module ../AsposeCellsCloud.psd1

Describe 'PicturesController' {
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

    It 'GetWorksheetPictures' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PicturesController_GetWorksheetPictures.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetPicturesRequest]::new('Book1_PicturesController_GetWorksheetPictures.xlsx', 'Sheet6')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorksheetPictureWithFormat' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PicturesController_GetWorksheetPictureWithFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetPictureWithFormatRequest]::new('Book1_PicturesController_GetWorksheetPictureWithFormat.xlsx', 'Sheet6', 0, 'png')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PutWorksheetAddPicture' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PicturesController_PutWorksheetAddPicture.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'WaterMark.png'), 'TestData/In/WaterMark.png')
        $null = $client.Do($upload)
        $request = [PutWorksheetAddPictureRequest]::new('Book1_PicturesController_PutWorksheetAddPicture.xlsx', 'Sheet6')
        $request.UpperLeftRow = 1
        $request.UpperLeftColumn = 1
        $request.LowerRightRow = 10
        $request.LowerRightColumn = 10
        $request.PicturePath = 'TestData/In/WaterMark.png'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetPicture' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PicturesController_PostWorksheetPicture.xlsx')
        $null = $client.Do($upload)
        $class1 = [Picture]::new()
        $class1.Left = 10
        $class1.Bottom = 10
        $request = [PostWorksheetPictureRequest]::new('Book1_PicturesController_PostWorksheetPicture.xlsx', 'Sheet6', 0, $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetPicture' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PicturesController_DeleteWorksheetPicture.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetPictureRequest]::new('Book1_PicturesController_DeleteWorksheetPicture.xlsx', 'Sheet6', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetPictures' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PicturesController_DeleteWorksheetPictures.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetPicturesRequest]::new('Book1_PicturesController_DeleteWorksheetPictures.xlsx', 'Sheet6')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
