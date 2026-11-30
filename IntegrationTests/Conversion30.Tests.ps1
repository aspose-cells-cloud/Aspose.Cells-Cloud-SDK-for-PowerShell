using module ../AsposeCellsCloud.psd1

Describe 'Conversion30' {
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

    It 'WorkbookSaveAs_CSV' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'csv'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.csv')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_HTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'html'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.html')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_MHTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'mhtml'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.mhtml')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_ODS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'ods'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.ods')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'pdf'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.pdf')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_XML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'xml'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.xml')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_TXT' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'txt'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.txt')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_TIF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'tif'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.tif')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_XLSB' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'xlsb'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.xlsb')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_XPS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'xps'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.xps')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_PNG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'png'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.png')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_MD' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'md'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.md')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_SVG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'svg'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.svg')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_DOCX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'docx'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.docx')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_PPTX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'pptx'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.pptx')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_JSON' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'json'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.json')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'WorkbookSaveAs_SQL' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_WorkbookSaveAs.xlsx')
        $null = $client.Do($upload)
        $class1 = [SaveOptions]::new()
        $class1.SaveFormat = 'sql'
        $request = [PostWorkbookSaveAsRequest]::new('Book1_Conversion30_WorkbookSaveAs.xlsx', 'OutResult/PostExcelSaveAs.sql')
        $request.SaveOptions = $class1
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.StatusCode | Should -Be 200
    }

    It 'GetWorkbookFormat_CSV' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'csv'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_HTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'html'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_MHTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'mhtml'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_ODS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'ods'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'pdf'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_XML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'xml'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_TXT' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'txt'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_TIF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'tif'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_XPS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'xps'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_PNG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'png'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_MD' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'md'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_SVG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'svg'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_DOCX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'docx'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_PPTX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'pptx'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_JSON' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'json'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'GetWorkbookFormat_SQL' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'TestData/In/Book1_Conversion30_GetWorkbookFormat.xlsx')
        $null = $client.Do($upload)
        $request = [GetWorkbookRequest]::new('Book1_Conversion30_GetWorkbookFormat.xlsx')
        $request.Format = 'sql'
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_CSV' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'csv')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_XLS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xls')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_HTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'html')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_MHTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'mhtml')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_ODS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'ods')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'pdf')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_XML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xml')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_TXT' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'txt')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_TIF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'tif')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_XLSB' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xlsb')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_XPS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xps')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_PNG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'png')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_MD' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'md')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_SVG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'svg')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_DOCX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'docx')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_PPTX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'pptx')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_JSON' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'json')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbook_SQL' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'sql')

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_CSV' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'csv')
        $request.OutPath = 'OutResult/ConvertWorkbook.csv'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_XLS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xls')
        $request.OutPath = 'OutResult/ConvertWorkbook.xls'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_HTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'html')
        $request.OutPath = 'OutResult/ConvertWorkbook.html'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_MHTML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'mhtml')
        $request.OutPath = 'OutResult/ConvertWorkbook.mhtml'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_ODS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'ods')
        $request.OutPath = 'OutResult/ConvertWorkbook.ods'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_PDF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'pdf')
        $request.OutPath = 'OutResult/ConvertWorkbook.pdf'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_XML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xml')
        $request.OutPath = 'OutResult/ConvertWorkbook.xml'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_TXT' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'txt')
        $request.OutPath = 'OutResult/ConvertWorkbook.txt'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_TIF' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'tif')
        $request.OutPath = 'OutResult/ConvertWorkbook.tif'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_XLSB' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xlsb')
        $request.OutPath = 'OutResult/ConvertWorkbook.xlsb'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_XLTM' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xltm')
        $request.OutPath = 'OutResult/ConvertWorkbook.xltm'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_XPS' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'xps')
        $request.OutPath = 'OutResult/ConvertWorkbook.xps'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_PNG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'png')
        $request.OutPath = 'OutResult/ConvertWorkbook.png'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_MD' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'md')
        $request.OutPath = 'OutResult/ConvertWorkbook.md'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_SVG' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'svg')
        $request.OutPath = 'OutResult/ConvertWorkbook.svg'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_DOCX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'docx')
        $request.OutPath = 'OutResult/ConvertWorkbook.docx'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_PPTX' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'pptx')
        $request.OutPath = 'OutResult/ConvertWorkbook.pptx'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_JSON' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'json')
        $request.OutPath = 'OutResult/ConvertWorkbook.json'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'ConvertWorkbookSaveCloud_SQL' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $request = [PutConvertWorkbookRequest]::new((Join-Path $TestData 'Book1.xlsx'), 'sql')
        $request.OutPath = 'OutResult/ConvertWorkbook.sql'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
