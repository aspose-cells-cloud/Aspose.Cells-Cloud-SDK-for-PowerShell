using module ../AsposeCellsCloud.psd1

Describe 'AutoFilterController' {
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

    It 'GetWorksheetAutoFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_GetWorksheetAutoFilter.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorksheetAutoFilterRequest]::new('Book1_AutoFilterController_GetWorksheetAutoFilter.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetDateFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PutWorksheetDateFilter.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetDateFilterRequest]::new('Book1_AutoFilterController_PutWorksheetDateFilter.xlsx', 'Sheet1', 'A1:B1', 0, 'Year')
        $request.Year = 1920
        $request.MatchBlanks = $false
        $request.Refresh = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PutWorksheetFilter.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetFilterRequest]::new('Book1_AutoFilterController_PutWorksheetFilter.xlsx', 'Sheet1', 'A1:B1', 0, 'Year')
        $request.MatchBlanks = $false
        $request.Refresh = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetIconFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PutWorksheetIconFilter.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetIconFilterRequest]::new('Book1_AutoFilterController_PutWorksheetIconFilter.xlsx', 'Sheet1', 'A1:B1', 0, 'ArrowsGray3', 1)
        $request.MatchBlanks = $false
        $request.Refresh = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetCustomFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PutWorksheetCustomFilter.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetCustomFilterRequest]::new('Book1_AutoFilterController_PutWorksheetCustomFilter.xlsx', 'Sheet1', 'A1:B1', 0, 'LessOrEqual', '1')
        $request.MatchBlanks = $false
        $request.Refresh = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetDynamicFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PutWorksheetDynamicFilter.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetDynamicFilterRequest]::new('Book1_AutoFilterController_PutWorksheetDynamicFilter.xlsx', 'Sheet1', 'A1:B1', 0, 'BelowAverage')
        $request.MatchBlanks = $false
        $request.Refresh = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetFilterTop10' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PutWorksheetFilterTop10.xlsx')
        $null = $client.Do($upload)
        $request = [PutWorksheetFilterTop10Request]::new('Book1_AutoFilterController_PutWorksheetFilterTop10.xlsx', 'Sheet1', 'A1:B1', 0, $true, $true, 1)
        $request.MatchBlanks = $false
        $request.Refresh = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorksheetColorFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PutWorksheetColorFilter.xlsx')
        $null = $client.Do($upload)
        $class1 = [ColorFilterRequest]::new()
        $class1.Pattern = 'Solid'
        $class2 = [CellsColor]::new()
        $class2.Type = 'Automatic'
        $class3 = [Color]::new()
        $class3.R = 48
        $class3.G = 48
        $class3.B = 48
        $class2.Color = $class3
        $class1.ForegroundColor = $class2
        $request = [PutWorksheetColorFilterRequest]::new('Book1_AutoFilterController_PutWorksheetColorFilter.xlsx', 'Sheet1', 'A1:B1', 0, $class1)
        $request.MatchBlanks = $true
        $request.Refresh = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetMatchBlanks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PostWorksheetMatchBlanks.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetMatchBlanksRequest]::new('Book1_AutoFilterController_PostWorksheetMatchBlanks.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetMatchNonBlanks' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PostWorksheetMatchNonBlanks.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetMatchNonBlanksRequest]::new('Book1_AutoFilterController_PostWorksheetMatchNonBlanks.xlsx', 'Sheet1', 0)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorksheetAutoFilterRefresh' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_PostWorksheetAutoFilterRefresh.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorksheetAutoFilterRefreshRequest]::new('Book1_AutoFilterController_PostWorksheetAutoFilterRefresh.xlsx', 'Sheet1')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetDateFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_DeleteWorksheetDateFilter.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetDateFilterRequest]::new('Book1_AutoFilterController_DeleteWorksheetDateFilter.xlsx', 'Sheet1', 0, 'Year')
        $request.Year = 1920
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorksheetFilter' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_AutoFilterController_DeleteWorksheetFilter.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorksheetFilterRequest]::new('Book1_AutoFilterController_DeleteWorksheetFilter.xlsx', 'Sheet1', 0)
        $request.Criteria = 'year'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

}
