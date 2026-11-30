using module ../AsposeCellsCloud.psd1

Describe 'LightCells' {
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

    It 'PostSplit_Set0' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostSplitRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'pdf')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostSplit_Set1' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostSplitRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xps')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostAssemble' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostAssembleRequest]::new((Join-Path $TestData 'datasource.xlsx'), 'ds')
        $request.OutFormat = 'html'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostExport_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostExportRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.ObjectType = 'listobject'
        $request.Format = 'pdf'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostExport_MD' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostExportRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.ObjectType = 'listobject'
        $request.Format = 'md'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostCompress_Set0' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostCompressRequest]::new((Join-Path $TestData 'datasource.xlsx'))
        $request.CompressLevel = 50

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostCompress_Set1' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostCompressRequest]::new((Join-Path $TestData 'datasource.xlsx'))
        $request.CompressLevel = 90

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostMerge_HTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostMergeRequest]::new((Join-Path $TestData 'datasource.xlsx'))
        $request.OutFormat = 'html'
        $request.MergeToOneSheet = $true

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostMerge_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostMergeRequest]::new((Join-Path $TestData 'datasource.xlsx'))
        $request.OutFormat = 'pdf'
        $request.MergeToOneSheet = $true

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostMerge_XLSX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostMergeRequest]::new((Join-Path $TestData 'datasource.xlsx'))
        $request.OutFormat = 'xlsx'
        $request.MergeToOneSheet = $true

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostMerge_JSON' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostMergeRequest]::new((Join-Path $TestData 'datasource.xlsx'))
        $request.OutFormat = 'json'
        $request.MergeToOneSheet = $false

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostUnlock' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostUnlockRequest]::new((Join-Path $TestData 'needUnlock.xlsx'), '123456')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostLock' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostLockRequest]::new((Join-Path $TestData 'needlock.xlsx'), '123456')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostProtect' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $class1 = [ProtectWorkbookRequest]::new()
        $class1.AwaysOpenReadOnly = $true
        $class1.EncryptWithPassword = '123456'
        $request = [PostProtectRequest]::new((Join-Path $TestData 'assemblytest.xlsx'), $class1)
        $request.Password = '123456'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostProtect_ProtectWorkbookRequest' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $class1 = [ProtectWorkbookRequest]::new()
        $class1.AwaysOpenReadOnly = $true
        $class1.EncryptWithPassword = '123456'
        $request = [PostProtectRequest]::new((Join-Path $TestData 'datasource.xlsx'), $class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostSearch' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostSearchRequest]::new((Join-Path $TestData 'datasource.xlsx'), '12')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostReplace' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostReplaceRequest]::new((Join-Path $TestData 'datasource.xlsx'), '12', 'newtext')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostReplaceOnlySheetname' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostReplaceRequest]::new((Join-Path $TestData 'datasource.xlsx'), '12', 'newtext')
        $request.Sheetname = 'Sheet1'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostWatermark' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostWatermarkRequest]::new((Join-Path $TestData 'datasource.xlsx'), 'aspose.cells cloud sdk', '#773322')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set0' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'chart')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set1' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'comment')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set2' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'picture')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set3' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'shape')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set4' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'listobject')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set5' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'hyperlink')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set6' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'oleobject')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set7' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'pivottable')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set8' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'validation')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostClearObjects_Set9' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostClearObjectsRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'Background')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostRepair_XLSX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostRepairRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.OutFormat = 'xlsx'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostRepair_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostRepairRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.OutFormat = 'pdf'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostReverse_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostReverseRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'rows')
        $request.OutFormat = 'pdf'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostReverse_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PostReverseRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'cols')
        $request.OutFormat = 'pdf'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetMetadata' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [GetMetadataRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.Type = 'all'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'DeleteMetadata' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [DeleteMetadataRequest]::new((Join-Path $TestData 'Book1.xlsx'))
        $request.Type = 'all'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostMetadata' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $class1 = [CellsDocumentProperty]::new()
        $class1.Name = 'Author'
        $class1.Value = 'roy.wang'
        $request = [PostMetadataRequest]::new((Join-Path $TestData 'Book1.xlsx'), @($class1))

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
