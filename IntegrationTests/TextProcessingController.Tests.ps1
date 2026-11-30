using module ../AsposeCellsCloud.psd1

Describe 'TextProcessingController' {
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

    It 'PostAddTextContent' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'TestData/In/BookText_TextProcessingController_PostAddTextContent.xlsx')
        $null = $client.Do($upload)
        $class1 = [AddTextOptions]::new()
        $class2 = [DataSource]::new()
        $class2.DataSourceType = 'CloudFileSystem'
        $class2.DataPath = 'TestData/In/BookText.xlsx'
        $class1.DataSource = $class2
        $class1.Text = 'Aspose.Cells Cloud is an excellent product.'
        $class3 = [ScopeOptions]::new()
        $class3.Scope = 'Workbook'
        $class1.ScopeOptions = $class3
        $class1.SelectPoistion = 'AtTheBeginning'
        $class1.SkipEmptyCells = $true
        $request = [PostAddTextContentRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostTrimContent' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'TestData/In/BookText_TextProcessingController_PostTrimContent.xlsx')
        $null = $client.Do($upload)
        $class1 = [TrimContentOptions]::new()
        $class2 = [DataSource]::new()
        $class2.DataSourceType = 'CloudFileSystem'
        $class2.DataPath = 'TestData/In/BookText.xlsx'
        $class1.DataSource = $class2
        $class1.TrimLeading = $true
        $class1.TrimTrailing = $true
        $class1.TrimSpaceBetweenWordTo1 = $true
        $class1.RemoveAllLineBreaks = $true
        $class3 = [ScopeOptions]::new()
        $class3.Scope = 'EntireWorkbook'
        $class1.ScopeOptions = $class3
        $request = [PostTrimContentRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostUpdateWordCase' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'BookText.xlsx'), 'TestData/In/BookText_TextProcessingController_PostUpdateWordCase.xlsx')
        $null = $client.Do($upload)
        $class1 = [WordCaseOptions]::new()
        $class2 = [DataSource]::new()
        $class2.DataSourceType = 'CloudFileSystem'
        $class2.DataPath = 'TestData/In/BookText.xlsx'
        $class1.DataSource = $class2
        $class1.WordCaseType = 'None'
        $class3 = [ScopeOptions]::new()
        $class3.Scope = 'EntireWorkbook'
        $class1.ScopeOptions = $class3
        $request = [PostUpdateWordCaseRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
