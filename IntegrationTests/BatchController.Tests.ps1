using module ../AsposeCellsCloud.psd1

Describe 'BatchController' {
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

    It 'PostBatchConvert' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_BatchController_PostBatchConvert.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'myDocument.xlsx'), 'TestData/In/myDocument_BatchController_PostBatchConvert.xlsx')
        $null = $client.Do($upload)
        $class1 = [BatchConvertRequest]::new()
        $class1.SourceFolder = 'TestData/In'
        $class1.Format = 'pdf'
        $class1.OutFolder = 'OutResult'
        $class2 = [MatchConditionRequest]::new()
        $class2.RegexPattern = '(^Book)(.+)(xlsx$)'
        $class1.MatchCondition = $class2
        $request = [PostBatchConvertRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostBatchProtect' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_BatchController_PostBatchProtect.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'myDocument.xlsx'), 'TestData/In/myDocument_BatchController_PostBatchProtect.xlsx')
        $null = $client.Do($upload)
        $class1 = [BatchProtectRequest]::new()
        $class1.SourceFolder = 'TestData/In'
        $class1.ProtectionType = 'All'
        $class1.Password = '123456'
        $class1.OutFolder = 'OutResult'
        $class2 = [MatchConditionRequest]::new()
        $class2.RegexPattern = '(^Book)(.+)(xlsx$)'
        $class1.MatchCondition = $class2
        $request = [PostBatchProtectRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostBatchLock' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_BatchController_PostBatchLock.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'myDocument.xlsx'), 'TestData/In/myDocument_BatchController_PostBatchLock.xlsx')
        $null = $client.Do($upload)
        $class1 = [BatchLockRequest]::new()
        $class1.SourceFolder = 'TestData/In'
        $class1.Password = '123456'
        $class1.OutFolder = 'OutResult'
        $class2 = [MatchConditionRequest]::new()
        $class2.RegexPattern = '(^Book)(.+)(xlsx$)'
        $class1.MatchCondition = $class2
        $request = [PostBatchLockRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostBatchUnlock' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_BatchController_PostBatchUnlock.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'myDocument.xlsx'), 'TestData/In/myDocument_BatchController_PostBatchUnlock.xlsx')
        $null = $client.Do($upload)
        $class1 = [BatchLockRequest]::new()
        $class1.SourceFolder = 'TestData/In'
        $class1.Password = '123456'
        $class1.OutFolder = 'OutResult'
        $class2 = [MatchConditionRequest]::new()
        $class2.RegexPattern = '(^Book)(.+)(xlsx$)'
        $class1.MatchCondition = $class2
        $request = [PostBatchUnlockRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostBatchSplit' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_BatchController_PostBatchSplit.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'myDocument.xlsx'), 'TestData/In/myDocument_BatchController_PostBatchSplit.xlsx')
        $null = $client.Do($upload)
        $class1 = [BatchSplitRequest]::new()
        $class1.SourceFolder = 'TestData/In'
        $class1.Format = 'Pdf'
        $class1.OutFolder = 'OutResult'
        $class2 = [MatchConditionRequest]::new()
        $class2.RegexPattern = '(^Book)(.+)(xlsx$)'
        $class1.MatchCondition = $class2
        $request = [PostBatchSplitRequest]::new($class1)

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
