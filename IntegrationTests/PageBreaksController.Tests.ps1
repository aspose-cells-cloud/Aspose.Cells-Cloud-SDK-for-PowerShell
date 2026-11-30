using module ../AsposeCellsCloud.psd1

Describe 'PageBreaksController' {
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

    It 'GetVerticalPageBreaks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_GetVerticalPageBreaks.xlsx')
        $null = $client.Do($upload)
        $request = [GetVerticalPageBreaksRequest]::new('Book1_PageBreaksController_GetVerticalPageBreaks.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetHorizontalPageBreaks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_GetHorizontalPageBreaks.xlsx')
        $null = $client.Do($upload)
        $request = [GetHorizontalPageBreaksRequest]::new('Book1_PageBreaksController_GetHorizontalPageBreaks.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetVerticalPageBreak' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_GetVerticalPageBreak.xlsx')
        $null = $client.Do($upload)
        $request = [GetVerticalPageBreakRequest]::new('Book1_PageBreaksController_GetVerticalPageBreak.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetHorizontalPageBreak' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_GetHorizontalPageBreak.xlsx')
        $null = $client.Do($upload)
        $request = [GetHorizontalPageBreakRequest]::new('Book1_PageBreaksController_GetHorizontalPageBreak.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutVerticalPageBreak' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_PutVerticalPageBreak.xlsx')
        $null = $client.Do($upload)
        $request = [PutVerticalPageBreakRequest]::new('Book1_PageBreaksController_PutVerticalPageBreak.xlsx', 'Sheet1')
        $request.Cellname = 'A1'
        $request.Column = 1
        $request.Row = 1
        $request.StartRow = 1
        $request.EndRow = 1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutHorizontalPageBreak' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_PutHorizontalPageBreak.xlsx')
        $null = $client.Do($upload)
        $request = [PutHorizontalPageBreakRequest]::new('Book1_PageBreaksController_PutHorizontalPageBreak.xlsx', 'Sheet1')
        $request.Cellname = 'A1'
        $request.Row = 1
        $request.Column = 1
        $request.StartColumn = 1
        $request.EndColumn = 1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteVerticalPageBreaks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_DeleteVerticalPageBreaks.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteVerticalPageBreaksRequest]::new('Book1_PageBreaksController_DeleteVerticalPageBreaks.xlsx', 'Sheet1')
        $request.Column = 0
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteHorizontalPageBreaks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_DeleteHorizontalPageBreaks.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteHorizontalPageBreaksRequest]::new('Book1_PageBreaksController_DeleteHorizontalPageBreaks.xlsx', 'Sheet1')
        $request.Row = 0
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteVerticalPageBreak' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_DeleteVerticalPageBreak.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteVerticalPageBreakRequest]::new('Book1_PageBreaksController_DeleteVerticalPageBreak.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteHorizontalPageBreak' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_PageBreaksController_DeleteHorizontalPageBreak.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteHorizontalPageBreakRequest]::new('Book1_PageBreaksController_DeleteHorizontalPageBreak.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
