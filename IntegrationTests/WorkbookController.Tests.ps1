using module ../AsposeCellsCloud.psd1

Describe 'WorkbookController' {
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

    It 'PostDigitalSignature' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostDigitalSignature.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'roywang.pfx'), 'TestData/In/roywang.pfx')
        $null = $client.Do($upload)
        $request = [PostDigitalSignatureRequest]::new('Book1_WorkbookController_PostDigitalSignature.xlsx', 'TestData/In/roywang.pfx', '123456')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostEncryptWorkbook' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostEncryptWorkbook.xlsx')
        $null = $client.Do($upload)
        $class1 = [WorkbookEncryptionRequest]::new()
        $class1.Password = '123456'
        $class1.EncryptionType = 'XOR'
        $class1.KeyLength = 128
        $request = [PostEncryptWorkbookRequest]::new('Book1_WorkbookController_PostEncryptWorkbook.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteDecryptWorkbook' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_DeleteDecryptWorkbook.xlsx')
        $null = $client.Do($upload)
        $class1 = [WorkbookEncryptionRequest]::new()
        $class1.Password = '123456'
        $class1.EncryptionType = 'XOR'
        $class1.KeyLength = 128
        $request = [DeleteDecryptWorkbookRequest]::new('Book1_WorkbookController_DeleteDecryptWorkbook.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostProtectWorkbook' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostProtectWorkbook.xlsx')
        $null = $client.Do($upload)
        $class1 = [ProtectWorkbookRequest]::new()
        $class1.EncryptWithPassword = '123456'
        $class1.ProtectWorkbookStructure = 'ALL'
        $request = [PostProtectWorkbookRequest]::new('Book1_WorkbookController_PostProtectWorkbook.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteUnProtectWorkbook' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_DeleteUnProtectWorkbook.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteUnProtectWorkbookRequest]::new('Book1_WorkbookController_DeleteUnProtectWorkbook.xlsx', 'Book1_WorkbookController_DeleteUnProtectWorkbook.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorkbookDefaultStyle' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_GetWorkbookDefaultStyle.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookDefaultStyleRequest]::new('Book1_WorkbookController_GetWorkbookDefaultStyle.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorkbookTextItems' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_GetWorkbookTextItems.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookTextItemsRequest]::new('Book1_WorkbookController_GetWorkbookTextItems.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorkbookNames' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_GetWorkbookNames.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookNamesRequest]::new('Book1_WorkbookController_GetWorkbookNames.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorkbookName' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PutWorkbookName.xlsx')
        $null = $client.Do($upload)
        $class1 = [Name]::new()
        $class1.Text = 'name_1804'
        $class1.Comment = 'KeepSourceFormatting'
        $class1.RefersTo = '=Sheet1!$I$4'
        $request = [PutWorkbookNameRequest]::new('Book1_WorkbookController_PutWorkbookName.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorkbookName' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_GetWorkbookName.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookNameRequest]::new('Book1_WorkbookController_GetWorkbookName.xlsx', 'Name_2')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbookName' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbookName.xlsx')
        $null = $client.Do($upload)
        $class1 = [Name]::new()
        $class1.Text = 'name_1804'
        $class1.Comment = 'KeepSourceFormatting'
        $class1.RefersTo = '=Sheet1!$I$4'
        $request = [PostWorkbookNameRequest]::new('Book1_WorkbookController_PostWorkbookName.xlsx', 'Name_2', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorkbookNameValue' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_GetWorkbookNameValue.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookNameValueRequest]::new('Book1_WorkbookController_GetWorkbookNameValue.xlsx', 'Name_2')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorkbookNames' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_DeleteWorkbookNames.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorkbookNamesRequest]::new('Book1_WorkbookController_DeleteWorkbookNames.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorkbookName' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_DeleteWorkbookName.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorkbookNameRequest]::new('Book1_WorkbookController_DeleteWorkbookName.xlsx', 'Name_2')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutDocumentProtectFromChanges' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PutDocumentProtectFromChanges.xlsx')
        $null = $client.Do($upload)
        $class1 = [PasswordRequest]::new()
        $class1.Password = '123456'
        $request = [PutDocumentProtectFromChangesRequest]::new('Book1_WorkbookController_PutDocumentProtectFromChanges.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteDocumentUnProtectFromChanges' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_DeleteDocumentUnProtectFromChanges.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteDocumentUnProtectFromChangesRequest]::new('Book1_WorkbookController_DeleteDocumentUnProtectFromChanges.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbooksMerge' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbooksMerge.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'myDocument.xlsx'), 'TestData/In/myDocument.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorkbooksMergeRequest]::new('Book1_WorkbookController_PostWorkbooksMerge.xlsx', 'TestData/In/myDocument.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbooksTextSearch' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbooksTextSearch.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorkbooksTextSearchRequest]::new('Book1_WorkbookController_PostWorkbooksTextSearch.xlsx', '1234')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbookTextReplace' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbookTextReplace.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorkbookTextReplaceRequest]::new('Book1_WorkbookController_PostWorkbookTextReplace.xlsx', '1234', '5678')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbookGetSmartMarkerResult' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbookGetSmartMarkerResult.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'ReportData.xml'), 'TestData/In/ReportData.xml')
        $null = $client.Do($upload)
        $request = [PostWorkbookGetSmartMarkerResultRequest]::new('Book1_WorkbookController_PostWorkbookGetSmartMarkerResult.xlsx')
        $request.XmlFile = 'TestData/In/ReportData.xml'
        $request.Folder = 'TestData/In'
        $request.OutPath = 'OutResult/SmartMarkerResult.xlsx'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PutWorkbookCreate' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PutWorkbookCreate.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'ReportData.xml'), 'TestData/In/ReportData.xml')
        $null = $client.Do($upload)
        $request = [PutWorkbookCreateRequest]::new('PutWorkbookCreate.xlsx')
        $request.TemplateFile = 'TestData/In/Book1_WorkbookController_PutWorkbookCreate.xlsx'
        $request.DataFile = 'TestData/In/ReportData.xml'
        $request.IsWriteOver = $true
        $request.Folder = 'TestData/In'
        $request.CheckExcelRestriction = $true

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbookSplit' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbookSplit.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorkbookSplitRequest]::new('Book1_WorkbookController_PostWorkbookSplit.xlsx')
        $request.Format = 'png'
        $request.OutFolder = 'OutResult'
        $request.From = 1
        $request.To = 5
        $request.HorizontalResolution = 96
        $request.VerticalResolution = 96
        $request.SplitNameRule = 'sheetname'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostImportData' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostImportData.xlsx')
        $null = $client.Do($upload)
        $class1 = [ImportIntArrayOption]::new()
        $class1.DestinationWorksheet = 'Sheet1'
        $class1.FirstColumn = 1
        $class1.FirstRow = 3
        $class1.ImportDataType = 'IntArray'
        $class1.IsInsert = $true
        $class1.IsVertical = $true
        $class1.Data = @(1, 2, 3, 4)
        $request = [PostImportDataRequest]::new('Book1_WorkbookController_PostImportData.xlsx')
        $request.ImportOption = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbookCalculateFormula' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbookCalculateFormula.xlsx')
        $null = $client.Do($upload)
        $class1 = [CalculationOptions]::new()
        $class1.IgnoreError = $true
        $class1.Recursive = $true
        $request = [PostWorkbookCalculateFormulaRequest]::new('Book1_WorkbookController_PostWorkbookCalculateFormula.xlsx')
        $request.Options = $class1
        $request.IgnoreError = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostAutofitWorkbookRows' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostAutofitWorkbookRows.xlsx')
        $null = $client.Do($upload)
        $request = [PostAutofitWorkbookRowsRequest]::new('Book1_WorkbookController_PostAutofitWorkbookRows.xlsx')
        $request.StartRow = 1
        $request.EndRow = 100
        $request.OnlyAuto = $true
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostAutofitWorkbookColumns' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostAutofitWorkbookColumns.xlsx')
        $null = $client.Do($upload)
        $request = [PostAutofitWorkbookColumnsRequest]::new('Book1_WorkbookController_PostAutofitWorkbookColumns.xlsx')
        $request.StartColumn = 1
        $request.EndColumn = 20
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorkbookSettings' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_GetWorkbookSettings.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookSettingsRequest]::new('Book1_WorkbookController_GetWorkbookSettings.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PostWorkbookSettings' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PostWorkbookSettings.xlsx')
        $null = $client.Do($upload)
        $class1 = [WorkbookSettings]::new()
        $class1.AutoCompressPictures = $true
        $class1.HidePivotFieldList = $true
        $request = [PostWorkbookSettingsRequest]::new('Book1_WorkbookController_PostWorkbookSettings.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorkbookBackground' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PutWorkbookBackground.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'WaterMark.png'), 'TestData/In/WaterMark.png')
        $null = $client.Do($upload)
        $request = [PutWorkbookBackgroundRequest]::new('Book1_WorkbookController_PutWorkbookBackground.xlsx')
        $request.PicPath = 'TestData/In/WaterMark.png'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'DeleteWorkbookBackground' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_DeleteWorkbookBackground.xlsx')
        $null = $client.Do($upload)
        $request = [DeleteWorkbookBackgroundRequest]::new('Book1_WorkbookController_DeleteWorkbookBackground.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'PutWorkbookWaterMarker' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_PutWorkbookWaterMarker.xlsx')
        $null = $client.Do($upload)
        $class1 = [TextWaterMarkerRequest]::new()
        $class1.Text = 'Aspose Cells Cloud'
        $class1.FontSize = 12
        $request = [PutWorkbookWaterMarkerRequest]::new('Book1_WorkbookController_PutWorkbookWaterMarker.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetPageCount' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_WorkbookController_GetPageCount.xlsx')
        $null = $client.Do($upload)
        $request = [GetPageCountRequest]::new('Book1_WorkbookController_GetPageCount.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
