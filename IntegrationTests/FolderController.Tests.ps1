using module ../AsposeCellsCloud.psd1

Describe 'FolderController' {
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

    It 'GetFilesList' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_FolderController_GetFilesList.xlsx')
        $null = $client.Do($upload)
        $request = [GetFilesListRequest]::new()
        $request.Path = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'CreateFolder' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_FolderController_CreateFolder.xlsx')
        $null = $client.Do($upload)
        $request = [CreateFolderRequest]::new('OutResult/NewFolder')

        $response = $client.Do($request)
        # No status assertion provided for this case.
    }

    It 'CopyFolder' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_FolderController_CopyFolder.xlsx')
        $null = $client.Do($upload)
        $request = [CopyFolderRequest]::new('TestData/In', 'OutResult/Create')

        $response = $client.Do($request)
        # No status assertion provided for this case.
    }

    It 'MoveFolder' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_FolderController_MoveFolder.xlsx')
        $null = $client.Do($upload)
        $request = [MoveFolderRequest]::new('OutResult/Create', 'OutResult/Move')

        $response = $client.Do($request)
        # No status assertion provided for this case.
    }

    It 'DeleteFolder' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_FolderController_DeleteFolder.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteFolderRequest]::new('OutResult/Create')
        $request.Recursive = $true

        $response = $client.Do($request)
        # No status assertion provided for this case.
    }

}
